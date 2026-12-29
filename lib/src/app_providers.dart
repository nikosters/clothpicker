import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'auth/codex_auth_service.dart';
import 'codex/codex_inference_client.dart';
import 'data/app_database.dart';
import 'data/wardrobe_backup_service.dart';
import 'data/wardrobe_image_store.dart';
import 'data/wardrobe_repository.dart';
import 'network/dio_factory.dart';
import 'network/weather_service.dart';
import 'workflows/background_removal.dart';
import 'workflows/background_removal_queue.dart';
import 'workflows/clothing_classification.dart';
import 'workflows/outfit_generation.dart';
import 'workflows/packing_list_builder.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final wardrobeRepositoryProvider = Provider<WardrobeRepository>((ref) {
  return WardrobeRepository(ref.watch(databaseProvider));
});

const themeModeSettingKey = 'theme_mode';

final themeModeControllerProvider =
    StateNotifierProvider<ThemeModeController, ThemeMode>((ref) {
      final controller = ThemeModeController(
        ref.watch(wardrobeRepositoryProvider),
      );
      unawaited(controller.load());
      return controller;
    });

class ThemeModeController extends StateNotifier<ThemeMode> {
  ThemeModeController(this._repository) : super(ThemeMode.system);

  final WardrobeRepository _repository;
  int _selectionVersion = 0;

  Future<void> load() async {
    final versionAtStart = _selectionVersion;
    final storedValue = await _repository.getSetting(themeModeSettingKey);
    if (versionAtStart == _selectionVersion) {
      state = _themeModeFromStorage(storedValue);
    }
  }

  Future<void> setMode(ThemeMode mode) async {
    _selectionVersion++;
    final previousMode = state;
    state = mode;
    try {
      await _repository.setSetting(themeModeSettingKey, mode.name);
    } catch (_) {
      state = previousMode;
      rethrow;
    }
  }

  static ThemeMode _themeModeFromStorage(String? value) {
    return switch (value) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }
}

final wardrobeImageStoreProvider = Provider<WardrobeImageStore>((ref) {
  return WardrobeImageStore();
});

final wardrobeBackupServiceProvider = Provider<WardrobeBackupService>((ref) {
  return WardrobeBackupService(
    database: ref.watch(databaseProvider),
    imageStore: ref.watch(wardrobeImageStoreProvider),
  );
});

final weatherServiceProvider = Provider<WeatherService>((ref) {
  final dio = createAppDio();
  ref.onDispose(dio.close);
  return WeatherService(dio);
});

final packingListBuilderProvider = Provider<PackingListBuilder>((ref) {
  return PackingListBuilder(ref.watch(wardrobeRepositoryProvider));
});

final Provider<CodexAuthService> codexAuthServiceProvider =
    Provider<CodexAuthService>((ref) {
      return CodexAuthService(
        onChanged: () => ref.invalidate(codexTokensProvider),
      );
    });

final codexTokensProvider = FutureProvider<CodexAuthTokens?>((ref) {
  return ref.watch(codexAuthServiceProvider).readTokens();
});

final codexInferenceClientProvider = Provider<CodexInferenceClient>((ref) {
  return CodexInferenceClient(authService: ref.watch(codexAuthServiceProvider));
});

final clothingClassificationWorkflowProvider =
    Provider<ClothingClassificationWorkflow>((ref) {
      return ClothingClassificationWorkflow(
        ref.watch(codexInferenceClientProvider),
      );
    });

final backgroundRemovalWorkflowProvider = Provider<BackgroundRemovalWorkflow>((
  ref,
) {
  return const BackgroundRemovalWorkflow();
});

final backgroundRemovalQueueProvider = Provider<BackgroundRemovalQueue>((ref) {
  final queue = BackgroundRemovalQueue(
    repository: ref.watch(wardrobeRepositoryProvider),
    imageStore: ref.watch(wardrobeImageStoreProvider),
    removeBackground: ref
        .watch(backgroundRemovalWorkflowProvider)
        .removeBackground,
  );
  unawaited(queue.start());
  ref.onDispose(queue.dispose);
  return queue;
});

final outfitGenerationWorkflowProvider = Provider<OutfitGenerationWorkflow>((
  ref,
) {
  return OutfitGenerationWorkflow(
    wardrobe: ref.watch(wardrobeRepositoryProvider),
    client: ref.watch(codexInferenceClientProvider),
  );
});

final clothingItemsProvider = StreamProvider((ref) {
  return ref.watch(wardrobeRepositoryProvider).watchClothing();
});

final outfitsProvider = StreamProvider((ref) {
  return ref.watch(wardrobeRepositoryProvider).watchOutfits();
});

final wearEventsProvider = StreamProvider((ref) {
  return ref.watch(wardrobeRepositoryProvider).watchWearEvents();
});

final outfitPlansProvider = StreamProvider((ref) {
  return ref.watch(wardrobeRepositoryProvider).watchPlans();
});

final packingListsProvider = StreamProvider((ref) {
  return ref.watch(wardrobeRepositoryProvider).watchPackingLists();
});
