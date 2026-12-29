import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../auth/codex_auth_service.dart';
import '../network/dio_factory.dart';

const codexDefaultModel = String.fromEnvironment(
  'CLOTHPICKER_MODEL',
  defaultValue: 'gpt-6.3-astra',
);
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
    if (message.contains('subscription_sharing_usage_limit_exceeded') ||
        statusCode == 429) {
      return 'ChatGPT usage limit reached. Review usage in Settings or try again later.';
    }
    if (message.contains('subscription_sharing_usage_unavailable')) {
      return 'ChatGPT plan usage is temporarily unavailable.';
    }
    if (statusCode == 401 ||
        message.contains('subscription_sharing_invalid_user')) {
      return 'Sign in again with ChatGPT in Settings.';
    }
    if (statusCode == 403 ||
        message.contains('subscription_sharing_user_not_eligible')) {
      return 'This ChatGPT account or workspace does not allow this request. Check plan access in Settings.';
    }
    final status = statusCode == null ? '' : 'HTTP $statusCode: ';
    return 'OpenAI error: $status$message';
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
              baseUrl: openAiResource,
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
      'User-Agent': 'Clothpicker/1.0 Android',
    };
    return headers;
  }

  (String, DateTime)? _catalogSession;
  List<String>? _models;

  Future<String> _selectModel(CodexAuthTokens tokens, String requested) async {
    final session = (tokens.clientId, tokens.expiresAt);
    if (_catalogSession != session || _models == null) {
      final result = await _dio.get<Map<String, dynamic>>(
        '$openAiResource/models',
        options: Options(
          headers: {'Authorization': 'Bearer ${tokens.accessToken}'},
          followRedirects: false,
        ),
      );
      final models = result.data?['models'];
      final available = <String>[
        if (models is List)
          for (final model in models.whereType<Map>())
            if (model['visibility'] == 'list' &&
                model['slug'] is String &&
                (model['input_modalities'] is! List ||
                    (model['input_modalities'] as List).contains('image')))
              model['slug'] as String,
      ];
      if (available.isEmpty) {
        throw const CodexBackendException(
          statusCode: null,
          message: 'No compatible ChatGPT model is available for this account.',
        );
      }
      _catalogSession = session;
      _models = available;
    }
    return _models!.contains(requested) ? requested : _models!.first;
  }

  Future<Map<String, Object?>> createResponse(Map<String, Object?> body) async {
    final tokens = await _validTokens();
    try {
      final model = await _selectModel(
        tokens,
        body['model'] as String? ?? codexDefaultModel,
      );
      if ((await _authService.readTokens())?.accessToken !=
          tokens.accessToken) {
        throw const ChatGptAuthException(
          'ChatGPT account changed. Please try again.',
        );
      }
      final response = await _dio.post<ResponseBody>(
        '$openAiResource/responses',
        data: {...body, 'model': model, 'store': false, 'stream': true},
        options: Options(
          headers: buildHeaders(tokens),
          followRedirects: false,
          responseType: ResponseType.stream,
        ),
      );
      final stream = response.data?.stream;
      if (stream == null) {
        throw CodexBackendException(
          statusCode: response.statusCode,
          message: 'OpenAI returned an empty response stream.',
        );
      }
      return await parseCodexEventStream(stream);
    } on DioException catch (error) {
      final failure = await CodexBackendException.fromDio(error);
      if (failure.statusCode == 401) {
        await _authService.invalidate(tokens);
      }
      throw failure;
    }
  }

  Future<CodexAuthTokens> _validTokens() async {
    var tokens = await _authService.readTokens();
    if (tokens == null) {
      throw const ChatGptAuthException(
        'Continue with ChatGPT in Settings to use AI.',
      );
    }
    if (tokens.shouldRefresh) {
      tokens = await _authService.refreshTokens();
    }
    if (!tokens.canUsePlan) {
      throw const ChatGptAuthException(
        'Enable ChatGPT plan usage in Settings to use AI.',
      );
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
          message: jsonEncode(
            response is Map
                ? response['error'] ??
                      response['incomplete_details'] ??
                      event['type']
                : event['error'] ??
                      {'code': event['code'], 'message': event['message']},
          ),
        );
    }
  }
}
