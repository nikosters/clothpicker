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

    expect(request['model'], 'gpt-5.6-luna');
    expect(request['store'], isFalse);
    expect(request['tool_choice'], 'none');
    expect(request['reasoning'], {'effort': 'low'});

    final input = request['input']! as List;
    final content = (input.single as Map)['content']! as List;
    final image = content.last as Map;

    expect(image['type'], 'input_image');
    expect(image['image_url'], 'data:image/png;base64,abc');
    expect(image['detail'], 'low');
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
}
