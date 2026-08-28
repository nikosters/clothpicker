import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:clothpicker/src/auth/codex_auth_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('PKCE generation creates verifier and S256 challenge', () {
    final pkce = CodexAuthService.generatePkce();

    expect(pkce.verifier, isNotEmpty);
    expect(pkce.challenge, isNotEmpty);
    expect(pkce.challenge, isNot(contains('=')));
    expect(pkce.challenge, isNot(pkce.verifier));
  });

  test('OAuth callback validates matching state', () {
    final code = CodexAuthService.validateCallback(
      Uri.parse('http://localhost:1455/auth/callback?code=abc&state=ok'),
      'ok',
    );

    expect(code, 'abc');
  });

  test('OAuth callback rejects mismatched state', () {
    expect(
      () => CodexAuthService.validateCallback(
        Uri.parse('http://localhost:1455/auth/callback?code=abc&state=bad'),
        'ok',
      ),
      throwsA(isA<OAuthStateMismatch>()),
    );
  });

  test('token refresh parsing keeps fallback refresh token', () {
    final tokens = CodexAuthService.parseTokenResponse(
      {
        'access_token': _jwt({
          'https://api.openai.com/auth': {'chatgpt_account_id': 'acct_1'},
        }),
        'expires_in': 60,
      },
      fallbackRefreshToken: 'refresh',
      fallbackIdToken: 'id',
    );

    expect(tokens.refreshToken, 'refresh');
    expect(tokens.idToken, 'id');
    expect(tokens.chatgptAccountId, 'acct_1');
    expect(tokens.expiresAt.isAfter(DateTime.now()), isTrue);
  });

  test('token parsing allows missing ChatGPT account id', () {
    final tokens = CodexAuthService.parseTokenResponse(
      {
        'access_token': _jwt({
          'https://api.openai.com/auth': {'user_id': 'user_1'},
        }),
        'expires_in': 60,
      },
      fallbackRefreshToken: 'refresh',
      fallbackIdToken: 'id',
    );

    expect(tokens.chatgptAccountId, isNull);
    expect(tokens.accessToken, isNotEmpty);
  });

  test('sign-in callback accepts IPv4 and reuses the active attempt', () async {
    var opened = 0;
    final service = CodexAuthService(
      dio: Dio(),
      tokenStore: _MemoryTokenStore(),
      browserOpener: (uri) async {
        opened++;
        final callback = Uri.parse(codexRedirectUri).replace(
          host: '127.0.0.1',
          queryParameters: {
            'code': 'unused',
            'state': '${uri.queryParameters['state']}-wrong',
          },
        );
        Future<void>.delayed(const Duration(milliseconds: 10), () async {
          final client = HttpClient();
          try {
            final request = await client.getUrl(callback);
            final response = await request.close();
            await response.drain<void>();
          } finally {
            client.close(force: true);
          }
        });
      },
    );

    final first = service.signIn();
    final second = service.signIn();

    await expectLater(first, throwsA(isA<OAuthStateMismatch>()));
    await expectLater(second, throwsA(isA<OAuthStateMismatch>()));
    expect(opened, 1);
  });

  test('callback page responds before token exchange finishes', () async {
    final callbackPage = Completer<String>();
    final dio = Dio()
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) => handler.reject(
            DioException(
              requestOptions: options,
              message: 'simulated token exchange failure',
            ),
          ),
        ),
      );
    final service = CodexAuthService(
      dio: dio,
      tokenStore: _MemoryTokenStore(),
      browserOpener: (uri) async {
        final callback = Uri.parse(codexRedirectUri).replace(
          host: '127.0.0.1',
          queryParameters: {
            'code': 'code',
            'state': uri.queryParameters['state'],
          },
        );
        Future<void>.delayed(const Duration(milliseconds: 10), () async {
          final client = HttpClient();
          try {
            final request = await client.getUrl(callback);
            final response = await request.close();
            callbackPage.complete(await utf8.decoder.bind(response).join());
          } catch (error, stackTrace) {
            callbackPage.completeError(error, stackTrace);
          } finally {
            client.close(force: true);
          }
        });
      },
    );

    await expectLater(service.signIn(), throwsA(isA<DioException>()));
    expect(await callbackPage.future, contains('Sign-in received'));
  });

  test(
    'device-code sign-in polls and exchanges with the device redirect',
    () async {
      final requests = <RequestOptions>[];
      final store = _MemoryTokenStore();
      final dio = Dio()
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (options, handler) {
              requests.add(options);
              if (options.path.endsWith('/deviceauth/usercode')) {
                handler.resolve(
                  Response(
                    requestOptions: options,
                    statusCode: 200,
                    data: {
                      'device_auth_id': 'device-auth-id',
                      'user_code': 'CODE-1234',
                      'interval': '5',
                    },
                  ),
                );
                return;
              }
              if (options.path.endsWith('/deviceauth/token')) {
                handler.resolve(
                  Response(
                    requestOptions: options,
                    statusCode: 200,
                    data: {
                      'authorization_code': 'authorization-code',
                      'code_challenge': 'challenge',
                      'code_verifier': 'verifier',
                    },
                  ),
                );
                return;
              }
              handler.resolve(
                Response(
                  requestOptions: options,
                  statusCode: 200,
                  data: {
                    'access_token': _jwt({
                      'https://api.openai.com/auth': {
                        'chatgpt_account_id': 'account-id',
                      },
                    }),
                    'refresh_token': 'refresh-token',
                    'id_token': 'id-token',
                    'expires_in': 3600,
                  },
                ),
              );
            },
          ),
        );
      final service = CodexAuthService(dio: dio, tokenStore: store);

      final session = await service.startDeviceSignIn();
      final tokens = await session.complete();

      expect(session.userCode, 'CODE-1234');
      expect(session.verificationUri.toString(), codexDeviceVerificationUri);
      expect(tokens.chatgptAccountId, 'account-id');
      expect(store.tokens, same(tokens));
      final exchange = requests.singleWhere(
        (request) => request.path.endsWith('/oauth/token'),
      );
      expect(
        (exchange.data as Map<String, Object?>)['redirect_uri'],
        codexDeviceRedirectUri,
      );
    },
  );

  test(
    'device-code sign-in explains when the account setting is off',
    () async {
      final dio = Dio()
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (options, handler) => handler.resolve(
              Response(
                requestOptions: options,
                statusCode: 404,
                data: const <String, Object?>{},
              ),
            ),
          ),
        );
      final service = CodexAuthService(
        dio: dio,
        tokenStore: _MemoryTokenStore(),
      );

      await expectLater(
        service.startDeviceSignIn(),
        throwsA(
          isA<CodexDeviceAuthException>().having(
            (error) => error.toString(),
            'message',
            contains('ChatGPT Security settings'),
          ),
        ),
      );
    },
  );
}

String _jwt(Map<String, Object?> claims) {
  String segment(Object value) =>
      base64UrlEncode(utf8.encode(jsonEncode(value))).replaceAll('=', '');
  return '${segment({'alg': 'none'})}.${segment(claims)}.';
}

class _MemoryTokenStore implements CodexTokenStore {
  CodexAuthTokens? tokens;

  @override
  Future<void> clear() async => tokens = null;

  @override
  Future<CodexAuthTokens?> read() async => tokens;

  @override
  Future<void> save(CodexAuthTokens tokens) async {
    this.tokens = tokens;
  }
}
