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
}
