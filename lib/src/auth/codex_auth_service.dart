import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:url_launcher/url_launcher.dart';

import '../network/dio_factory.dart';
import 'chatgpt_session.dart';
import 'openai_identity.dart';

export 'chatgpt_session.dart' show ChatGptAccount, CodexAuthTokens;

const openAiResource = 'https://api.openai.com/v1';
const _register = 'dynamic_agent_client';
const _callbackPath = '/auth/callback';
const _scopes =
    'openid profile email offline_access resource.invoke chatgpt.tokens.use.direct';
const _tokenEndpoint = '$openAiIssuer/api/accounts/oauth/token';
const _revocationEndpoint = '$openAiIssuer/api/accounts/oauth/revoke';
const _expired = ChatGptAuthException(
  'Sign in again with ChatGPT in Settings.',
);
const _cancelled = ChatGptAuthException('Sign-in cancelled.');

class ChatGptAuthException implements Exception {
  const ChatGptAuthException(this.message);
  final String message;
  @override
  String toString() => message;
}

String _encode(List<int> bytes) => base64UrlEncode(bytes).replaceAll('=', '');
String _random() {
  final rng = Random.secure();
  return _encode(List.generate(32, (_) => rng.nextInt(256)));
}

typedef BrowserOpener = Future<void> Function(Uri uri);

class CodexAuthService {
  CodexAuthService({
    Dio? dio,
    FlutterSecureStorage? storage,
    BrowserOpener? browserOpener,
    this.onChanged,
  }) : _dio =
           dio ??
           createAppDio(
             BaseOptions(
               connectTimeout: const Duration(seconds: 15),
               receiveTimeout: const Duration(seconds: 20),
             ),
           ),
       sessions = ChatGptSessions(storage ?? const FlutterSecureStorage()),
       _open = browserOpener ?? _openBrowser;

  final Dio _dio;
  final ChatGptSessions sessions;
  final BrowserOpener _open;
  final void Function()? onChanged;
  Future<CodexAuthTokens>? _signingIn;
  Future<CodexAuthTokens>? _refresh;
  Future<void> _writes = Future.value();
  HttpServer? _listener;
  int _version = 0;
  bool _signingOut = false;

  static Future<void> _openBrowser(Uri uri) async {
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw const ChatGptAuthException('Open a system browser to continue.');
    }
  }

  Future<void> _write(Future<void> Function() operation) {
    final next = _writes.then((_) => operation());
    _writes = next.catchError((Object _) {});
    return next;
  }

  Future<CodexAuthTokens?> readTokens() async {
    await _writes;
    if (_signingOut) return null;
    return sessions.read();
  }

  void cancelSignIn() {
    if (_signingIn == null) return;
    _version++;
    unawaited(_listener?.close(force: true));
  }

  Future<CodexAuthTokens> signIn({
    ChatGptAccount? account,
    bool enablePlan = false,
  }) {
    if (_signingOut) throw _expired;
    return _signingIn ??= _authorize(account, enablePlan, _version)
        .whenComplete(() {
          _signingIn = null;
        });
  }

  Future<CodexAuthTokens> _authorize(
    ChatGptAccount? account,
    bool enablePlan,
    int version,
  ) async {
    final host = await sessions.hostId();
    final previous = account == null
        ? null
        : await sessions.read(account.clientId);
    String? clientId = account?.clientId;
    // A consumed authorization code must never be retried. Re-authorize once
    // using the already issued registration if OpenAI rejects the grant.
    for (int attempt = 0; attempt < 2; attempt++) {
      final verifier = _random();
      final state = _random();
      final nonce = _random();
      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      _listener = server;
      final redirect = 'http://127.0.0.1:${server.port}$_callbackPath';
      late final String code;
      try {
        if (version != _version) throw _cancelled;
        final url = Uri.parse('$openAiIssuer/api/accounts/authorize').replace(
          queryParameters: {
            'client_id': clientId ?? _register,
            if (clientId == null) 'agent_name_hint': 'Clothpicker',
            'ext_agent_host_id': host,
            if (previous != null) 'id_token_hint': previous.idToken,
            if (enablePlan) 'prompt': 'consent',
            'response_type': 'code',
            'redirect_uri': redirect,
            'scope': _scopes,
            'resource': openAiResource,
            'state': state,
            'nonce': nonce,
            'code_challenge_method': 'S256',
            'code_challenge': _encode(
              sha256.convert(utf8.encode(verifier)).bytes,
            ),
          },
        );
        final result = await _callback(server, url, state, clientId);
        code = result.code;
        clientId = result.clientId;
      } finally {
        _listener = null;
        await server.close(force: true);
      }
      if (version != _version) throw _cancelled;
      try {
        final data = await _exchange({
          'grant_type': 'authorization_code',
          'client_id': clientId,
          'code': code,
          'code_verifier': verifier,
          'redirect_uri': redirect,
        });
        final tokens = await _tokens(
          data,
          clientId,
          nonce: nonce,
          subject: account?.subject,
        );
        await _write(() async {
          if (version != _version) throw _cancelled;
          await sessions.save(tokens, activate: true);
          _version++;
          _refresh = null;
          onChanged?.call();
        });
        return tokens;
      } on DioException catch (error) {
        if (_errorCode(error) == 'invalid_grant' && attempt == 0) continue;
        throw const ChatGptAuthException(
          'Could not complete ChatGPT sign-in. Please try again.',
        );
      }
    }
    throw _expired;
  }

  Future<({String code, String clientId})> _callback(
    HttpServer server,
    Uri url,
    String state,
    String? savedId,
  ) async {
    final result = Completer<({String code, String clientId})>();
    final subscription = server.listen(
      (request) async {
        final response = request.response;
        if (request.method != 'GET' ||
            request.uri.path != _callbackPath ||
            request.headers.host != '127.0.0.1' ||
            result.isCompleted) {
          response.statusCode = HttpStatus.notFound;
          await response.close();
          return;
        }
        final query = request.uri.queryParameters;
        final id = query['client_id'] ?? savedId;
        final code = query['code'];
        final validState =
            query['state'] == state &&
            (query['iss'] ?? openAiIssuer) == openAiIssuer &&
            request.uri.queryParametersAll.values.every((v) => v.length == 1);
        final success =
            validState &&
            !query.containsKey('error') &&
            code != null &&
            code.isNotEmpty &&
            id != null &&
            id.isNotEmpty &&
            id != _register &&
            (savedId == null || savedId == id);
        response.headers
          ..contentType = ContentType.html
          ..set('Cache-Control', 'no-store')
          ..set('Referrer-Policy', 'no-referrer')
          ..set('Content-Security-Policy', "default-src 'none'");
        response.write(
          '<!doctype html><meta name="viewport" content="width=device-width,initial-scale=1"><title>Clothpicker</title><h2>${success ? "Return to Clothpicker to finish signing in." : "Sign-in did not complete. Return to Clothpicker."}</h2>',
        );
        try {
          await response.close();
        } on IOException {
          // A closed browser tab does not invalidate a received callback.
        } finally {
          if (!result.isCompleted) {
            if (success) {
              result.complete((code: code, clientId: id));
            } else {
              result.completeError(
                validState && query['error'] == 'access_denied'
                    ? _cancelled
                    : const ChatGptAuthException(
                        'Could not verify the ChatGPT callback. Try again.',
                      ),
              );
            }
          }
        }
      },
      onDone: () {
        if (!result.isCompleted) result.completeError(_cancelled);
      },
      onError: (Object error) {
        if (!result.isCompleted) result.completeError(_cancelled);
      },
    );
    try {
      // The listener is live before the system browser opens.
      unawaited(
        Future.sync(() => _open(url)).catchError((Object _) {
          if (!result.isCompleted) {
            result.completeError(
              const ChatGptAuthException('Could not open the system browser.'),
            );
          }
        }),
      );
      return await result.future.timeout(
        const Duration(minutes: 5),
        onTimeout: () =>
            throw const ChatGptAuthException('Sign-in timed out. Try again.'),
      );
    } finally {
      await subscription.cancel();
    }
  }

  Future<Map<String, dynamic>> _exchange(Map<String, String> grant) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _tokenEndpoint,
      data: {...grant, 'resource': openAiResource},
      options: Options(
        contentType: Headers.formUrlEncodedContentType,
        followRedirects: false,
      ),
    );
    return response.data ?? {};
  }

  Future<CodexAuthTokens> _tokens(
    Map<String, dynamic> data,
    String clientId, {
    String? nonce,
    String? subject,
    CodexAuthTokens? current,
  }) async {
    final access = data['access_token'];
    final refresh = data['refresh_token'] ?? current?.refreshToken;
    final id = data['id_token'] ?? current?.idToken;
    final expiry = data['expires_in'];
    final scope = data['scope'] as String?;
    final scopes =
        scope?.split(RegExp(r'\s+')).toSet() ?? current?.scopes ?? <String>{};
    if (access is! String ||
        access.isEmpty ||
        id is! String ||
        id.isEmpty ||
        expiry is! int ||
        expiry <= 0 ||
        data['token_type']?.toString().toLowerCase() != 'bearer' ||
        (scopes.contains('offline_access') &&
            (refresh is! String || refresh.isEmpty))) {
      throw const ChatGptAuthException(
        'Incomplete ChatGPT credentials. Sign in again.',
      );
    }
    var identity = (subject: current?.subject ?? '', email: current?.email);
    if (current == null || current.idToken != id) {
      try {
        identity = await verifyOpenAiIdentity(
          _dio,
          id,
          clientId: clientId,
          nonce: nonce,
          subject: subject,
        );
      } on DioException {
        throw const ChatGptAuthException(
          'Could not reach OpenAI to verify your account.',
        );
      } on Object {
        throw const ChatGptAuthException(
          'Could not verify your ChatGPT identity. Check the selected account and device clock.',
        );
      }
    }
    return CodexAuthTokens(
      clientId: clientId,
      subject: identity.subject,
      email: identity.email ?? current?.email,
      accessToken: access,
      refreshToken: refresh,
      idToken: id,
      expiresAt: DateTime.now().add(Duration(seconds: expiry)),
      scopes: scopes,
    );
  }

  String? _errorCode(DioException error) {
    final data = error.response?.data;
    if (data is! Map) return null;
    final value = data['error'];
    return (value is Map ? value['code'] : value ?? data['code'])?.toString();
  }

  Future<CodexAuthTokens> refreshTokens() {
    if (_signingOut) throw _expired;
    final active = _refresh;
    if (active != null) return active;
    final future = _renew(_version);
    _refresh = future;
    return future.whenComplete(() {
      if (identical(_refresh, future)) _refresh = null;
    });
  }

  Future<CodexAuthTokens> _renew(int version) async {
    final current = await readTokens();
    if (current == null || version != _version) throw _expired;
    final refresh = current.refreshToken;
    if (refresh == null) {
      await invalidate(current);
      throw _expired;
    }
    try {
      final data = await _exchange({
        'grant_type': 'refresh_token',
        'client_id': current.clientId,
        'refresh_token': refresh,
      });
      final tokens = await _tokens(
        data,
        current.clientId,
        current: current,
        subject: current.subject,
      );
      await _write(() async {
        if (version != _version) throw _expired;
        await sessions.save(tokens, activate: false);
        onChanged?.call();
      });
      return tokens;
    } on DioException catch (error) {
      if (const {
        'invalid_grant',
        'invalid_refresh_token',
        'token_expired',
        'refresh_token_expired',
        'refresh_token_invalidated',
        'refresh_token_reused',
      }.contains(_errorCode(error))) {
        await invalidate(current);
        throw _expired;
      }
      throw const ChatGptAuthException(
        'Could not renew ChatGPT access. Try again later.',
      );
    }
  }

  Future<void> invalidate(CodexAuthTokens rejected) => _write(() async {
    final saved = await sessions.read(rejected.clientId);
    if (saved?.accessToken == rejected.accessToken) {
      await sessions.clear(rejected.clientId);
      onChanged?.call();
    }
  });

  Future<bool> signOut() async {
    _signingOut = true;
    _version++;
    _refresh = null;
    unawaited(_listener?.close(force: true));
    try {
      await _writes;
      final current = await sessions.read();
      if (current == null) return true;
      try {
        if (current.refreshToken == null) return true;
        for (int attempt = 0; attempt < 2; attempt++) {
          try {
            final response = await _dio.post<String>(
              _revocationEndpoint,
              data: {
                'client_id': current.clientId,
                'token': current.refreshToken,
                'token_type_hint': 'refresh_token',
              },
              options: Options(
                contentType: Headers.formUrlEncodedContentType,
                responseType: ResponseType.plain,
                followRedirects: false,
              ),
            );
            return response.statusCode == 200;
          } on DioException catch (error) {
            if ((error.response?.statusCode ?? 500) < 500 || attempt == 1) {
              return false;
            }
            await Future<void>.delayed(const Duration(milliseconds: 500));
          }
        }
        return false;
      } finally {
        await _write(() => sessions.clear(current.clientId));
      }
    } finally {
      _signingOut = false;
      onChanged?.call();
    }
  }
}
