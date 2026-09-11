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
const codexDeviceVerificationUri = 'https://auth.openai.com/codex/device';
const codexDeviceRedirectUri = 'https://auth.openai.com/deviceauth/callback';
const _codexDeviceCodeUri =
    'https://auth.openai.com/api/accounts/deviceauth/usercode';
const _codexDeviceTokenUri =
    'https://auth.openai.com/api/accounts/deviceauth/token';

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
    final expiresAt = DateTime.tryParse(values[3]!);
    if (expiresAt == null) {
      return null;
    }
    return CodexAuthTokens(
      accessToken: values[0]!,
      refreshToken: values[1]!,
      idToken: values[2]!,
      expiresAt: expiresAt,
      chatgptAccountId: values[4],
    );
  }

  @override
  Future<void> clear() => Future.wait([
    _storage.delete(key: _accessToken),
    _storage.delete(key: _refreshToken),
    _storage.delete(key: _idToken),
    _storage.delete(key: _expiresAt),
    _storage.delete(key: _accountId),
  ]);
}

class OAuthStateMismatch implements Exception {
  OAuthStateMismatch(this.expected, this.actual);

  final String expected;
  final String? actual;

  @override
  String toString() => 'OAuth state mismatch';
}

class CodexDeviceAuthException implements Exception {
  const CodexDeviceAuthException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() => message;
}

class CodexDeviceAuthCancelled implements Exception {
  const CodexDeviceAuthCancelled();

  @override
  String toString() => 'Device sign-in was cancelled.';
}

class CodexDeviceAuthSession {
  CodexDeviceAuthSession._({
    required this.verificationUri,
    required this.userCode,
    required this.interval,
    required this.expiresAt,
    required int sessionVersion,
    required String deviceAuthId,
    required CodexAuthService service,
  }) : _sessionVersion = sessionVersion,
       _deviceAuthId = deviceAuthId,
       _service = service;

  final Uri verificationUri;
  final String userCode;
  final Duration interval;
  final DateTime expiresAt;
  final CancelToken _cancelToken = CancelToken();
  final _statusChanges = StreamController<String>.broadcast();
  String status = 'Waiting for sign-in approval…';
  Stream<String> get statusChanges => _statusChanges.stream;

  void _setStatus(String value) {
    status = value;
    if (!_statusChanges.isClosed) _statusChanges.add(value);
  }

  Future<void> _pause(Duration duration) async {
    final elapsed = Completer<void>();
    final timer = Timer(duration, elapsed.complete);
    try {
      await Future.any([elapsed.future, _cancelled.future]);
    } finally {
      timer.cancel();
    }
  }

  final int _sessionVersion;
  final String _deviceAuthId;
  final CodexAuthService _service;
  final Completer<void> _cancelled = Completer<void>();
  Future<CodexAuthTokens>? _completion;

  Future<void> openBrowser() => _service._browserOpener(verificationUri);

  Future<CodexAuthTokens> complete() async {
    final active = _completion ??= _service._completeDeviceSignIn(this);
    try {
      return await active;
    } catch (_) {
      if (identical(_completion, active)) _completion = null;
      rethrow;
    }
  }

  void cancel() {
    if (!_cancelled.isCompleted) {
      _cancelled.complete();
      _cancelToken.cancel();
      unawaited(_statusChanges.close());
    }
  }

  bool get isCancelled => _cancelled.isCompleted;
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
  Future<CodexAuthTokens>? _activeRefresh;
  Future<void> _storeOperation = Future.value();
  int _sessionVersion = 0;

  Future<void> _serializeStore(Future<void> Function() operation) {
    final next = _storeOperation.then((_) => operation());
    _storeOperation = next.then<void>(
      (_) {},
      onError: (Object _, StackTrace __) {},
    );
    return next;
  }

  Future<void> _saveTokens(CodexAuthTokens tokens, int version) {
    return _serializeStore(() async {
      if (version != _sessionVersion) {
        throw StateError('Sign-in was cancelled.');
      }
      await _tokenStore.save(tokens);
    });
  }

  static PkcePair generatePkce([Random? random]) {
    final generator = random ?? Random.secure();
    final bytes = List<int>.generate(32, (_) => generator.nextInt(256));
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

  Future<void> signOut() {
    _sessionVersion++;
    _activeRefresh = null;
    return _serializeStore(_tokenStore.clear);
  }

  Future<CodexDeviceAuthSession> startDeviceSignIn() async {
    final version = _sessionVersion;
    final response = await _dio.post<Map<String, Object?>>(
      _codexDeviceCodeUri,
      data: {'client_id': codexOAuthClientId},
      options: Options(
        contentType: Headers.jsonContentType,
        validateStatus: (status) => status != null,
      ),
    );
    final status = response.statusCode ?? 0;
    if (status < 200 || status >= 300) {
      if (status == HttpStatus.notFound) {
        throw const CodexDeviceAuthException(
          'Device-code login is not enabled. Enable it in ChatGPT Security settings, then try again.',
          statusCode: HttpStatus.notFound,
        );
      }
      throw CodexDeviceAuthException(
        _deviceAuthError(
          response.data,
          fallback: 'Could not start device sign-in.',
        ),
        statusCode: status,
      );
    }
    final data = response.data ?? const {};
    final deviceAuthId = data['device_auth_id'] as String?;
    final userCode =
        data['user_code'] as String? ?? data['usercode'] as String?;
    final interval = _deviceAuthInterval(data['interval']);
    if (deviceAuthId == null ||
        deviceAuthId.isEmpty ||
        userCode == null ||
        userCode.isEmpty) {
      throw const CodexDeviceAuthException(
        'OpenAI returned an invalid device sign-in response.',
      );
    }
    return CodexDeviceAuthSession._(
      verificationUri: Uri.parse(codexDeviceVerificationUri),
      userCode: userCode,
      interval: interval,
      expiresAt: DateTime.now().add(
        Duration(
          seconds: int.tryParse('${data['expires_in']}')?.clamp(1, 900) ?? 900,
        ),
      ),
      deviceAuthId: deviceAuthId,
      service: this,
      sessionVersion: version,
    );
  }

  Future<CodexAuthTokens> _completeDeviceSignIn(
    CodexDeviceAuthSession session,
  ) async {
    String? code;
    String? verifier;
    var failures = 0;
    while (DateTime.now().isBefore(session.expiresAt)) {
      if (session.isCancelled || session._sessionVersion != _sessionVersion) {
        throw const CodexDeviceAuthCancelled();
      }
      Duration delay = session.interval;
      try {
        if (code != null && verifier != null) {
          session._setStatus('Finishing sign-in…');
          final tokens = await exchangeCode(
            code: code,
            codeVerifier: verifier,
            redirectUri: codexDeviceRedirectUri,
            cancelToken: session._cancelToken,
          );
          if (session.isCancelled ||
              session._sessionVersion != _sessionVersion) {
            throw const CodexDeviceAuthCancelled();
          }
          await _serializeStore(() async {
            if (session.isCancelled ||
                session._sessionVersion != _sessionVersion) {
              throw const CodexDeviceAuthCancelled();
            }
            await _tokenStore.save(tokens);
          });
          return tokens;
        }
        final response = await _dio.post<Map<String, Object?>>(
          _codexDeviceTokenUri,
          data: {
            'device_auth_id': session._deviceAuthId,
            'user_code': session.userCode,
          },
          cancelToken: session._cancelToken,
          options: Options(
            contentType: Headers.jsonContentType,
            validateStatus: (status) => status != null,
          ),
        );
        if (session.isCancelled || session._sessionVersion != _sessionVersion) {
          throw const CodexDeviceAuthCancelled();
        }
        final status = response.statusCode ?? 0;
        if (status >= 200 && status < 300) {
          final data = response.data ?? const {};
          code = data['authorization_code'] as String?;
          verifier = data['code_verifier'] as String?;
          if (code == null ||
              code.isEmpty ||
              verifier == null ||
              verifier.isEmpty) {
            throw const CodexDeviceAuthException(
              'OpenAI returned an invalid device authorization. Start sign-in again.',
            );
          }
          continue;
        }
        if (status == 429 || status >= 500) {
          failures++;
          delay = _retryDelay(
            session.interval,
            failures,
            response.headers.value('retry-after'),
          );
          session._setStatus('OpenAI is temporarily unavailable. Retrying…');
        } else if (status == HttpStatus.forbidden ||
            status == HttpStatus.notFound) {
          failures = 0;
          session._setStatus('Waiting for sign-in approval…');
        } else {
          throw CodexDeviceAuthException(
            _deviceAuthError(
              response.data,
              fallback: 'Device sign-in failed. Start sign-in again.',
            ),
            statusCode: status,
          );
        }
      } on DioException catch (error) {
        if (session.isCancelled || CancelToken.isCancel(error)) {
          throw const CodexDeviceAuthCancelled();
        }
        if (!_isTemporaryAuthError(error)) {
          throw CodexDeviceAuthException(
            authErrorMessage(error),
            statusCode: error.response?.statusCode,
          );
        }
        failures++;
        delay = _retryDelay(
          session.interval,
          failures,
          error.response?.headers.value('retry-after'),
        );
        session._setStatus('${authErrorMessage(error)} Retrying…');
      }
      final remaining = session.expiresAt.difference(DateTime.now());
      if (remaining <= Duration.zero) break;
      await session._pause(delay < remaining ? delay : remaining);
    }
    throw const CodexDeviceAuthException(
      'The device code expired. Start sign-in again.',
    );
  }

  static Duration _retryDelay(
    Duration interval,
    int failures,
    String? retryAfter,
  ) {
    final seconds = int.tryParse(retryAfter ?? '');
    DateTime? date;
    if (seconds == null && retryAfter != null) {
      try {
        date = HttpDate.parse(retryAfter);
      } on FormatException {
        /* Ignore invalid headers. */
      }
    }
    final requested =
        seconds ?? date?.difference(DateTime.now()).inSeconds ?? 0;
    return Duration(
      seconds: max(
        requested,
        max(interval.inSeconds, min(30, 1 << min(failures, 5))),
      ),
    );
  }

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
    final version = _sessionVersion;
    final pkce = generatePkce();
    final state = generateState();
    final servers = await _OAuthCallbackServers.bind();
    try {
      await _browserOpener(_authorizeUri(pkce.challenge, state));
      final request = await servers.waitForCallback(const Duration(minutes: 5));
      String? code;
      try {
        code = validateCallback(request.uri, state);
        if (code == null || code.isEmpty) {
          throw StateError(
            'OAuth callback did not include an authorization code.',
          );
        }
        await _writeCallbackPage(
          request,
          'Sign-in received',
          'Return to Clothpicker to finish signing in.',
        );
      } catch (error) {
        final stateMismatch = error is OAuthStateMismatch;
        await _writeCallbackPage(
          request,
          stateMismatch
              ? 'OAuth callback did not match this sign-in attempt'
              : 'Sign-in reached Clothpicker, but token exchange failed',
          stateMismatch
              ? 'Close this browser tab and start sign-in again from Clothpicker.'
              : 'Return to Clothpicker and try signing in again.',
        );
        rethrow;
      }
      final tokens = await exchangeCode(
        code: code,
        codeVerifier: pkce.verifier,
      );
      await _saveTokens(tokens, version);
      return tokens;
    } finally {
      await servers.close();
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
      ..headers.set('Cache-Control', 'no-store')
      ..headers.set('Referrer-Policy', 'no-referrer')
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
    String redirectUri = codexRedirectUri,
    CancelToken? cancelToken,
  }) async {
    final response = await _dio.post<Map<String, Object?>>(
      'https://auth.openai.com/oauth/token',
      cancelToken: cancelToken,
      data: {
        'grant_type': 'authorization_code',
        'client_id': codexOAuthClientId,
        'code': code,
        'redirect_uri': redirectUri,
        'code_verifier': codeVerifier,
      },
      options: Options(contentType: Headers.formUrlEncodedContentType),
    );
    return parseTokenResponse(response.data ?? const {});
  }

  static Duration _deviceAuthInterval(Object? value) {
    final seconds = switch (value) {
      int seconds => seconds,
      String text => int.tryParse(text.trim()),
      _ => null,
    };
    return Duration(seconds: (seconds ?? 5).clamp(1, 30));
  }

  static String _deviceAuthError(
    Map<String, Object?>? data, {
    required String fallback,
  }) {
    if (data == null) {
      return fallback;
    }
    for (final key in const ['error_description', 'message', 'error']) {
      final value = data[key];
      if (value is String && value.trim().isNotEmpty) {
        return value.trim();
      }
    }
    return fallback;
  }

  Future<CodexAuthTokens> refreshTokens() async {
    final active = _activeRefresh;
    if (active != null) return active;
    final refresh = _performRefresh(_sessionVersion);
    _activeRefresh = refresh;
    try {
      return await refresh;
    } finally {
      if (identical(_activeRefresh, refresh)) _activeRefresh = null;
    }
  }

  Future<CodexAuthTokens> _performRefresh(int version) async {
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
      options: Options(contentType: Headers.formUrlEncodedContentType),
    );
    final tokens = parseTokenResponse(
      response.data ?? const {},
      fallbackRefreshToken: current.refreshToken,
      fallbackIdToken: current.idToken,
      fallbackAccountId: current.chatgptAccountId,
    );
    await _saveTokens(tokens, version);
    return tokens;
  }

  static CodexAuthTokens parseTokenResponse(
    Map<String, Object?> data, {
    String? fallbackRefreshToken,
    String? fallbackIdToken,
    String? fallbackAccountId,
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
      chatgptAccountId: accountId ?? fallbackAccountId,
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

class _OAuthCallbackServers {
  _OAuthCallbackServers(this._servers);

  final List<HttpServer> _servers;

  static Future<_OAuthCallbackServers> bind() async {
    final servers = <HttpServer>[];
    Object? lastError;
    for (final address in [
      InternetAddress.loopbackIPv4,
      InternetAddress.loopbackIPv6,
    ]) {
      try {
        servers.add(
          await HttpServer.bind(
            address,
            1455,
            v6Only: address.type == InternetAddressType.IPv6,
          ),
        );
      } on SocketException catch (error) {
        lastError = error;
      }
    }
    if (servers.isEmpty) {
      throw StateError(
        'Could not start the sign-in callback server: $lastError',
      );
    }
    return _OAuthCallbackServers(servers);
  }

  Future<HttpRequest> waitForCallback(Duration timeout) async {
    final callback = Completer<HttpRequest>();
    final subscriptions = <StreamSubscription<HttpRequest>>[];
    for (final server in _servers) {
      subscriptions.add(
        server.listen((request) async {
          if (request.uri.path == codexCallbackPath && !callback.isCompleted) {
            callback.complete(request);
            return;
          }
          request.response.statusCode = HttpStatus.notFound;
          await request.response.close();
        }, onError: callback.completeError),
      );
    }
    try {
      return await callback.future.timeout(timeout);
    } finally {
      await Future.wait([
        for (final subscription in subscriptions) subscription.cancel(),
      ]);
    }
  }

  Future<void> close() async {
    await Future.wait([
      for (final server in _servers) server.close(force: true),
    ]);
  }
}

bool _isTemporaryAuthError(DioException error) =>
    error.type == DioExceptionType.connectionError ||
    error.type == DioExceptionType.connectionTimeout ||
    error.type == DioExceptionType.sendTimeout ||
    error.type == DioExceptionType.receiveTimeout ||
    error.response?.statusCode == 429 ||
    (error.response?.statusCode ?? 0) >= 500;

String authErrorMessage(Object error) {
  if (error is CodexDeviceAuthException) return error.message;
  if (error is DioException) {
    if (error.type == DioExceptionType.connectionError) {
      return 'Cannot reach auth.openai.com. Check your connection and VPN or private DNS settings.';
    }
    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.sendTimeout) {
      return 'The connection to OpenAI timed out.';
    }
    if (error.type == DioExceptionType.badCertificate) {
      return 'The secure connection to OpenAI could not be verified. Check your device date and network.';
    }
    if (error.response?.statusCode == 429 ||
        (error.response?.statusCode ?? 0) >= 500) {
      return 'OpenAI is temporarily unavailable.';
    }
    if (error.response?.statusCode == 400 ||
        error.response?.statusCode == 401) {
      return 'Your sign-in expired or was rejected. Start sign-in again.';
    }
  }
  return 'Could not finish sign-in. Please try again.';
}
