import 'dart:io';

import 'package:clothpicker/src/data/app_database.dart';
import 'package:clothpicker/src/data/wardrobe_image_store.dart';
import 'package:clothpicker/src/data/wardrobe_repository.dart';
import 'package:clothpicker/src/workflows/background_removal_queue.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as image;

import '../../test_sqlite.dart';

void main() {
  late AppDatabase database;
  late WardrobeRepository repository;
  late Directory temporaryDirectory;
  late WardrobeImageStore imageStore;

  setUp(() async {
    configureSqliteForTests();
    database = AppDatabase.forTesting(NativeDatabase.memory());
    repository = WardrobeRepository(database);
    temporaryDirectory = await Directory.systemTemp.createTemp(
      'clothpicker-background-queue-',
    );
    imageStore = WardrobeImageStore(
      documentsDirectory: () async => temporaryDirectory,
    );
  });

  tearDown(() async {
    await database.close();
    await temporaryDirectory.delete(recursive: true);
  });

  test('queued item is processed and receives a persisted cutout', () async {
    final original = await _writeOriginal(temporaryDirectory);
    await repository.upsertClothing(
      ClothingDraft(
        id: 'item-1',
        name: 'Shirt',
        category: 'top',
        imagePathOriginal: original.path,
        backgroundRemovalStatus: 'queued',
      ),
    );
    final queue = BackgroundRemovalQueue(
      repository: repository,
      imageStore: imageStore,
      removeBackground: (_) async => _transparentPng(),
    );
    addTearDown(queue.dispose);

    await queue.drain();

    final item = await repository.getClothing('item-1');
    expect(item?.backgroundRemovalStatus, 'complete');
    expect(item?.backgroundRemovalAttempts, 1);
    expect(item?.imagePathCutout, isNotNull);
    expect(await File(item!.imagePathCutout!).exists(), isTrue);
  });

  test('failed work is only retried when requested', () async {
    final original = await _writeOriginal(temporaryDirectory);
    await repository.upsertClothing(
      ClothingDraft(
        id: 'item-2',
        name: 'Coat',
        category: 'outerwear',
        imagePathOriginal: original.path,
        backgroundRemovalStatus: 'queued',
      ),
    );
    var attempts = 0;
    final queue = BackgroundRemovalQueue(
      repository: repository,
      imageStore: imageStore,
      removeBackground: (_) async {
        attempts++;
        if (attempts == 1) throw StateError('offline');
        return _transparentPng();
      },
    );
    addTearDown(queue.dispose);

    await queue.drain();
    expect(
      (await repository.getClothing('item-2'))?.backgroundRemovalStatus,
      'failed',
    );
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(attempts, 1);

    await queue.retryNow('item-2');
    final item = await repository.getClothing('item-2');
    expect(item?.backgroundRemovalStatus, 'complete');
    expect(item?.backgroundRemovalAttempts, 2);
  });

  test(
    'redo replaces the file path so cached damaged cutouts are not reused',
    () async {
      final original = await _writeOriginal(temporaryDirectory);
      await repository.upsertClothing(
        ClothingDraft(
          id: 'redo',
          name: 'White shirt',
          category: 'top',
          imagePathOriginal: original.path,
          backgroundRemovalStatus: 'queued',
        ),
      );
      var fail = false;
      final queue = BackgroundRemovalQueue(
        repository: repository,
        imageStore: imageStore,
        removeBackground: (_) async {
          if (fail) throw StateError('Model unavailable');
          return _transparentPng();
        },
      );
      addTearDown(queue.dispose);
      await queue.drain();
      final first = (await repository.getClothing('redo'))!.imagePathCutout!;
      fail = true;
      await queue.retryNow('redo');
      expect((await repository.getClothing('redo'))!.imagePathCutout, first);
      expect(await File(first).exists(), isTrue);
      fail = false;
      await queue.retryNow('redo');
      final replacement = (await repository.getClothing(
        'redo',
      ))!.imagePathCutout!;
      expect(replacement, isNot(first));
      expect(await File(replacement).exists(), isTrue);
      expect(await File(first).exists(), isFalse);
      expect(await original.exists(), isTrue);
    },
  );

  test('startup leaves failed work stopped', () async {
    final original = await _writeOriginal(temporaryDirectory);
    await repository.upsertClothing(
      ClothingDraft(
        id: 'item-3',
        name: 'Jacket',
        category: 'outerwear',
        imagePathOriginal: original.path,
        backgroundRemovalStatus: 'failed',
      ),
    );
    var attempts = 0;
    final queue = BackgroundRemovalQueue(
      repository: repository,
      imageStore: imageStore,
      removeBackground: (_) async {
        attempts++;
        return _transparentPng();
      },
    );
    addTearDown(queue.dispose);

    await queue.start();
    await Future<void>.delayed(const Duration(milliseconds: 20));

    expect(attempts, 0);
    expect(
      (await repository.getClothing('item-3'))?.backgroundRemovalStatus,
      'failed',
    );
  });
}

Future<File> _writeOriginal(Directory directory) async {
  final file = File('${directory.path}/original.png');
  await file.writeAsBytes(_transparentPng());
  return file;
}

List<int> _transparentPng() {
  final source = image.Image(width: 2, height: 2, numChannels: 4);
  image.fill(source, color: image.ColorRgba8(30, 80, 120, 100));
  return image.encodePng(source);
}
