import 'package:clothpicker/src/data/app_database.dart';
import 'package:clothpicker/src/data/wardrobe_repository.dart';
import 'package:clothpicker/src/workflows/packing_list_builder.dart';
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

  test(
    'capsule respects availability, limit, and category diversity',
    () async {
      await repository.upsertClothing(
        ClothingDraft(
          id: 'summer-top',
          name: 'Summer top',
          category: 'top',
          imagePathOriginal: '/tmp/a.jpg',
          seasonTags: const ['summer'],
          occasionTags: const ['casual'],
        ),
      );
      await repository.upsertClothing(
        ClothingDraft(
          id: 'bottom',
          name: 'Bottom',
          category: 'bottom',
          imagePathOriginal: '/tmp/b.jpg',
          seasonTags: const ['summer'],
        ),
      );
      await repository.upsertClothing(
        ClothingDraft(
          id: 'packed-shoe',
          name: 'Packed shoe',
          category: 'shoes',
          imagePathOriginal: '/tmp/c.jpg',
          availability: 'packed',
        ),
      );

      final result = await PackingListBuilder(
        repository,
      ).build(climate: 'hot', occasions: const ['casual'], maxItems: 2);

      expect(
        result.map((item) => item.id),
        containsAll(['summer-top', 'bottom']),
      );
      expect(result.map((item) => item.id), isNot(contains('packed-shoe')));
    },
  );
}
