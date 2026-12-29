import 'package:clothpicker/src/data/app_database.dart';
import 'package:clothpicker/src/data/wardrobe_repository.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../test_sqlite.dart';

void main() {
  late AppDatabase db;
  late WardrobeRepository repository;

  setUp(() {
    configureSqliteForTests();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repository = WardrobeRepository(db);
  });

  tearDown(() => db.close());

  test('legacy categories normalize to editable dropdown values', () {
    expect(canonicalClothingCategory('tops'), 'top');
    expect(canonicalClothingCategory('pants'), 'bottom');
    expect(canonicalClothingCategory('accessories'), 'accessory');
    expect(canonicalClothingCategory('outerwear'), 'outerwear');
    expect(canonicalClothingCategory('hoodies'), 'top');
    expect(canonicalClothingCategory('unexpected model label'), 'other');
  });

  test('local wardrobe CRUD stores and deletes clothing', () async {
    await repository.upsertClothing(
      ClothingDraft(
        id: 'item-1',
        name: 'Navy wool trousers',
        category: 'bottom',
        imagePathOriginal: '/tmp/trousers.jpg',
        userNotes: 'These are lighter than they look.',
        primaryColors: const ['navy'],
        styleTags: const ['formal'],
        formality: 4,
      ),
    );

    final items = await repository.listClothing();
    expect(items, hasLength(1));
    expect(items.single.name, 'Navy wool trousers');

    final summary = await repository.wardrobeSummary();
    expect(summary.single.toJson()['colors'], ['navy']);
    expect(summary.single.toJson()['tags'], ['formal']);
    expect(
      summary.single.toJson()['notes'],
      'These are lighter than they look.',
    );

    await repository.updateClothingNotes('item-1', 'Actually heavy wool.');
    final updated = await repository.getClothing('item-1');
    expect(updated?.userNotes, 'Actually heavy wool.');

    await repository.deleteClothing('item-1');
    expect(await repository.listClothing(), isEmpty);
  });

  test('clothing details follow the requested ID order', () async {
    for (final id in const ['first', 'second']) {
      await repository.upsertClothing(
        ClothingDraft(
          id: id,
          name: id,
          category: 'top',
          imagePathOriginal: '/tmp/$id.jpg',
        ),
      );
    }

    final items = await repository.getClothingDetails(const [
      'second',
      'missing',
      'first',
    ]);

    expect(items.map((item) => item.id), ['second', 'first']);
    expect(await repository.getClothingDetails(const []), isEmpty);
  });

  test('search, filters, sort, and availability combine', () async {
    await repository.upsertClothing(
      ClothingDraft(
        id: 'shirt',
        name: 'Navy travel shirt',
        category: 'top',
        imagePathOriginal: '/tmp/shirt.jpg',
        primaryColors: const ['navy'],
        seasonTags: const ['summer'],
      ),
    );
    await repository.upsertClothing(
      ClothingDraft(
        id: 'coat',
        name: 'Wool coat',
        category: 'outerwear',
        imagePathOriginal: '/tmp/coat.jpg',
        primaryColors: const ['brown'],
        seasonTags: const ['winter'],
        availability: 'laundry',
      ),
    );

    final matches = await repository.listClothing(
      const ClothingQuery(
        search: 'travel',
        category: 'top',
        color: 'navy',
        season: 'summer',
        availability: 'available',
        sort: ClothingSort.name,
      ),
    );
    expect(matches.map((item) => item.id), ['shirt']);
    expect(
      await repository.wardrobeSummary(),
      hasLength(1),
      reason: 'unavailable clothing should not reach outfit generation',
    );

    final pluralCategory = await repository.listClothing(
      const ClothingQuery(category: 'tops'),
    );
    expect(pluralCategory.map((item) => item.id), ['shirt']);
  });

  test(
    'outfits, wear, feedback, plans, packing, and insights persist',
    () async {
      for (final id in const ['top', 'bottom']) {
        await repository.upsertClothing(
          ClothingDraft(
            id: id,
            name: id,
            category: id,
            imagePathOriginal: '/tmp/$id.jpg',
            primaryColors: const ['black'],
          ),
        );
      }
      await repository.insertOutfit(
        const OutfitDraft(
          id: 'outfit',
          title: 'Work set',
          itemIds: ['bottom', 'top'],
          rationale: 'Balanced',
        ),
      );
      expect(await repository.outfitItemIds('outfit'), ['bottom', 'top']);
      await repository.updateOutfit(id: 'outfit', title: 'Office set');
      expect((await repository.getOutfit('outfit'))?.title, 'Office set');

      await repository.recordOutfitWear(id: 'wear', outfitId: 'outfit');
      await repository.insertFeedback(
        const OutfitFeedbackDraft(
          id: 'feedback',
          rating: -1,
          itemIds: ['bottom', 'top'],
          reasons: ['too formal'],
        ),
      );
      final feedback = await repository.feedbackSummary();
      expect(feedback['disliked'], 1);
      expect(feedback['common_reasons'], [
        {'reason': 'too formal', 'count': 1},
      ]);

      await repository.insertPlan(
        OutfitPlanDraft(
          id: 'plan',
          plannedFor: DateTime(2026, 8, 23),
          outfitId: 'outfit',
        ),
      );
      await repository.insertPackingList(
        PackingListDraft(
          id: 'packing',
          name: 'Weekend',
          startDate: DateTime(2026, 8, 23),
          endDate: DateTime(2026, 8, 25),
          climate: 'mild',
          occasions: const ['casual'],
          maxItems: 8,
          itemIds: const ['top', 'bottom'],
        ),
      );
      expect(await repository.watchPlans().first, hasLength(1));
      expect(await repository.watchPackingLists().first, hasLength(1));

      final insights = await repository.insights();
      expect(insights.totalWearEvents, 1);
      expect(
        insights.mostWorn.map((entry) => entry.key.id),
        containsAll(['top', 'bottom']),
      );
      expect(insights.neverWorn, isEmpty);
    },
  );

  test(
    'editing fit preserves completed cutouts and clears removed observations',
    () async {
      ClothingDraft draft(bool photo) => ClothingDraft(
        id: 'shirt',
        name: 'Oxford',
        category: 'top',
        imagePathOriginal: '/item.jpg',
        fit: 'loose cuffs',
        fitPhotoPath: photo ? '/fit.jpg' : null,
        fitObservation: photo ? 'Long hem' : null,
      );
      await repository.upsertClothing(draft(true));
      final item = await repository.getClothing('shirt');
      expect(item?.fitPhotoPath, '/fit.jpg');
      expect(item?.fitObservation, 'Long hem');
      expect(
        (await repository.listClothing(
          const ClothingQuery(search: 'Loose'),
        )).length,
        1,
      );
      await repository.completeBackgroundRemoval('shirt', '/cutout.png');
      await repository.updateClothingDetails(draft(false));
      final edited = await repository.getClothing('shirt');
      expect(edited?.fitPhotoPath, isNull);
      expect(edited?.fitObservation, isNull);
      expect(edited?.fit, 'loose cuffs');
      expect(edited?.imagePathCutout, '/cutout.png');
      expect(edited?.backgroundRemovalStatus, 'complete');
    },
  );
}
