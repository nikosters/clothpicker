import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:uuid/uuid.dart';

class CodexAuthTokens {
  const CodexAuthTokens({
    required this.clientId,
    required this.subject,
    required this.email,
    required this.accessToken,
    required this.refreshToken,
    required this.idToken,
    required this.expiresAt,
    required this.scopes,
  });

  final String clientId;
  final String subject;
  final String? email;
  final String accessToken;
  final String? refreshToken;
  final String idToken;
  final DateTime expiresAt;
  final Set<String> scopes;

  bool get canUsePlan => scopes.containsAll(const {
    'resource.invoke',
    'chatgpt.tokens.use.direct',
  });
  bool get shouldRefresh =>
      DateTime.now().isAfter(expiresAt.subtract(const Duration(minutes: 2)));

  factory CodexAuthTokens.fromJson(Map<String, dynamic> data) =>
      CodexAuthTokens(
        clientId: data['clientId'],
        subject: data['subject'],
        email: data['email'],
        accessToken: data['accessToken'],
        refreshToken: data['refreshToken'],
        idToken: data['idToken'],
        expiresAt: DateTime.parse(data['expiresAt']),
        scopes: Set<String>.from(data['scopes']),
      );

  Map<String, dynamic> toJson() => {
    'clientId': clientId,
    'subject': subject,
    'email': email,
    'accessToken': accessToken,
    'refreshToken': refreshToken,
    'idToken': idToken,
    'expiresAt': expiresAt.toUtc().toIso8601String(),
    'scopes': scopes.toList(),
  };
}

class ChatGptAccount {
  const ChatGptAccount(this.clientId, this.subject, this.email);
  final String clientId;
  final String subject;
  final String? email;

  String get label =>
      '${email ?? "ChatGPT"} · ${clientId.substring(clientId.length > 6 ? clientId.length - 6 : 0)}';
}

class ChatGptSessions {
  ChatGptSessions(this._storage);
  final FlutterSecureStorage _storage;
  static const _host = 'siwc.host';
  static const _active = 'siwc.active';
  static const _accounts = 'siwc.accounts';
  static const _welcome = 'siwc.welcome';

  Future<String> hostId() async {
    final saved = await _storage.read(key: _host);
    if (saved != null) return saved;
    // Old CLI credentials never authorize the public Responses API.
    for (final key in [
      'access_token',
      'refresh_token',
      'id_token',
      'expires_at',
      'chatgpt_account_id',
    ]) {
      await _storage.delete(key: 'codex.$key');
    }
    final id = 'urn:uuid:${const Uuid().v4()}';
    await _storage.write(key: _host, value: id);
    return id;
  }

  Future<bool> showWelcomeOnce() async {
    if (await _storage.containsKey(key: _welcome)) return false;
    await _storage.write(key: _welcome, value: '1');
    return true;
  }

  Future<List<ChatGptAccount>> accounts() async {
    final entries =
        jsonDecode(await _storage.read(key: _accounts) ?? '[]') as List;
    return [
      for (final entry in entries)
        ChatGptAccount(entry['clientId'], entry['subject'], entry['email']),
    ];
  }

  Future<CodexAuthTokens?> read([String? clientId]) async {
    final id = clientId ?? await _storage.read(key: _active);
    if (id == null) return null;
    final data = await _storage.read(key: 'siwc.tokens.$id');
    if (data == null) return null;
    final tokens = CodexAuthTokens.fromJson(jsonDecode(data));
    if (tokens.clientId != id) {
      throw const FormatException('Invalid registration');
    }
    return tokens;
  }

  // Replace rotating credentials in one secure-storage write.
  Future<void> save(CodexAuthTokens tokens, {required bool activate}) async {
    final id = tokens.clientId;
    if (activate) {
      final entries = await accounts();
      if (entries.any((e) => e.clientId == id && e.subject != tokens.subject)) {
        throw const FormatException('Different ChatGPT account');
      }
      await _storage.write(
        key: _accounts,
        value: jsonEncode([
          for (final entry in entries)
            if (entry.clientId != id)
              {
                'clientId': entry.clientId,
                'subject': entry.subject,
                'email': entry.email,
              },
          {'clientId': id, 'subject': tokens.subject, 'email': tokens.email},
        ]),
      );
    }
    await _storage.write(key: 'siwc.tokens.$id', value: jsonEncode(tokens));
    if (activate) await _storage.write(key: _active, value: id);
  }

  Future<void> clear(String clientId) async {
    await _storage.delete(key: 'siwc.tokens.$clientId');
    if (await _storage.read(key: _active) == clientId) {
      await _storage.delete(key: _active);
    }
  }
}
