import 'dart:io';

import 'package:clothpicker/src/data/wardrobe_image_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as image;

void main() {
  late Directory temporaryDirectory;
  late WardrobeImageStore store;

  setUp(() async {
    temporaryDirectory = await Directory.systemTemp.createTemp(
      'clothpicker-image-store-',
    );
    store = WardrobeImageStore(
      documentsDirectory: () async => temporaryDirectory,
    );
  });

  tearDown(() async {
    if (await temporaryDirectory.exists()) {
      await temporaryDirectory.delete(recursive: true);
    }
  });

  test('imports selected images into app-owned storage', () async {
    final source = File('${temporaryDirectory.path}/selected.png');
    await source.writeAsBytes(const [1, 2, 3]);

    final storedPath = await store.importImage(source, 'item-1');

    expect(storedPath, endsWith('wardrobe_images/item-1.png'));
    expect(await File(storedPath).readAsBytes(), [1, 2, 3]);
  });

  test('deletes owned images but leaves external files alone', () async {
    final source = File('${temporaryDirectory.path}/selected.jpg');
    await source.writeAsBytes(const [1]);
    final storedPath = await store.importImage(source, 'item-1');

    await store.deleteImage(source.path);
    await store.deleteImage(storedPath);

    expect(await source.exists(), isTrue);
    expect(await File(storedPath).exists(), isFalse);
  });

  test('creates a bounded thumbnail outside the caller isolate', () async {
    final source = File('${temporaryDirectory.path}/large.jpg');
    await source.writeAsBytes(
      image.encodeJpg(image.Image(width: 1000, height: 500)),
    );

    final thumbnailPath = await store.createThumbnail(source.path, 'item-1');
    final thumbnail = image.decodeImage(
      await File(thumbnailPath!).readAsBytes(),
    );

    expect(thumbnail?.width, 480);
    expect(thumbnail?.height, 240);
  });
}
