import 'dart:convert';
import 'dart:math';
import 'dart:isolate';

import 'package:cryptography/cryptography.dart';
import 'package:drift/drift.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

import 'app_database.dart';
import 'wardrobe_image_store.dart';

class BackupSummary {
  const BackupSummary({
    required this.clothingCount,
    required this.outfitCount,
    required this.imageCount,
    this.updatedCutouts = 0,
    this.savedUri,
  });

  final int clothingCount;
  final int outfitCount;
  final int imageCount;
  final int updatedCutouts;
  final Uri? savedUri;
}

class WardrobeBackupService {
  WardrobeBackupService({
    required AppDatabase database,
    required WardrobeImageStore imageStore,
  }) : _db = database,
       _imageStore = imageStore;

  final AppDatabase _db;
  final WardrobeImageStore _imageStore;

  static const _format = 'clothpicker-backup';
  static const _version = 1;

  Future<({Uint8List bytes, BackupSummary summary})> createBackup(
    String passphrase,
  ) async {
    _validatePassphrase(passphrase);
    final clothing = await _db.select(_db.clothingItems).get();
    final outfits = await _db.select(_db.outfits).get();
    final imageFiles = await _imageStore.listOwnedFiles();
    final payload = <String, Object?>{
      'schemaVersion': _db.schemaVersion,
      'exportedAt': DateTime.now().toUtc().toIso8601String(),
      'tables': {
        'clothingItems': clothing.map((row) => row.toJson()).toList(),
        'outfits': outfits.map((row) => row.toJson()).toList(),
        'outfitItems': (await _db.select(_db.outfitItems).get())
            .map((row) => row.toJson())
            .toList(),
        'wearEvents': (await _db.select(_db.wearEvents).get())
            .map((row) => row.toJson())
            .toList(),
        'feedback': (await _db.select(_db.outfitFeedbackEntries).get())
            .map((row) => row.toJson())
            .toList(),
        'plans': (await _db.select(_db.outfitPlans).get())
            .map((row) => row.toJson())
            .toList(),
        'packingLists': (await _db.select(_db.packingLists).get())
            .map((row) => row.toJson())
            .toList(),
        'settings': (await _db.select(_db.appSettingsEntries).get())
            .map((row) => row.toJson())
            .toList(),
      },
      'images': [
        for (final file in imageFiles)
          {
            'path': file.path,
            'name': p.basename(file.path),
            'bytes': base64Encode(await file.readAsBytes()),
          },
      ],
    };
    final encrypted = await const BackupCipher().encrypt(
      Uint8List.fromList(utf8.encode(jsonEncode(payload))),
      passphrase,
    );
    return (
      bytes: Uint8List.fromList(utf8.encode(jsonEncode(encrypted))),
      summary: BackupSummary(
        clothingCount: clothing.length,
        outfitCount: outfits.length,
        imageCount: imageFiles.length,
      ),
    );
  }

  Future<BackupSummary?> exportBackup(String passphrase) async {
    final backup = await createBackup(passphrase);
    final timestamp = DateTime.now().toUtc().toIso8601String().replaceAll(
      RegExp(r'[:.]'),
      '-',
    );
    final uri = await FilePicker.saveFile(
      dialogTitle: 'Save Clothpicker backup',
      fileName: 'clothpicker-$timestamp.clothpicker',
      bytes: backup.bytes,
      mimeType: 'application/octet-stream',
    );
    if (uri == null) {
      return null;
    }
    return BackupSummary(
      clothingCount: backup.summary.clothingCount,
      outfitCount: backup.summary.outfitCount,
      imageCount: backup.summary.imageCount,
      savedUri: uri,
    );
  }

  Future<BackupSummary?> importBackup(
    String passphrase, {
    bool clothingOnly = false,
  }) async {
    _validatePassphrase(passphrase);
    // Android has no registered MIME type for .clothpicker. Check the
    // encrypted envelope after selection instead of filtering it out.
    final picked = await FilePicker.pickFile(
      dialogTitle: 'Choose a Clothpicker backup',
      type: FileType.any,
    );
    if (picked == null) return null;
    return importBackupBytes(
      await picked.readAsBytes(),
      passphrase,
      clothingOnly: clothingOnly,
    );
  }

  // Keep the database and file store out of the isolate's closure.
  static Future<Map<String, dynamic>> _readPayload(
    Uint8List bytes,
    String passphrase,
  ) => Isolate.run(() => _decodeBackup(bytes, passphrase));

  static Future<Map<String, dynamic>> _decodeBackup(
    Uint8List bytes,
    String passphrase,
  ) async {
    final outer = jsonDecode(utf8.decode(bytes));
    if (outer is! Map<String, dynamic>) {
      throw const FormatException('Invalid backup.');
    }
    final clearBytes = await const BackupCipher().decrypt(outer, passphrase);
    final payload = jsonDecode(utf8.decode(clearBytes));
    if (payload is! Map<String, dynamic>) {
      throw const FormatException('Invalid backup data.');
    }
    return payload;
  }

  Future<BackupSummary> importBackupBytes(
    Uint8List bytes,
    String passphrase, {
    bool clothingOnly = false,
  }) async {
    _validatePassphrase(passphrase);
    final payload = await _readPayload(bytes, passphrase);
    final schemaVersion = payload['schemaVersion'];
    if (schemaVersion is! int || schemaVersion > _db.schemaVersion) {
      throw const FormatException('This backup requires a newer app version.');
    }
    final tables = _asMap(payload['tables']);
    final images = _asList(payload['images']);

    final clothing = _tableRows(
      tables,
      'clothingItems',
    ).map(ClothingItem.fromJson).toList(growable: true);
    final missingCutouts = <String, String>{};
    final items = _db.clothingItems;
    final needsCutout =
        items.imagePathCutout.isNull() &
        items.backgroundRemovalStatus.isNotIn(['queued', 'processing']);
    if (clothingOnly) {
      final existing = await (_db.selectOnly(
        items,
      )..addColumns([items.id, needsCutout])).get();
      final ids = <String>{};
      final eligible = <String>{};
      for (final row in existing) {
        final id = row.read(items.id)!;
        ids.add(id);
        if (row.read(needsCutout) == true) eligible.add(id);
      }
      clothing.removeWhere((item) {
        if (ids.add(item.id)) return false;
        final path = item.imagePathCutout;
        if (path != null && eligible.contains(item.id)) {
          missingCutouts[item.id] = path;
        }
        return true;
      });
    }

    final outfits = _tableRows(tables, 'outfits').map(Outfit.fromJson).toList();
    final outfitItems = _tableRows(
      tables,
      'outfitItems',
    ).map(OutfitItem.fromJson).toList();
    final wearEvents = _tableRows(
      tables,
      'wearEvents',
    ).map(WearEvent.fromJson).toList();
    final feedback = _tableRows(
      tables,
      'feedback',
    ).map(OutfitFeedbackEntry.fromJson).toList();
    final plans = _tableRows(tables, 'plans').map(OutfitPlan.fromJson).toList();
    final packingLists = _tableRows(
      tables,
      'packingLists',
    ).map(PackingList.fromJson).toList();
    final settings = _tableRows(
      tables,
      'settings',
    ).map(AppSettingsEntry.fromJson).toList();
    final requiredPaths = <String>{
      ...missingCutouts.values,
      for (final item in clothing) ...[
        item.imagePathOriginal,
        if (item.imagePathCutout != null) item.imagePathCutout!,
        if (item.fitPhotoPath != null) item.fitPhotoPath!,
        if (item.thumbnailPath != null) item.thumbnailPath!,
      ],
    };

    // Stage under new names so an incoming file can never overwrite an
    // existing photo, even when the database write later fails.
    final paths = <String, String>{};
    try {
      for (final raw in images) {
        final image = _asMap(raw);
        final old = image['path'];
        if (old is! String || !requiredPaths.contains(old)) continue;
        final name = image['name'];
        final encoded = image['bytes'];
        if (name is! String || encoded is! String || paths.containsKey(old)) {
          throw const FormatException('Invalid or duplicate image entry.');
        }
        paths[old] = await _imageStore.restoreOwnedFile(
          '${const Uuid().v4()}${p.extension(p.basename(name))}',
          base64Decode(encoded),
        );
      }
      if (paths.length != requiredPaths.length) {
        throw const FormatException(
          'The backup is missing a referenced photo.',
        );
      }
      final restored = [
        for (final item in clothing)
          item.copyWith(
            imagePathOriginal: paths[item.imagePathOriginal]!,
            imagePathCutout: Value(paths[item.imagePathCutout]),
            fitPhotoPath: Value(paths[item.fitPhotoPath]),
            thumbnailPath: Value(paths[item.thumbnailPath]),
            // Importing clothes alone must not start an AI upload.
            backgroundRemovalStatus:
                clothingOnly &&
                    const {
                      'queued',
                      'processing',
                    }.contains(item.backgroundRemovalStatus)
                ? 'notRequested'
                : item.backgroundRemovalStatus,
          ),
      ];
      await _db.transaction(() async {
        if (!clothingOnly) await _clearDatabase();
        // Update only the missing photo. A concurrent cutout request must
        // never be overwritten by the staged copy from the backup.
        for (final entry in missingCutouts.entries) {
          final changed =
              await (_db.update(
                items,
              )..where((row) => row.id.equals(entry.key) & needsCutout)).write(
                ClothingItemsCompanion(
                  imagePathCutout: Value(paths[entry.value]!),
                  backgroundRemovalStatus: const Value('complete'),
                  backgroundRemovalError: const Value(null),
                ),
              );
          if (changed != 1) {
            throw StateError('The wardrobe changed during import. Try again.');
          }
        }
        await _db.batch((batch) {
          if (restored.isNotEmpty) batch.insertAll(_db.clothingItems, restored);
          if (clothingOnly) return;
          batch.insertAll(_db.outfits, outfits);
          batch.insertAll(_db.outfitItems, outfitItems);
          batch.insertAll(_db.wearEvents, wearEvents);
          batch.insertAll(_db.outfitFeedbackEntries, feedback);
          batch.insertAll(_db.outfitPlans, plans);
          batch.insertAll(_db.packingLists, packingLists);
          batch.insertAll(_db.appSettingsEntries, settings);
        });
      });
    } catch (_) {
      for (final path in paths.values) {
        await _imageStore.deleteImage(path);
      }
      rethrow;
    }
    if (!clothingOnly) {
      await _imageStore.deleteUnreferenced(paths.values.toSet());
    }
    return BackupSummary(
      clothingCount: clothing.length,
      outfitCount: clothingOnly ? 0 : outfits.length,
      imageCount: paths.length,
      updatedCutouts: missingCutouts.length,
    );
  }

  Future<void> deleteAllData() async {
    await _db.transaction(_clearDatabase);
    await _imageStore.clearAll();
  }

  Future<void> _clearDatabase() async {
    await _db.delete(_db.outfitPlans).go();
    await _db.delete(_db.outfitFeedbackEntries).go();
    await _db.delete(_db.wearEvents).go();
    await _db.delete(_db.outfitItems).go();
    await _db.delete(_db.packingLists).go();
    await _db.delete(_db.outfits).go();
    await _db.delete(_db.clothingItems).go();
    await _db.delete(_db.appSettingsEntries).go();
  }

  void _validatePassphrase(String passphrase) {
    if (passphrase.length < 8) {
      throw ArgumentError(
        'Use a backup passphrase with at least 8 characters.',
      );
    }
  }

  Map<String, dynamic> _asMap(Object? value) {
    if (value is Map<String, dynamic>) {
      return value;
    }
    if (value is Map) {
      return value.cast<String, dynamic>();
    }
    throw const FormatException('Backup contains an invalid object.');
  }

  List<Object?> _asList(Object? value) {
    if (value is List) {
      return value;
    }
    throw const FormatException('Backup contains an invalid list.');
  }

  List<Map<String, dynamic>> _tableRows(
    Map<String, dynamic> tables,
    String name,
  ) {
    return _asList(tables[name]).map(_asMap).toList(growable: false);
  }
}

class BackupCipher {
  const BackupCipher();

  Future<Map<String, Object?>> encrypt(
    Uint8List clearText,
    String passphrase,
  ) async {
    final random = Random.secure();
    final salt = List<int>.generate(16, (_) => random.nextInt(256));
    final nonce = List<int>.generate(12, (_) => random.nextInt(256));
    final box = await AesGcm.with256bits().encrypt(
      clearText,
      secretKey: await _deriveKey(passphrase, salt),
      nonce: nonce,
    );
    return {
      'format': WardrobeBackupService._format,
      'version': WardrobeBackupService._version,
      'salt': base64Encode(salt),
      'nonce': base64Encode(box.nonce),
      'cipherText': base64Encode(box.cipherText),
      'mac': base64Encode(box.mac.bytes),
    };
  }

  Future<List<int>> decrypt(
    Map<String, dynamic> outer,
    String passphrase,
  ) async {
    if (outer['format'] != WardrobeBackupService._format ||
        outer['version'] != WardrobeBackupService._version) {
      throw const FormatException(
        'This is not a supported Clothpicker backup.',
      );
    }
    final salt = base64Decode(outer['salt'] as String);
    final box = SecretBox(
      base64Decode(outer['cipherText'] as String),
      nonce: base64Decode(outer['nonce'] as String),
      mac: Mac(base64Decode(outer['mac'] as String)),
    );
    return AesGcm.with256bits().decrypt(
      box,
      secretKey: await _deriveKey(passphrase, salt),
    );
  }

  Future<SecretKey> _deriveKey(String passphrase, List<int> salt) {
    return Pbkdf2(
      macAlgorithm: Hmac.sha256(),
      iterations: 120000,
      bits: 256,
    ).deriveKey(secretKey: SecretKey(utf8.encode(passphrase)), nonce: salt);
  }
}
