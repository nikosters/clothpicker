import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'auth/codex_auth_service.dart';
import 'codex/codex_inference_client.dart';
import 'data/app_database.dart';
import 'data/wardrobe_repository.dart';
import 'workflows/background_removal.dart';
import 'workflows/clothing_classification.dart';
import 'workflows/outfit_generation.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final wardrobeRepositoryProvider = Provider<WardrobeRepository>((ref) {
  return WardrobeRepository(ref.watch(databaseProvider));
});

final codexAuthServiceProvider = Provider<CodexAuthService>((ref) {
  return CodexAuthService();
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
  return BackgroundRemovalWorkflow(ref.watch(codexInferenceClientProvider));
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
