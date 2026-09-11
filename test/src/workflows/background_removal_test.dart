import 'dart:io';

import 'package:clothpicker/src/workflows/background_removal.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as image;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('crops empty margins without changing white fabric or edge alpha', () {
    final source = image.Image(width: 100, height: 100, numChannels: 4);
    for (var y = 35; y < 65; y++) {
      for (var x = 30; x < 70; x++) {
        source.setPixelRgba(x, y, 250, 248, 245, 255);
      }
    }
    source.setPixelRgba(30, 35, 200, 190, 180, 120);
    final result = image.decodePng(
      trimTransparentMargins(image.encodePng(source)),
    )!;
    expect(result.width, 42);
    expect(result.height, 32);
    expect(result.getPixel(0, 0).a, 0);
    expect(result.getPixel(1, 1).a, 120);
    expect(result.getPixel(2, 2).a, 255);
    expect(result.getPixel(2, 2).r, 250);
    expect(result.getPixel(2, 2).g, 248);
    expect(result.getPixel(2, 2).b, 245);
  });

  test('rejects empty and corrupt cutouts', () {
    expect(
      () => trimTransparentMargins(
        image.encodePng(image.Image(width: 10, height: 10, numChannels: 4)),
      ),
      throwsFormatException,
    );
    expect(
      () => trimTransparentMargins(Uint8List.fromList([1, 2, 3])),
      throwsFormatException,
    );
  });

  test('preserves opaque source bounds and pale edge pixels', () {
    final source = image.Image(width: 10, height: 20);
    image.fill(source, color: image.ColorRgb8(255, 255, 255));
    final result = image.decodePng(
      trimTransparentMargins(image.encodePng(source)),
    )!;
    expect(result.width, 10);
    expect(result.height, 20);
    expect(result.getPixel(0, 0).a, 255);
  });

  test('bakes camera orientation before segmentation', () {
    final source = image.Image(width: 20, height: 10);
    source.exif.imageIfd.orientation = 6;
    final result = image.decodePng(
      prepareSegmentationImage(image.encodeJpg(source)),
    )!;
    expect(result.width, 10);
    expect(result.height, 20);
  });

  test('bounds input size before sending to native segmentation', () {
    final source = image.Image(width: 2400, height: 1200);
    final result = image.decodePng(
      prepareSegmentationImage(image.encodePng(source)),
    )!;
    expect(result.width, 2048);
    expect(result.height, 1024);
  });

  test(
    'removal uses the device channel and reports model download failures',
    () async {
      const channel = MethodChannel('clothpicker/subject_segmentation');
      final directory = await Directory.systemTemp.createTemp(
        'segmentation-test',
      );
      final photo = File('${directory.path}/original.png');
      final source = image.Image(width: 20, height: 20, numChannels: 4);
      source.setPixelRgba(10, 10, 255, 255, 255, 255);
      await photo.writeAsBytes(image.encodePng(source));
      addTearDown(() async {
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, null);
        await directory.delete(recursive: true);
      });
      var calls = 0;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            calls++;
            expect(call.method, 'removeBackground');
            expect(call.arguments, isA<Uint8List>());
            if (calls == 1) {
              throw PlatformException(
                code: 'SEGMENTATION_FAILED',
                message: 'The model is still downloading. Retry shortly.',
              );
            }
            return image.encodePng(source);
          });
      const workflow = BackgroundRemovalWorkflow();
      await expectLater(
        workflow.removeBackground(photo),
        throwsA(
          isA<BackgroundRemovalException>().having(
            (error) => error.message,
            'message',
            contains('downloading'),
          ),
        ),
      );
      final result = image.decodePng(
        Uint8List.fromList(await workflow.removeBackground(photo)),
      )!;
      expect(result.width, 3);
      expect(result.getPixel(1, 1).a, 255);
      expect(result.getPixel(1, 1).r, 255);
    },
  );
}
