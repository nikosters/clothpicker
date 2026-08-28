import 'dart:convert';
import 'dart:typed_data';

import 'package:clothpicker/src/workflows/background_removal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as image;

void main() {
  test('request avoids unsupported transparent background option', () {
    final request = buildBackgroundRemovalRequest('data:image/jpeg;base64,abc');

    expect(request['model'], 'gpt-5.6-luna');
    final tools = request['tools']! as List;
    final imageTool = tools.single as Map;
    expect(imageTool['type'], 'image_generation');
    expect(imageTool['output_format'], 'png');
    expect(imageTool.containsKey('background'), isFalse);

    final input = request['input']! as List;
    final content = (input.single as Map)['content']! as List;
    expect((content.first as Map)['text'], contains('#FFFFFF'));
  });

  test(
    'edge background becomes transparent without erasing white interior',
    () {
      final source = image.Image(width: 7, height: 7);
      image.fill(source, color: image.ColorRgb8(255, 255, 255));
      for (var y = 2; y <= 4; y++) {
        for (var x = 2; x <= 4; x++) {
          source.setPixelRgb(x, y, 20, 40, 180);
        }
      }
      source.setPixelRgb(3, 3, 255, 255, 255);

      final result = image.decodePng(
        makeEdgeBackgroundTransparent(image.encodePng(source)),
      )!;

      expect(result.getPixel(0, 0).a, 0);
      expect(result.getPixel(3, 2).a, 255);
      expect(result.getPixel(3, 3).a, 255);
    },
  );

  test('existing transparency is preserved', () {
    final source = image.Image(width: 2, height: 2, numChannels: 4);
    image.fill(source, color: image.ColorRgba8(20, 40, 60, 255));
    source.setPixelRgba(0, 0, 20, 40, 60, 80);

    final result = image.decodePng(
      makeEdgeBackgroundTransparent(image.encodePng(source)),
    )!;

    expect(result.getPixel(0, 0).a, 80);
    expect(result.getPixel(1, 1).a, 255);
  });

  test('extracts image bytes from generation output', () {
    final encoded = base64Encode(const [1, 2, 3]);

    expect(
      extractBackgroundRemovalImage({
        'output': [
          {'type': 'image_generation_call', 'result': encoded},
        ],
      }),
      encoded,
    );
  });

  test('invalid generated image fails clearly', () {
    expect(
      () => makeEdgeBackgroundTransparent(Uint8List.fromList([1, 2, 3])),
      throwsFormatException,
    );
  });
}
