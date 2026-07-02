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

  test('active sign-in reuses the same in-flight attempt', () async {
    var opened = 0;
    final service = CodexAuthService(
      dio: Dio(),
      tokenStore: _MemoryTokenStore(),
      browserOpener: (uri) async {
        opened++;
        final callback = Uri.parse(codexRedirectUri).replace(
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
