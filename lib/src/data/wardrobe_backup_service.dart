import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:drift/drift.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as p;

import 'app_database.dart';
import 'wardrobe_image_store.dart';

class BackupSummary {
  const BackupSummary({
    required this.clothingCount,
    required this.outfitCount,
    required this.imageCount,
    this.savedUri,
  });

  final int clothingCount;
  final int outfitCount;
  final int imageCount;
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

  Future<BackupSummary?> exportBackup(String passphrase) async {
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
    final timestamp = DateTime.now().toUtc().toIso8601String().replaceAll(
      RegExp(r'[:.]'),
      '-',
    );
    final uri = await FilePicker.saveFile(
      dialogTitle: 'Save Clothpicker backup',
      fileName: 'clothpicker-$timestamp.clothpicker',
      bytes: Uint8List.fromList(utf8.encode(jsonEncode(encrypted))),
      mimeType: 'application/octet-stream',
    );
    if (uri == null) {
      return null;
    }
    return BackupSummary(
      clothingCount: clothing.length,
      outfitCount: outfits.length,
      imageCount: imageFiles.length,
      savedUri: uri,
    );
  }

  Future<BackupSummary?> importBackup(String passphrase) async {
    _validatePassphrase(passphrase);
    final picked = await FilePicker.pickFile(
      dialogTitle: 'Choose a Clothpicker backup',
      type: FileType.custom,
      allowedExtensions: const ['clothpicker'],
    );
    if (picked == null) {
      return null;
    }
    final outer = _asMap(jsonDecode(utf8.decode(await picked.readAsBytes())));
    final clearBytes = await const BackupCipher().decrypt(outer, passphrase);
    final payload = _asMap(jsonDecode(utf8.decode(clearBytes)));
    final schemaVersion = payload['schemaVersion'];
    if (schemaVersion is! int || schemaVersion > _db.schemaVersion) {
      throw const FormatException('This backup requires a newer app version.');
    }
    final tables = _asMap(payload['tables']);
    final images = _asList(payload['images']);

    final rawClothing = _tableRows(tables, 'clothingItems');
    rawClothing.map(ClothingItem.fromJson).toList();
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
    final decodedImages = images
        .map((raw) {
          final image = _asMap(raw);
          final oldPath = image['path'] as String?;
          final name = image['name'] as String?;
          final encoded = image['bytes'] as String?;
          if (oldPath == null || name == null || encoded == null) {
            throw const FormatException(
              'Backup contains an invalid image entry.',
            );
          }
          return (oldPath: oldPath, name: name, bytes: base64Decode(encoded));
        })
        .toList(growable: false);

    final pathMap = <String, String>{};
    for (final image in decodedImages) {
      pathMap[image.oldPath] = await _imageStore.restoreOwnedFile(
        image.name,
        image.bytes,
      );
    }

    final clothingJson = rawClothing.map((row) {
      final copy = Map<String, dynamic>.from(row);
      for (final key in const [
        'imagePathOriginal',
        'imagePathCutout',
        'thumbnailPath',
      ]) {
        final oldPath = copy[key];
        if (oldPath is String && pathMap.containsKey(oldPath)) {
          copy[key] = pathMap[oldPath];
        }
      }
      return ClothingItem.fromJson(copy);
    }).toList();
    await _db.transaction(() async {
      await _clearDatabase();
      await _db.batch((batch) {
        batch.insertAll(_db.clothingItems, clothingJson);
        batch.insertAll(_db.outfits, outfits);
        batch.insertAll(_db.outfitItems, outfitItems);
        batch.insertAll(_db.wearEvents, wearEvents);
        batch.insertAll(_db.outfitFeedbackEntries, feedback);
        batch.insertAll(_db.outfitPlans, plans);
        batch.insertAll(_db.packingLists, packingLists);
        batch.insertAll(_db.appSettingsEntries, settings);
      });
    });
    await _imageStore.deleteUnreferenced({
      for (final item in clothingJson) ...[
        item.imagePathOriginal,
        if (item.imagePathCutout != null) item.imagePathCutout!,
        if (item.thumbnailPath != null) item.thumbnailPath!,
      ],
    });
    return BackupSummary(
      clothingCount: clothingJson.length,
      outfitCount: outfits.length,
      imageCount: images.length,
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
