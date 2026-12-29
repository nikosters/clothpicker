import 'dart:convert';

import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:dio/dio.dart';

const openAiIssuer = 'https://auth.openai.com';

/// Only accept keys published by the configured issuer, never URLs in the JWT.
Future<({String subject, String? email})> verifyOpenAiIdentity(
  Dio dio,
  String token, {
  required String clientId,
  String? nonce,
  String? subject,
}) async {
  final header = jsonDecode(
    utf8.decode(base64Url.decode(base64Url.normalize(token.split('.').first))),
  );
  if (header is! Map || header['alg'] != 'RS256' || header['kid'] is! String) {
    throw const FormatException('Invalid ID token header');
  }
  final response = await dio.get<Map<String, dynamic>>(
    '$openAiIssuer/.well-known/jwks.json',
    options: Options(followRedirects: false),
  );
  final key = (response.data!['keys'] as List)
      .whereType<Map<String, dynamic>>()
      .singleWhere(
        (key) =>
            key['kid'] == header['kid'] &&
            key['kty'] == 'RSA' &&
            (key['use'] ?? 'sig') == 'sig' &&
            (key['alg'] ?? 'RS256') == 'RS256',
      );
  final verified = JWT.verify(
    token,
    JWTKey.fromJWK(key),
    issuer: openAiIssuer,
    checkHeaderType: false,
    subject: subject,
  );
  final claims = verified.payload as Map;
  final aud = claims['aud'];
  if (!(aud == clientId ||
          (aud is List &&
              aud.contains(clientId) &&
              (aud.length == 1 || claims['azp'] == clientId))) ||
      (claims['azp'] != null && claims['azp'] != clientId) ||
      claims['exp'] is! num ||
      claims['sub'] is! String ||
      (claims['sub'] as String).isEmpty ||
      (nonce != null && claims['nonce'] != nonce)) {
    throw const FormatException('Invalid ID token claims');
  }
  return (subject: claims['sub'] as String, email: claims['email'] as String?);
}
