import 'dart:io';
import 'dart:typed_data';

import 'package:clothpicker/src/data/app_database.dart';
import 'package:clothpicker/src/data/wardrobe_backup_service.dart';
import 'package:clothpicker/src/data/wardrobe_image_store.dart';
import 'package:clothpicker/src/data/wardrobe_repository.dart';
import 'package:cryptography/cryptography.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../test_sqlite.dart';

void main() {
  test(
    'clothing import adds photos once, keeps edits and preserves outfits',
    () async {
      configureSqliteForTests();
      final directory = await Directory.systemTemp.createTemp(
        'clothing-import-',
      );
      addTearDown(() => directory.delete(recursive: true));
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final repo = WardrobeRepository(db);
      final store = WardrobeImageStore(
        documentsDirectory: () async => directory,
      );
      final service = WardrobeBackupService(database: db, imageStore: store);
      const key = 'backup example';
      final original = await store.restoreOwnedFile('item.jpg', [1, 2]);
      final fit = await store.restoreOwnedFile('fit.jpg', [3, 4]);
      await repo.upsertClothing(
        ClothingDraft(
          id: 'imported',
          name: 'Crew tee',
          category: 'top',
          imagePathOriginal: original,
          fitPhotoPath: fit,
          fitObservation: 'Boxy fit.\n\nTry a front tuck.',
          backgroundRemovalStatus: 'queued',
        ),
      );
      final archive = await service.createBackup(key);
      await service.deleteAllData();
      final local = await store.restoreOwnedFile('item.jpg', [9]);
      await repo.upsertClothing(
        ClothingDraft(
          id: 'local',
          name: 'Existing tee',
          category: 'top',
          imagePathOriginal: local,
        ),
      );
      await repo.insertOutfit(
        const OutfitDraft(
          id: 'saved',
          title: 'Saved',
          itemIds: ['local'],
          rationale: 'Existing look',
        ),
      );
      await repo.setSetting('theme_mode', 'dark');
      final first = await service.importBackupBytes(
        archive.bytes,
        key,
        clothingOnly: true,
      );
      expect(first.clothingCount, 1);
      expect(first.imageCount, 2);
      final imported = (await repo.getClothing('imported'))!;
      expect(imported.backgroundRemovalStatus, 'notRequested');
      expect(imported.fitObservation, 'Boxy fit.\n\nTry a front tuck.');
      expect(await File(imported.fitPhotoPath!).readAsBytes(), [3, 4]);
      expect(await File(imported.imagePathOriginal).readAsBytes(), [1, 2]);
      expect(await File(local).readAsBytes(), [9]);
      await repo.updateClothingNotes('imported', 'Keep this edit');
      final second = await service.importBackupBytes(
        archive.bytes,
        key,
        clothingOnly: true,
      );
      expect(second.clothingCount, 0);
      expect((await repo.getClothing('imported'))?.userNotes, 'Keep this edit');
      expect(await repo.listClothing(), hasLength(2));
      expect((await repo.listOutfits()).single.id, 'saved');
      expect(await repo.getSetting('theme_mode'), 'dark');
      expect(await store.listOwnedFiles(), hasLength(3));
      final restored = await service.importBackupBytes(archive.bytes, key);
      expect(restored.clothingCount, 1);
      expect(await repo.listOutfits(), isEmpty);
      expect(await repo.getClothing('local'), isNull);
      expect(await store.listOwnedFiles(), hasLength(2));
    },
  );

  test(
    'reimport fills only missing cutouts and preserves local changes',
    () async {
      configureSqliteForTests();
      final directory = await Directory.systemTemp.createTemp(
        'clothing-cutouts-',
      );
      addTearDown(() => directory.delete(recursive: true));
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final repo = WardrobeRepository(db);
      final store = WardrobeImageStore(
        documentsDirectory: () async => directory,
      );
      final service = WardrobeBackupService(database: db, imageStore: store);
      const key = 'example passphrase';
      final source = await store.restoreOwnedFile('garment.jpg', [1]);
      final incoming = await store.restoreOwnedFile('cutout.webp', [2]);
      for (final id in ['missing', 'done', 'processing', 'queued']) {
        await repo.upsertClothing(
          ClothingDraft(
            id: id,
            name: 'Original',
            category: 'top',
            imagePathOriginal: source,
            imagePathCutout: incoming,
            backgroundRemovalStatus: 'complete',
          ),
        );
      }
      final archive = await service.createBackup(key);
      await service.deleteAllData();
      final own = await store.restoreOwnedFile('local.jpg', [3]);
      final existing = await store.restoreOwnedFile('custom.png', [4]);
      for (final id in ['missing', 'done', 'processing', 'queued']) {
        await repo.upsertClothing(
          ClothingDraft(
            id: id,
            name: 'Renamed',
            category: 'top',
            imagePathOriginal: own,
            fitPhotoPath: own,
            fitObservation: 'Updated fit',
            imagePathCutout: id == 'done' ? existing : null,
            userNotes: 'Edited',
            backgroundRemovalStatus: switch (id) {
              'missing' => 'failed',
              'done' => 'complete',
              _ => id,
            },
            backgroundRemovalError: id == 'missing' ? 'previous failure' : null,
          ),
        );
      }
      final summary = await service.importBackupBytes(
        archive.bytes,
        key,
        clothingOnly: true,
      );
      expect(summary.updatedCutouts, 1);
      expect(summary.clothingCount, 0);
      expect(summary.imageCount, 1);
      final item = (await repo.getClothing('missing'))!;
      expect(item.name, 'Renamed');
      expect(item.imagePathOriginal, own);
      expect(item.fitPhotoPath, own);
      expect(item.fitObservation, 'Updated fit');
      expect(item.userNotes, 'Edited');
      expect(item.backgroundRemovalStatus, 'complete');
      expect(item.backgroundRemovalError, isNull);
      expect(await File(item.imagePathCutout!).readAsBytes(), [2]);
      expect((await repo.getClothing('done'))!.imagePathCutout, existing);
      for (final id in ['queued', 'processing']) {
        expect((await repo.getClothing(id))!.imagePathCutout, isNull);
      }
      final repeat = await service.importBackupBytes(
        archive.bytes,
        key,
        clothingOnly: true,
      );
      expect(repeat.updatedCutouts, 0);
      expect(await store.listOwnedFiles(), hasLength(3));
    },
  );

  test(
    'backup cipher round trips bytes and rejects a wrong passphrase',
    () async {
      const cipher = BackupCipher();
      final clear = Uint8List.fromList(
        List<int>.generate(256, (index) => index),
      );
      final encrypted = await cipher.encrypt(clear, 'correct horse');

      expect(encrypted['cipherText'], isNotEmpty);
      expect(await cipher.decrypt(encrypted, 'correct horse'), clear);
      expect(
        () => cipher.decrypt(encrypted, 'wrong passphrase'),
        throwsA(isA<SecretBoxAuthenticationError>()),
      );
    },
  );
}
