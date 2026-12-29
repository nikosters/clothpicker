import 'dart:io';

import 'package:clothpicker/src/codex/codex_inference_client.dart';
import 'package:clothpicker/src/workflows/clothing_classification.dart';
import 'package:clothpicker/src/workflows/image_data_url.dart';
import 'package:clothpicker/src/workflows/response_parsing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('clothing classification JSON parsing maps model fields', () {
    final json = parseJsonObjectFromResponse({
      'output_text':
          '{"name":"White Oxford shirt","category":"top","colors":["white"],"tags":["formal"],"material":"cotton","formality":4,"season":["spring"],"description":"Crisp button-down.","confidence":0.91,"warnings":[]}',
    });

    final classification = ClothingClassification.fromJson(json);

    expect(classification.name, 'White Oxford shirt');
    expect(classification.category, 'top');
    expect(classification.colors, ['white']);
    expect(classification.formality, 4);
    expect(classification.confidence, 0.91);
  });

  test('clothing classification request uses vision-safe image input', () {
    final request = buildClothingClassificationRequest(
      imageUrl: 'data:image/png;base64,abc',
    );

    expect(request['model'], 'gpt-6.3-astra');
    expect(request['store'], isFalse);
    expect(request['tool_choice'], 'none');
    expect(request['reasoning'], {'effort': 'low'});

    final input = request['input']! as List;
    final content = (input.single as Map)['content']! as List;
    final image = content.last as Map;

    expect(image['type'], 'input_image');
    expect(image['image_url'], 'data:image/png;base64,abc');
    expect(image['detail'], 'high');
    expect(request.containsKey('text'), isTrue);
  });

  test('fallback classification request omits structured output schema', () {
    final request = buildClothingClassificationRequest(
      imageUrl: 'data:image/jpeg;base64,abc',
      structured: false,
    );

    expect(request.containsKey('text'), isFalse);
    final input = request['input']! as List;
    final content = (input.single as Map)['content']! as List;
    expect(
      (content.first as Map)['text'],
      contains('Return only one valid JSON object'),
    );
  });

  test('classification request includes user notes when present', () {
    final request = buildClothingClassificationRequest(
      imageUrl: 'data:image/png;base64,abc',
      note: 'This is linen, not denim.',
    );

    final input = request['input']! as List;
    final content = (input.single as Map)['content']! as List;
    expect(
      (content.first as Map)['text'],
      contains('This is linen, not denim.'),
    );
  });

  test('image data URLs use the file MIME type', () {
    expect(imageMimeTypeForPath('/tmp/item.png'), 'image/png');
    expect(imageMimeTypeForPath('/tmp/item.webp'), 'image/webp');
    expect(
      imageDataUrl(path: '/tmp/item.png', bytes: const [1, 2, 3]),
      'data:image/png;base64,AQID',
    );
  });

  test('classification JSON parser accepts fenced JSON', () {
    final json = parseJsonObjectFromResponse({
      'output_text': '```json\n{"name":"Black tee","category":"top"}\n```',
    });

    expect(json['name'], 'Black tee');
  });
  test(
    'fit request and fallback preserve image order, notes and nullable result',
    () async {
      final directory = await Directory.systemTemp.createTemp(
        'clothpicker-test',
      );
      addTearDown(() => directory.delete(recursive: true));
      final original = await File(
        '${directory.path}/shirt.jpg',
      ).writeAsBytes([1]);
      final fit = await File('${directory.path}/fit.png').writeAsBytes([2]);
      final client = _FakeClient();
      final workflow = ClothingClassificationWorkflow(client);
      final result = await workflow.classifyImage(
        original,
        fitPhoto: fit,
        note: 'shirt',
      );
      expect(result.fitObservation, 'Relaxed shoulders');
      expect(client.requests, hasLength(2));
      for (final request in client.requests) {
        final content = (request['input'] as List).single['content'] as List;
        expect(content.first['text'], contains('shirt'));
        expect(content.first['text'], contains('shoulder seam position'));
        expect(content.first['text'], contains('hem break'));
        expect(content.first['text'], contains('raised arms'));
        expect(content.first['text'], contains('60 to 100 words'));
        expect(request['reasoning'], {'effort': 'medium'});
        expect(content[1]['image_url'], 'data:image/jpeg;base64,AQ==');
        expect(content[2]['image_url'], 'data:image/png;base64,Ag==');
        expect(content[2]['detail'], 'high');
      }
      final schema = (client.requests.first['text'] as Map)['format']['schema'];
      expect(schema['required'], contains('fitObservation'));
      expect(schema['properties']['fitObservation']['type'], [
        'string',
        'null',
      ]);
      expect(client.requests.last.containsKey('text'), isFalse);
      final noFit = await workflow.classifyImage(original);
      expect(noFit.fitObservation, isNull);
      expect(
        (client.requests.last['input'] as List).single['content'],
        hasLength(2),
      );
    },
  );
}

class _FakeClient implements CodexInferenceClient {
  final requests = <Map<String, Object?>>[];
  @override
  Future<Map<String, Object?>> createResponse(Map<String, Object?> body) async {
    requests.add(body);
    if (requests.length == 1) {
      throw const CodexBackendException(
        statusCode: 400,
        message: 'json_schema unsupported',
      );
    }
    return {
      'output_text': '{"name":"shirt","fitObservation":" Relaxed shoulders "}',
    };
  }
}
