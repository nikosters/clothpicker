import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:url_launcher/url_launcher.dart';

import '../network/dio_factory.dart';

const codexOAuthClientId = 'app_EMoamEEZ73f0CkXaXp7hrann';
const codexRedirectUri = 'http://localhost:1455/auth/callback';
const codexCallbackPath = '/auth/callback';

typedef BrowserOpener = Future<void> Function(Uri uri);

class PkcePair {
  const PkcePair({required this.verifier, required this.challenge});

  final String verifier;
  final String challenge;
}

class CodexAuthTokens {
  const CodexAuthTokens({
    required this.accessToken,
    required this.refreshToken,
    required this.idToken,
    required this.expiresAt,
    this.chatgptAccountId,
  });

  final String accessToken;
  final String refreshToken;
  final String idToken;
  final DateTime expiresAt;
  final String? chatgptAccountId;

  bool get shouldRefresh =>
      DateTime.now().isAfter(expiresAt.subtract(const Duration(minutes: 2)));
}

abstract class CodexTokenStore {
  Future<void> save(CodexAuthTokens tokens);
  Future<CodexAuthTokens?> read();
  Future<void> clear();
}

class SecureCodexTokenStore implements CodexTokenStore {
  SecureCodexTokenStore([FlutterSecureStorage? storage])
    : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  static const _accessToken = 'codex.access_token';
  static const _refreshToken = 'codex.refresh_token';
  static const _idToken = 'codex.id_token';
  static const _expiresAt = 'codex.expires_at';
  static const _accountId = 'codex.chatgpt_account_id';

  @override
  Future<void> save(CodexAuthTokens tokens) async {
    final accountId = tokens.chatgptAccountId;
    await Future.wait([
      _storage.write(key: _accessToken, value: tokens.accessToken),
      _storage.write(key: _refreshToken, value: tokens.refreshToken),
      _storage.write(key: _idToken, value: tokens.idToken),
      _storage.write(
        key: _expiresAt,
        value: tokens.expiresAt.toIso8601String(),
      ),
      if (accountId == null)
        _storage.delete(key: _accountId)
      else
        _storage.write(key: _accountId, value: accountId),
    ]);
  }

  @override
  Future<CodexAuthTokens?> read() async {
    final values = await Future.wait([
      _storage.read(key: _accessToken),
      _storage.read(key: _refreshToken),
      _storage.read(key: _idToken),
      _storage.read(key: _expiresAt),
      _storage.read(key: _accountId),
    ]);
    if (values.take(4).any((value) => value == null)) {
      return null;
    }
    return CodexAuthTokens(
      accessToken: values[0]!,
      refreshToken: values[1]!,
      idToken: values[2]!,
      expiresAt: DateTime.parse(values[3]!),
      chatgptAccountId: values[4],
    );
  }

  @override
  Future<void> clear() => _storage.deleteAll();
}

class OAuthStateMismatch implements Exception {
  OAuthStateMismatch(this.expected, this.actual);

  final String expected;
  final String? actual;

  @override
  String toString() => 'OAuth state mismatch';
}

class CodexAuthService {
  CodexAuthService({
    Dio? dio,
    CodexTokenStore? tokenStore,
    BrowserOpener? browserOpener,
  }) : _dio =
           dio ??
           createAppDio(
             BaseOptions(
               connectTimeout: const Duration(seconds: 30),
               receiveTimeout: const Duration(seconds: 30),
             ),
           ),
       _tokenStore = tokenStore ?? SecureCodexTokenStore(),
       _browserOpener = browserOpener ?? _defaultBrowserOpener;

  final Dio _dio;
  final CodexTokenStore _tokenStore;
  final BrowserOpener _browserOpener;
  Future<CodexAuthTokens>? _activeSignIn;

  static PkcePair generatePkce([Random? random]) {
    final bytes = List<int>.generate(
      32,
      (_) => (random ?? Random.secure()).nextInt(256),
    );
    final verifier = _base64UrlNoPadding(bytes);
    final challenge = _base64UrlNoPadding(
      sha256.convert(utf8.encode(verifier)).bytes,
    );
    return PkcePair(verifier: verifier, challenge: challenge);
  }

  static String generateState([Random? random]) {
    final generator = random ?? Random.secure();
    final bytes = List<int>.generate(24, (_) => generator.nextInt(256));
    return _base64UrlNoPadding(bytes);
  }

  static String? validateCallback(Uri callbackUri, String expectedState) {
    final state = callbackUri.queryParameters['state'];
    if (state != expectedState) {
      throw OAuthStateMismatch(expectedState, state);
    }
    return callbackUri.queryParameters['code'];
  }

  Future<CodexAuthTokens?> readTokens() => _tokenStore.read();

  Future<void> signOut() => _tokenStore.clear();

  Future<CodexAuthTokens> signIn() async {
    final active = _activeSignIn;
    if (active != null) {
      return active;
    }

    final signIn = _performSignIn();
    _activeSignIn = signIn;
    try {
      return await signIn;
    } finally {
      _activeSignIn = null;
    }
  }

  Future<CodexAuthTokens> _performSignIn() async {
    final pkce = generatePkce();
    final state = generateState();
    final server = await _bindCallbackServer();
    try {
      await _browserOpener(_authorizeUri(pkce.challenge, state));
      final request = await server
          .where((request) => request.uri.path == codexCallbackPath)
          .first
          .timeout(const Duration(minutes: 5));
      try {
        final code = validateCallback(request.uri, state);
        if (code == null || code.isEmpty) {
          throw StateError(
            'OAuth callback did not include an authorization code.',
          );
        }
        final tokens = await exchangeCode(
          code: code,
          codeVerifier: pkce.verifier,
        );
        await _tokenStore.save(tokens);
        await _writeCallbackPage(
          request,
          'Sign-in complete',
          'You can return to Clothpicker.',
        );
        return tokens;
      } catch (error) {
        final stateMismatch = error is OAuthStateMismatch;
        await _writeCallbackPage(
          request,
          stateMismatch
              ? 'OAuth callback did not match this sign-in attempt'
              : 'Sign-in reached Clothpicker, but token exchange failed',
          stateMismatch
              ? 'Close this browser tab and start sign-in again from Clothpicker.'
              : error.toString(),
        );
        rethrow;
      }
    } finally {
      await server.close(force: true);
    }
  }

  Future<HttpServer> _bindCallbackServer() async {
    try {
      return await HttpServer.bind(
        InternetAddress.loopbackIPv6,
        1455,
        v6Only: false,
      );
    } on SocketException {
      return HttpServer.bind(InternetAddress.loopbackIPv4, 1455);
    }
  }

  Future<void> _writeCallbackPage(
    HttpRequest request,
    String title,
    String body,
  ) async {
    final escapedTitle = const HtmlEscape().convert(title);
    final escapedBody = const HtmlEscape().convert(body);
    request.response
      ..headers.contentType = ContentType.html
      ..write('''
<!doctype html>
<html>
  <head>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>$escapedTitle</title>
  </head>
  <body style="font-family: sans-serif; padding: 24px; line-height: 1.4;">
    <h1>$escapedTitle</h1>
    <p>$escapedBody</p>
  </body>
</html>
''');
    await request.response.close();
  }

  Uri _authorizeUri(String challenge, String state) {
    return Uri.https('auth.openai.com', '/oauth/authorize', {
      'response_type': 'code',
      'client_id': codexOAuthClientId,
      'redirect_uri': codexRedirectUri,
      'scope': 'openid profile email offline_access',
      'code_challenge': challenge,
      'code_challenge_method': 'S256',
      'id_token_add_organizations': 'true',
      'codex_cli_simplified_flow': 'true',
      'state': state,
      'originator': 'codex_cli_rs',
    });
  }

  Future<CodexAuthTokens> exchangeCode({
    required String code,
    required String codeVerifier,
  }) async {
    final response = await _dio.post<Map<String, Object?>>(
      'https://auth.openai.com/oauth/token',
      data: {
        'grant_type': 'authorization_code',
        'client_id': codexOAuthClientId,
        'code': code,
        'redirect_uri': codexRedirectUri,
        'code_verifier': codeVerifier,
      },
    );
    return parseTokenResponse(response.data ?? const {});
  }

  Future<CodexAuthTokens> refreshTokens() async {
    final current = await _tokenStore.read();
    if (current == null) {
      throw StateError('Cannot refresh without stored Codex tokens.');
    }
    final response = await _dio.post<Map<String, Object?>>(
      'https://auth.openai.com/oauth/token',
      data: {
        'grant_type': 'refresh_token',
        'client_id': codexOAuthClientId,
        'refresh_token': current.refreshToken,
      },
    );
    final tokens = parseTokenResponse(
      response.data ?? const {},
      fallbackRefreshToken: current.refreshToken,
      fallbackIdToken: current.idToken,
    );
    await _tokenStore.save(tokens);
    return tokens;
  }

  static CodexAuthTokens parseTokenResponse(
    Map<String, Object?> data, {
    String? fallbackRefreshToken,
    String? fallbackIdToken,
  }) {
    final accessToken = data['access_token'] as String?;
    if (accessToken == null || accessToken.isEmpty) {
      throw FormatException('Missing access_token in OAuth token response.');
    }
    final refreshToken =
        data['refresh_token'] as String? ?? fallbackRefreshToken;
    final idToken = data['id_token'] as String? ?? fallbackIdToken ?? '';
    final expiresIn = data['expires_in'] is num
        ? (data['expires_in']! as num).toInt()
        : 3600;
    final accountId = deriveAccountId(
      data,
      accessToken: accessToken,
      idToken: idToken,
    );
    if (refreshToken == null || refreshToken.isEmpty) {
      throw FormatException('Missing refresh_token in OAuth token response.');
    }
    return CodexAuthTokens(
      accessToken: accessToken,
      refreshToken: refreshToken,
      idToken: idToken,
      expiresAt: DateTime.now().add(Duration(seconds: expiresIn)),
      chatgptAccountId: accountId,
    );
  }

  static String? deriveAccountId(
    Map<String, Object?> data, {
    required String accessToken,
    required String idToken,
  }) {
    for (final key in const ['chatgpt_account_id', 'account_id']) {
      final direct = _nonEmptyString(data[key]);
      if (direct != null) {
        return direct;
      }
    }
    return _accountIdFromJwt(accessToken) ?? _accountIdFromJwt(idToken);
  }

  static String? _accountIdFromJwt(String token) {
    if (token.isEmpty) {
      return null;
    }
    try {
      final claims = JwtDecoder.decode(token);
      final auth = claims['https://api.openai.com/auth'];
      if (auth is Map) {
        for (final key in const [
          'chatgpt_account_id',
          'account_id',
          'workspace_id',
        ]) {
          final value = _nonEmptyString(auth[key]);
          if (value != null) {
            return value;
          }
        }
      }
      for (final key in const [
        'https://api.openai.com/auth/chatgpt_account_id',
        'https://auth.openai.com/chatgpt_account_id',
        'chatgpt_account_id',
        'account_id',
        'workspace_id',
      ]) {
        final value = _nonEmptyString(claims[key]);
        if (value != null) {
          return value;
        }
      }
    } on Object {
      return null;
    }
    return null;
  }

  static String? _nonEmptyString(Object? value) {
    if (value is String && value.trim().isNotEmpty) {
      return value.trim();
    }
    return null;
  }

  static String _base64UrlNoPadding(List<int> bytes) {
    return base64UrlEncode(bytes).replaceAll('=', '');
  }

  static Future<void> _defaultBrowserOpener(Uri uri) async {
    final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!opened) {
      throw StateError('Could not open OAuth authorization URL.');
    }
  }
}
