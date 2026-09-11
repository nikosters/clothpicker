import 'dart:async';
import 'dart:io';

import '../data/app_database.dart';
import '../data/wardrobe_image_store.dart';
import '../data/wardrobe_repository.dart';

typedef BackgroundRemover = Future<List<int>?> Function(File source);

class BackgroundRemovalQueue {
  BackgroundRemovalQueue({
    required WardrobeRepository repository,
    required WardrobeImageStore imageStore,
    required BackgroundRemover removeBackground,
  }) : _repository = repository,
       _imageStore = imageStore,
       _removeBackground = removeBackground;

  final WardrobeRepository _repository;
  final WardrobeImageStore _imageStore;
  final BackgroundRemover _removeBackground;
  StreamSubscription<List<ClothingItem>>? _subscription;
  Future<void>? _activeDrain;
  bool _disposed = false;

  Future<void> start() async {
    await _repository.prepareBackgroundRemovalQueue();
    if (_disposed) return;
    _subscription = _repository.watchQueuedBackgroundRemovals().listen((rows) {
      if (rows.isNotEmpty) {
        unawaited(drain());
      }
    });
  }

  Future<void> drain() {
    final active = _activeDrain;
    if (active != null) {
      return active;
    }
    final future = _drainLoop();
    _activeDrain = future;
    return future.whenComplete(() {
      if (identical(_activeDrain, future)) {
        _activeDrain = null;
      }
    });
  }

  Future<void> retryNow(String clothingId) async {
    await _repository.requeueBackgroundRemoval(clothingId);
    await drain();
  }

  Future<void> _drainLoop() async {
    while (!_disposed) {
      final item = await _repository.claimNextBackgroundRemoval();
      if (item == null) {
        return;
      }
      try {
        final bytes = await _removeBackground(File(item.imagePathOriginal));
        if (bytes == null) {
          throw const FormatException('No cutout image was returned.');
        }
        final cutoutPath = await _imageStore.writeImage(
          id: item.id,
          suffix: 'cutout-${item.backgroundRemovalAttempts}',
          extension: '.png',
          bytes: bytes,
        );
        final updated = await _repository.completeBackgroundRemoval(
          item.id,
          cutoutPath,
        );
        if (updated == 0) {
          await _imageStore.deleteImage(cutoutPath);
        } else if (item.imagePathCutout != cutoutPath) {
          await _imageStore.deleteImage(item.imagePathCutout);
        }
      } on Object catch (error) {
        await _repository.failBackgroundRemoval(item.id, error);
      }
    }
  }

  Future<void> dispose() async {
    _disposed = true;
    await _subscription?.cancel();
  }
}
