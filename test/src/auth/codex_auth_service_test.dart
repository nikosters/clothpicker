import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:clothpicker/src/auth/codex_auth_service.dart';
import 'package:clothpicker/src/codex/codex_inference_client.dart';
import 'package:crypto/crypto.dart';
import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pointycastle/export.dart' as pc;

const issuer = 'https://auth.openai.com';
const clientId = 'oaiapp_clothpicker';
const scope =
    'openid email profile offline_access resource.invoke chatgpt.tokens.use.direct';
void main() {
  late RSAPrivateKey signer;
  late Map<String, dynamic> key;
  setUpAll(() {
    final generator = pc.RSAKeyGenerator()
      ..init(
        pc.ParametersWithRandom(
          pc.RSAKeyGeneratorParameters(BigInt.from(65537), 2048, 64),
          pc.FortunaRandom()..seed(
            pc.KeyParameter(Uint8List.fromList(List.generate(32, (n) => n))),
          ),
        ),
      );
    final pair = generator.generateKeyPair();
    signer = RSAPrivateKey.raw(pair.privateKey);
    key = RSAPublicKey.raw(pair.publicKey).toJWK(keyID: 'fixture');
  });
  late CodexAuthService auth;
  late List<Uri> urls;
  late List<RequestOptions> requests;
  late Map<String, String> callback;
  late Map<String, dynamic> claims;
  late String granted;
  late String? error;
  late Completer<void>? hold;
  late Completer<void> started;
  late bool tamper;
  late Dio dio;
  setUp(() {
    FlutterSecureStorage.setMockInitialValues({'codex.access_token': 'legacy'});
    urls = [];
    requests = [];
    callback = {};
    claims = {};
    granted = scope;
    error = null;
    hold = null;
    tamper = false;
    started = Completer<void>();
    dio = Dio()
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) async {
            requests.add(options);
            void reply(Object data) => handler.resolve(
              Response(requestOptions: options, data: data, statusCode: 200),
            );
            if (options.path.endsWith('jwks.json')) {
              reply({
                'keys': [key],
              });
            } else if (options.path.endsWith('revoke')) {
              reply('');
            } else if (options.path.endsWith('/models')) {
              reply({
                'models': [
                  {'visibility': 'hide', 'slug': 'hidden'},
                  {'visibility': 'list', 'slug': 'available'},
                ],
              });
            } else if (options.path.endsWith('/responses')) {
              reply(
                ResponseBody.fromString(
                  'data: {"type":"response.completed","response":{"id":"resp"}}\n\n',
                  200,
                ),
              );
            } else {
              final refresh = options.data['grant_type'] == 'refresh_token';
              if (!started.isCompleted) started.complete();
              await hold?.future;
              if (error != null) {
                final code = error;
                error = null;
                handler.reject(
                  DioException.badResponse(
                    statusCode: 400,
                    requestOptions: options,
                    response: Response(
                      requestOptions: options,
                      statusCode: 400,
                      data: {'error': code},
                    ),
                  ),
                );
                return;
              }
              final response = <String, dynamic>{
                'access_token': refresh ? 'renewed' : 'access',
                'token_type': 'Bearer',
                'refresh_token': refresh ? 'rotated' : 'refresh',
                'expires_in': 3600,
                if (!refresh) 'scope': granted,
              };
              if (!refresh) {
                final query = urls.last.queryParameters;
                final jwt = JWT(
                  {
                    'iss': issuer,
                    'aud': clientId,
                    'nonce': query['nonce'],
                    'sub': 'person',
                    'email': 'test@example.com',
                    'exp': DateTime.now().millisecondsSinceEpoch ~/ 1000 + 600,
                    ...claims,
                  },
                  header: {'kid': 'fixture'},
                );
                final signed = jwt.sign(signer, algorithm: JWTAlgorithm.RS256);
                response['id_token'] = tamper
                    ? signed.replaceFirst(RegExp(r'\.[^.]+$'), '.AA')
                    : signed;
              }
              reply(response);
            }
          },
        ),
      );
    auth = CodexAuthService(
      dio: dio,
      browserOpener: (url) async {
        urls.add(url);
        final query = url.queryParameters;
        final target = Uri.parse(query['redirect_uri']!).replace(
          queryParameters: {
            'code': 'one-time',
            'state': query['state']!,
            if (query['client_id'] == 'dynamic_agent_client')
              'client_id': clientId,
            ...callback,
          },
        );
        final client = HttpClient()..findProxy = (_) => 'DIRECT';
        try {
          final request = await client.getUrl(target);
          final page = await (await request.close())
              .transform(utf8.decoder)
              .join();
          expect(page, isNot(contains('one-time')));
        } finally {
          client.close(force: true);
        }
      },
    );
  });

  test(
    'local callback, issued client, PKCE, plan scopes, session and public inference',
    () async {
      expect(await auth.readTokens(), isNull);
      final first = auth.signIn();
      expect(identical(first, auth.signIn()), isTrue);
      final session = await first;
      expect(session.canUsePlan, isTrue);
      expect(session.subject, 'person');
      expect(session.clientId, clientId);
      expect(
        (await CodexAuthService().readTokens())!.email,
        'test@example.com',
      );
      expect(
        await const FlutterSecureStorage().read(key: 'codex.access_token'),
        isNull,
      );
      final url = urls.single;
      expect(url.origin + url.path, '$issuer/api/accounts/authorize');
      final query = url.queryParameters;
      expect(query['client_id'], 'dynamic_agent_client');
      expect(query['agent_name_hint'], 'Clothpicker');
      expect(query['ext_agent_host_id'], startsWith('urn:uuid:'));
      expect(
        query['redirect_uri'],
        matches(r'^http://127\.0\.0\.1:\d+/auth/callback$'),
      );
      expect(query['scope']!.split(' '), unorderedEquals(scope.split(' ')));
      expect(query['resource'], openAiResource);
      expect(query['nonce'], isNotEmpty);
      expect(query['nonce'], isNot(query['state']));
      expect(query['code_challenge_method'], 'S256');
      final exchange = requests.first;
      expect(exchange.path, '$issuer/api/accounts/oauth/token');
      expect(exchange.contentType, Headers.formUrlEncodedContentType);
      expect(exchange.data['redirect_uri'], query['redirect_uri']);
      expect(exchange.data['client_id'], clientId);
      expect(exchange.data['resource'], openAiResource);
      expect(
        query['code_challenge'],
        base64UrlEncode(
          sha256.convert(utf8.encode(exchange.data['code_verifier'])).bytes,
        ).replaceAll('=', ''),
      );
      expect(requests.last.path, '$issuer/.well-known/jwks.json');
      final api = CodexInferenceClient(authService: auth, dio: dio);
      final result = await api.createResponse({
        'input': [],
        'stream': false,
        'store': true,
        'model': 'unavailable',
      });
      expect(result['id'], 'resp');
      expect(requests[2].uri.toString(), 'https://api.openai.com/v1/models');
      final post = requests.last;
      expect(post.uri.toString(), 'https://api.openai.com/v1/responses');
      expect(post.headers['Authorization'], 'Bearer access');
      expect(post.headers.containsKey('originator'), isFalse);
      expect(post.headers.containsKey('ChatGPT-Account-ID'), isFalse);
      expect(post.data['stream'], isTrue);
      expect(post.data['store'], isFalse);
      expect(post.data['model'], 'available');
    },
  );

  test(
    'cancelling while the browser is open closes the callback listener',
    () async {
      final open = Completer<Uri>();
      final service = CodexAuthService(
        browserOpener: (url) async {
          open.complete(url);
        },
      );
      final rejected = expectLater(
        service.signIn(),
        throwsA(isA<ChatGptAuthException>()),
      );
      final redirect = Uri.parse(
        (await open.future).queryParameters['redirect_uri']!,
      );
      service.cancelSignIn();
      await rejected.timeout(const Duration(seconds: 3));
      final socket = await HttpServer.bind(
        InternetAddress.loopbackIPv4,
        redirect.port,
      );
      await socket.close(force: true);
      expect(await service.readTokens(), isNull);
    },
  );

  for (final bad in [
    {'state': 'wrong'},
    {'error': 'access_denied'},
    {'client_id': ''},
    {'client_id': 'dynamic_agent_client'},
    {'iss': 'https://example.org'},
  ]) {
    test('invalid callback $bad cannot initiate token exchange', () async {
      callback = bad;
      await expectLater(auth.signIn(), throwsA(isA<ChatGptAuthException>()));
      expect(requests, isEmpty);
      expect(await auth.readTokens(), isNull);
    });
  }

  for (final bad in <Map<String, dynamic>>[
    {'nonce': 'wrong'},
    {'aud': 'wrong'},
    {'iss': 'wrong'},
    {'exp': 1},
    {'sub': ''},
    {},
  ]) {
    test(
      'rejects unverified identity ${bad.isEmpty ? "signature" : bad.keys.first}',
      () async {
        claims = bad;
        tamper = bad.isEmpty;
        await expectLater(auth.signIn(), throwsA(isA<ChatGptAuthException>()));
        expect(await auth.readTokens(), isNull);
      },
    );
  }

  test(
    'identity alone blocks inference, explicit opt-in reuses the saved registration',
    () async {
      granted = 'openid profile email';
      final user = await auth.signIn();
      expect(user.canUsePlan, isFalse);
      final api = CodexInferenceClient(authService: auth, dio: dio);
      await expectLater(
        api.createResponse({}),
        throwsA(isA<ChatGptAuthException>()),
      );
      expect(requests.length, 2);
      granted = scope;
      final selected = (await auth.sessions.accounts()).single;
      final enabled = await auth.signIn(account: selected, enablePlan: true);
      expect(enabled.canUsePlan, isTrue);
      final query = urls.last.queryParameters;
      expect(query['client_id'], clientId);
      expect(query['prompt'], 'consent');
      expect(query['id_token_hint'], user.idToken);
      expect(query.containsKey('agent_name_hint'), isFalse);
      expect(query['state'], isNot(urls.first.queryParameters['state']));
    },
  );

  test('returning callback cannot switch registration or user', () async {
    final user = await auth.signIn();
    final selected = (await auth.sessions.accounts()).single;
    callback = {'client_id': 'different'};
    await expectLater(
      auth.signIn(account: selected),
      throwsA(isA<ChatGptAuthException>()),
    );
    expect(requests.length, 2);
    callback = {};
    claims = {'sub': 'other'};
    await expectLater(
      auth.signIn(account: selected),
      throwsA(isA<ChatGptAuthException>()),
    );
    expect((await auth.readTokens())!.idToken, user.idToken);
  });

  test(
    'sign-out revokes and clears only credentials, preserving registration and host',
    () async {
      await auth.signIn();
      expect(await auth.signOut(), isTrue);
      expect(await auth.readTokens(), isNull);
      expect(requests.last.path, '$issuer/api/accounts/oauth/revoke');
      expect(requests.last.data, {
        'client_id': clientId,
        'token': 'refresh',
        'token_type_hint': 'refresh_token',
      });
      await auth.signIn(account: (await auth.sessions.accounts()).single);
      final query = urls.last.queryParameters;
      expect(
        query['ext_agent_host_id'],
        urls.first.queryParameters['ext_agent_host_id'],
      );
      expect(query['id_token_hint'], isNull);
      expect(query['client_id'], clientId);
    },
  );

  test('renewals share a single exchange and rotate credentials', () async {
    await auth.signIn();
    final results = await Future.wait([
      auth.refreshTokens(),
      auth.refreshTokens(),
    ]);
    expect(requests.length, 3);
    expect(results.last.accessToken, 'renewed');
    expect(results.last.canUsePlan, isTrue);
    expect((await auth.readTokens())!.refreshToken, 'rotated');
    expect(requests.last.data, {
      'grant_type': 'refresh_token',
      'client_id': clientId,
      'refresh_token': 'refresh',
      'resource': openAiResource,
    });
  });

  test('only a terminal refresh error clears credentials', () async {
    await auth.signIn();
    error = 'temporarily_unavailable';
    await expectLater(
      auth.refreshTokens(),
      throwsA(isA<ChatGptAuthException>()),
    );
    expect(await auth.readTokens(), isNotNull);
    error = 'invalid_grant';
    await expectLater(
      auth.refreshTokens(),
      throwsA(isA<ChatGptAuthException>()),
    );
    expect(await auth.readTokens(), isNull);
    expect(await auth.sessions.accounts(), hasLength(1));
  });

  test(
    'invalid grant reopens authorization with the issued id and fresh state',
    () async {
      error = 'invalid_grant';
      await auth.signIn();
      expect(urls.length, 2);
      expect(urls.last.queryParameters['client_id'], clientId);
      expect(
        urls.last.queryParameters['state'],
        isNot(urls.first.queryParameters['state']),
      );
    },
  );

  for (final refresh in [true, false]) {
    test(
      'late ${refresh ? "refresh" : "login"} cannot undo cancellation',
      () async {
        if (refresh) await auth.signIn();
        started = Completer<void>();
        hold = Completer<void>();
        final rejected = expectLater(
          refresh ? auth.refreshTokens() : auth.signIn(),
          throwsA(isA<ChatGptAuthException>()),
        );
        await started.future;
        if (refresh) {
          await auth.signOut();
        } else {
          auth.cancelSignIn();
        }
        hold!.complete();
        await rejected;
        expect(await auth.readTokens(), isNull);
      },
    );
  }
}
