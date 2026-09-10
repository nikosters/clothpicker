import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../auth/codex_auth_service.dart';
import '../network/dio_factory.dart';

const codexBackendBaseUrl = 'https://chatgpt.com/backend-api/codex';
const codexDefaultModel = 'gpt-5.6-luna';
const codexDefaultReasoningEffort = 'low';

class CodexBackendException implements Exception {
  const CodexBackendException({
    required this.statusCode,
    required this.message,
  });

  final int? statusCode;
  final String message;

  static Future<CodexBackendException> fromDio(DioException error) async {
    final response = error.response;
    final body = response?.data;
    final bodyText = await _responseBodyText(body);
    return CodexBackendException(
      statusCode: response?.statusCode,
      message: bodyText.isEmpty ? error.message ?? error.toString() : bodyText,
    );
  }

  @override
  String toString() {
    final status = statusCode == null ? '' : 'HTTP $statusCode: ';
    return 'Codex backend error: $status$message';
  }

  static Future<String> _responseBodyText(Object? body) async {
    if (body == null) {
      return '';
    }
    String text;
    if (body is String) {
      text = body;
    } else if (body is ResponseBody) {
      text = await body.stream.cast<List<int>>().transform(utf8.decoder).join();
    } else {
      try {
        text = jsonEncode(body);
      } on Object {
        text = body.toString();
      }
    }
    return text.length > 700 ? '${text.substring(0, 700)}...' : text;
  }
}

class CodexInferenceClient {
  CodexInferenceClient({required CodexAuthService authService, Dio? dio})
    : _authService = authService,
      _dio =
          dio ??
          createAppDio(
            BaseOptions(
              baseUrl: codexBackendBaseUrl,
              connectTimeout: const Duration(seconds: 30),
              receiveTimeout: const Duration(seconds: 60),
              responseType: ResponseType.json,
            ),
          );

  final CodexAuthService _authService;
  final Dio _dio;

  static Map<String, String> buildHeaders(CodexAuthTokens tokens) {
    final headers = {
      'Authorization': 'Bearer ${tokens.accessToken}',
      'Content-Type': 'application/json',
      'Accept': 'text/event-stream',
      'originator': 'codex_cli_rs',
      'User-Agent': 'clothpicker/0.1.0 Android',
    };
    final accountId = tokens.chatgptAccountId;
    if (accountId != null && accountId.isNotEmpty) {
      headers['ChatGPT-Account-ID'] = accountId;
    }
    return headers;
  }

  Future<Map<String, Object?>> createResponse(Map<String, Object?> body) async {
    final tokens = await _validTokens();
    try {
      final response = await _dio.post<ResponseBody>(
        '/responses',
        data: {...body, 'stream': true},
        options: Options(
          headers: buildHeaders(tokens),
          responseType: ResponseType.stream,
        ),
      );
      final stream = response.data?.stream;
      if (stream == null) {
        throw CodexBackendException(
          statusCode: response.statusCode,
          message: 'The Codex backend returned an empty response stream.',
        );
      }
      return await parseCodexEventStream(stream);
    } on DioException catch (error) {
      throw await CodexBackendException.fromDio(error);
    }
  }

  Future<CodexAuthTokens> _validTokens() async {
    final tokens = await _authService.readTokens();
    if (tokens == null) {
      throw StateError('Sign in before using Codex inference.');
    }
    if (tokens.shouldRefresh) {
      return _authService.refreshTokens();
    }
    return tokens;
  }
}

Future<Map<String, Object?>> parseCodexEventStream(
  Stream<Uint8List> stream,
) async {
  final parser = _CodexSseParser();
  var receivedBytes = 0;
  final limitedStream = stream.timeout(const Duration(seconds: 60)).map((
    chunk,
  ) {
    receivedBytes += chunk.length;
    if (receivedBytes > 64 * 1024 * 1024) {
      throw const CodexBackendException(
        statusCode: null,
        message: 'Response exceeded 64 MiB.',
      );
    }
    return chunk;
  });
  await for (final chunk in limitedStream.cast<List<int>>().transform(
    utf8.decoder,
  )) {
    parser.add(chunk);
  }
  parser.close();
  return parser.result();
}

class _CodexSseParser {
  final _outputText = StringBuffer();
  final _output = <Map<String, Object?>>[];
  final _pendingData = <String>[];
  String _buffer = '';
  bool _pendingCarriageReturn = false;
  Map<String, Object?>? _completedResponse;

  void add(String chunk) {
    var normalized = chunk;
    if (_pendingCarriageReturn) {
      normalized = '\r$normalized';
      _pendingCarriageReturn = false;
    }
    if (normalized.endsWith('\r')) {
      normalized = normalized.substring(0, normalized.length - 1);
      _pendingCarriageReturn = true;
    }
    _buffer += normalized.replaceAll('\r\n', '\n').replaceAll('\r', '\n');
    while (true) {
      final index = _buffer.indexOf('\n');
      if (index < 0) {
        return;
      }
      final line = _buffer.substring(0, index);
      _buffer = _buffer.substring(index + 1);
      _processLine(line);
    }
  }

  void close() {
    if (_pendingCarriageReturn) {
      _buffer += '\n';
      _pendingCarriageReturn = false;
    }
    if (_buffer.isNotEmpty) {
      _processLine(_buffer);
      _buffer = '';
    }
    _flushEvent();
  }

  Map<String, Object?> result() {
    final completed = _completedResponse;
    if (completed == null) {
      throw const CodexBackendException(
        statusCode: null,
        message: 'Response stream ended before completion.',
      );
    }
    return {
      ...completed,
      if (_outputText.isNotEmpty) 'output_text': _outputText.toString(),
      if (completed['output'] is! List && _output.isNotEmpty) 'output': _output,
    };
  }

  void _processLine(String line) {
    if (line.isEmpty) {
      _flushEvent();
      return;
    }
    if (line.startsWith(':')) {
      return;
    }
    if (line.startsWith('data:')) {
      _pendingData.add(line.substring(5).trimLeft());
    }
  }

  void _flushEvent() {
    if (_pendingData.isEmpty) {
      return;
    }
    final dataText = _pendingData.join('\n').trim();
    _pendingData.clear();
    if (dataText.isEmpty || dataText == '[DONE]') {
      return;
    }
    final decoded = jsonDecode(dataText);
    if (decoded is! Map) {
      return;
    }
    final event = decoded.cast<String, Object?>();
    switch (event['type']) {
      case 'response.output_text.delta':
        final delta = event['delta'];
        if (delta is String) {
          _outputText.write(delta);
        }
      case 'response.output_text.done':
        final text = event['text'];
        if (_outputText.isEmpty && text is String) {
          _outputText.write(text);
        }
      case 'response.output_item.done':
        final item = event['item'];
        if (item is Map) {
          _output.add(item.cast<String, Object?>());
        }
      case 'response.completed':
        final response = event['response'];
        if (response is Map) {
          _completedResponse = response.cast<String, Object?>();
        }
      case 'error':
      case 'response.incomplete':
      case 'response.failed':
        final response = event['response'];
        throw CodexBackendException(
          statusCode: null,
          message: response == null ? dataText : jsonEncode(response),
        );
    }
  }
}
