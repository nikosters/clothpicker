import 'dart:convert';
import 'dart:typed_data';

import 'package:clothpicker/src/codex/codex_inference_client.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('handles CRLF split between chunks inside a multiline event', () async {
    final response = await parseCodexEventStream(
      Stream.fromIterable([
        _bytes('data: {"type":"response.completed",\r'),
        _bytes('\ndata: "response":{"id":"complete"}}\r'),
        _bytes('\n\r\n'),
      ]),
    );
    expect(response['id'], 'complete');
  });

  for (final type in ['error', 'response.incomplete', 'response.failed']) {
    test('rejects $type stream events', () async {
      await expectLater(
        parseCodexEventStream(
          Stream.value(_bytes('data: {"type":"$type","message":"failed"}\n\n')),
        ),
        throwsA(isA<CodexBackendException>()),
      );
    });
  }

  test('usage limits in a stream stop inference and explain recovery', () async {
    await expectLater(
      parseCodexEventStream(
        Stream.value(
          _bytes(
            'data: {"type":"response.failed","response":{"error":{"code":"subscription_sharing_usage_limit_exceeded"}}}\n\n',
          ),
        ),
      ),
      throwsA(
        isA<CodexBackendException>().having(
          (e) => e.toString(),
          'message',
          contains('usage limit'),
        ),
      ),
    );
  });

  test('completed output takes precedence over partial output items', () async {
    final response = await parseCodexEventStream(
      Stream.value(
        _bytes(
          'data: {"type":"response.output_item.done","item":{"id":"partial"}}\n\n'
          'data: {"type":"response.completed","response":{"output":[{"id":"final"}]}}\n\n',
        ),
      ),
    );
    expect((response['output'] as List).single['id'], 'final');
  });

  test('rejects a truncated stream instead of returning partial text', () async {
    await expectLater(
      parseCodexEventStream(
        Stream.value(
          _bytes(
            'data: {"type":"response.output_text.delta","delta":"partial"}\n\n',
          ),
        ),
      ),
      throwsA(isA<CodexBackendException>()),
    );
  });

  test('OpenAI API exception includes response body', () async {
    final exception = await CodexBackendException.fromDio(
      DioException.badResponse(
        statusCode: 400,
        requestOptions: RequestOptions(path: '/responses'),
        response: Response(
          requestOptions: RequestOptions(path: '/responses'),
          statusCode: 400,
          data: {
            'error': {'message': 'Bad image payload'},
          },
        ),
      ),
    );

    expect(exception.toString(), contains('HTTP 400'));
    expect(exception.toString(), contains('Bad image payload'));
  });

  test('OpenAI API exception reads streamed response body', () async {
    final exception = await CodexBackendException.fromDio(
      DioException.badResponse(
        statusCode: 400,
        requestOptions: RequestOptions(path: '/responses'),
        response: Response(
          requestOptions: RequestOptions(path: '/responses'),
          statusCode: 400,
          data: ResponseBody(
            Stream.value(_bytes('{"detail":"Bad streamed body"}')),
            400,
          ),
        ),
      ),
    );

    expect(exception.toString(), contains('HTTP 400'));
    expect(exception.toString(), contains('Bad streamed body'));
  });

  test('parses Codex text event stream', () async {
    final response = await parseCodexEventStream(
      Stream.fromIterable([
        _bytes(
          'event: response.output_text.delta\n'
          'data: {"type":"response.output_text.delta","delta":"{\\"name\\":"}\n\n',
        ),
        _bytes(
          'event: response.output_text.delta\n'
          'data: {"type":"response.output_text.delta","delta":"\\"Black tee\\"}"}\n\n',
        ),
        _bytes(
          'event: response.completed\n'
          'data: {"type":"response.completed","response":{"id":"resp_1"}}\n\n',
        ),
      ]),
    );

    expect(response['id'], 'resp_1');
    expect(response['output_text'], '{"name":"Black tee"}');
  });

  test('parses Codex function call event stream output items', () async {
    final response = await parseCodexEventStream(
      Stream.value(
        _bytes(
          'event: response.output_item.done\n'
          'data: {"type":"response.output_item.done","item":{"type":"function_call","name":"get_clothing_details","arguments":"{}"}}\n\n'
          'data: {"type":"response.completed","response":{}}\n\n',
        ),
      ),
    );

    final output = response['output']! as List;
    expect((output.single as Map)['type'], 'function_call');
  });

  test('parses CRLF delimiters split across stream chunks', () async {
    final response = await parseCodexEventStream(
      Stream.fromIterable([
        _bytes(
          'event: response.output_text.delta\r\n'
          'data: {"type":"response.output_text.delta","delta":"ok"}\r',
        ),
        _bytes('\n\r\n'),
        _bytes('data: {"type":"response.completed","response":{}}\r\n\r\n'),
      ]),
    );

    expect(response['output_text'], 'ok');
  });
}

Uint8List _bytes(String value) => Uint8List.fromList(utf8.encode(value));
