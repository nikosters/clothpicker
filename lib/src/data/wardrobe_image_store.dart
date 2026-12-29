import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';
import 'package:path_provider/path_provider.dart';
import 'package:image/image.dart' as image;

typedef DocumentsDirectoryLoader = Future<Directory> Function();

class WardrobeImageStore {
  WardrobeImageStore({DocumentsDirectoryLoader? documentsDirectory})
    : _documentsDirectory =
          documentsDirectory ?? getApplicationDocumentsDirectory;

  final DocumentsDirectoryLoader _documentsDirectory;

  Future<String> importImage(File source, String id) async {
    if (!await source.exists()) {
      throw FileSystemException(
        'Selected image no longer exists.',
        source.path,
      );
    }
    final directory = await _imageDirectory();
    await directory.create(recursive: true);
    final sourceExtension = p.extension(source.path).toLowerCase();
    final extension = sourceExtension.isEmpty ? '.jpg' : sourceExtension;
    final destination = File(p.join(directory.path, '$id$extension'));
    await source.copy(destination.path);
    return destination.path;
  }

  // Never overwrite a saved fit photo until the new database row commits.
  Future<void> saveWithFitPhoto({
    required String? previous,
    required String? selected,
    required Future<void> Function(String? ownedPath) save,
  }) async {
    if (previous == selected) return save(previous);
    final next = selected == null
        ? null
        : await importImage(File(selected), 'fit-${const Uuid().v4()}');
    try {
      await save(next);
    } catch (_) {
      await deleteImage(next);
      rethrow;
    }
    await deleteImage(previous);
  }

  Future<String> writeImage({
    required String id,
    required String suffix,
    required String extension,
    required List<int> bytes,
  }) async {
    final directory = await _imageDirectory();
    await directory.create(recursive: true);
    final safeExtension = extension.startsWith('.') ? extension : '.$extension';
    final destination = File(
      p.join(directory.path, '$id-$suffix$safeExtension'),
    );
    await destination.writeAsBytes(bytes, flush: true);
    return destination.path;
  }

  Future<String?> createThumbnail(String sourcePath, String id) async {
    final source = File(sourcePath);
    if (!await source.exists()) {
      return null;
    }
    final thumbnailBytes = await Isolate.run(
      () => _thumbnailBytes(source.readAsBytesSync()),
    );
    if (thumbnailBytes == null) {
      return null;
    }
    return writeImage(
      id: id,
      suffix: 'thumb',
      extension: '.jpg',
      bytes: thumbnailBytes,
    );
  }

  Future<String> restoreOwnedFile(String fileName, List<int> bytes) async {
    final directory = await _imageDirectory();
    await directory.create(recursive: true);
    final safeName = p.basename(fileName);
    final destination = File(p.join(directory.path, safeName));
    await destination.writeAsBytes(bytes, flush: true);
    return destination.path;
  }

  Future<List<File>> listOwnedFiles() async {
    final directory = await _imageDirectory();
    if (!await directory.exists()) {
      return const [];
    }
    return directory
        .list()
        .where((entity) => entity is File)
        .cast<File>()
        .toList();
  }

  Future<int> storageUsageBytes() async {
    var total = 0;
    for (final file in await listOwnedFiles()) {
      total += await file.length();
    }
    return total;
  }

  Future<void> clearAll() async {
    final directory = await _imageDirectory();
    if (await directory.exists()) {
      await directory.delete(recursive: true);
    }
  }

  Future<void> deleteUnreferenced(Set<String> referencedPaths) async {
    final referenced = referencedPaths
        .map((path) => p.normalize(p.absolute(path)))
        .toSet();
    for (final file in await listOwnedFiles()) {
      if (!referenced.contains(p.normalize(p.absolute(file.path)))) {
        await file.delete();
      }
    }
  }

  Future<void> deleteImage(String? imagePath) async {
    if (imagePath == null || imagePath.isEmpty) {
      return;
    }
    final directory = await _imageDirectory();
    final normalizedDirectory = p.normalize(p.absolute(directory.path));
    final normalizedImage = p.normalize(p.absolute(imagePath));
    if (!p.isWithin(normalizedDirectory, normalizedImage)) {
      return;
    }
    final image = File(normalizedImage);
    if (await image.exists()) {
      await image.delete();
    }
  }

  Future<Directory> _imageDirectory() async {
    final documents = await _documentsDirectory();
    return Directory(p.join(documents.path, 'wardrobe_images'));
  }
}

Uint8List? _thumbnailBytes(Uint8List sourceBytes) {
  final decoded = image.decodeImage(sourceBytes);
  if (decoded == null) {
    return null;
  }
  final thumbnail = image.copyResize(
    decoded,
    width: decoded.width > 480 ? 480 : decoded.width,
  );
  return image.encodeJpg(thumbnail, quality: 80);
}
