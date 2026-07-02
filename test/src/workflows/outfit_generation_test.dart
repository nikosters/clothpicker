import 'dart:convert';

import 'package:clothpicker/src/data/app_database.dart';
import 'package:clothpicker/src/data/wardrobe_repository.dart';
import 'package:clothpicker/src/workflows/outfit_generation.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../test_sqlite.dart';

void main() {
  late AppDatabase db;
  late WardrobeRepository repository;

  setUp(() async {
    configureSqliteForTests();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repository = WardrobeRepository(db);
    await repository.upsertClothing(
      ClothingDraft(
        id: 'top-1',
        name: 'White Oxford shirt',
        category: 'top',
        imagePathOriginal: '/tmp/top.jpg',
      ),
    );
    await repository.upsertClothing(
      ClothingDraft(
        id: 'bottom-1',
        name: 'Navy wool trousers',
        category: 'bottom',
        imagePathOriginal: '/tmp/bottom.jpg',
      ),
    );
  });

  tearDown(() => db.close());

  test('tool-call loop resolves local clothing details', () async {
    final requests = <Map<String, Object?>>[];
    final workflow = OutfitGenerationWorkflow(
      wardrobe: repository,
      responseCreator: (body) async {
        requests.add(body);
        if (requests.length == 1) {
          return {
            'output': [
              {
                'type': 'function_call',
                'name': 'get_clothing_details',
                'call_id': 'call-1',
                'arguments': jsonEncode({
                  'ids': ['top-1', 'bottom-1'],
                }),
              },
            ],
          };
        }
        return {
          'output_text': jsonEncode([
            {
              'title': 'Office base',
              'itemIds': ['top-1', 'bottom-1'],
              'rationale': 'Clean contrast.',
              'warnings': [],
            },
          ]),
        };
      },
    );

    final suggestions = await workflow.generate(
      styleChips: const ['formal'],
      occasionChips: const ['office'],
      seasonChips: const ['mild'],
      colorMoodChips: const ['neutral'],
    );

    expect(requests, hasLength(2));
    final secondInput = requests[1]['input']! as List;
    expect(secondInput.last['type'], 'function_call_output');
    expect(suggestions.single.itemIds, ['top-1', 'bottom-1']);
  });

  test('invalid outfit item IDs are removed', () async {
    final workflow = OutfitGenerationWorkflow(
      wardrobe: repository,
      responseCreator: (_) async => {
        'output_text': jsonEncode([
          {
            'title': 'Filtered',
            'itemIds': ['top-1', 'missing'],
            'rationale': 'Uses one real item.',
            'warnings': [],
          },
        ]),
      },
    );

    final suggestions = await workflow.generate(
      styleChips: const [],
      occasionChips: const [],
      seasonChips: const [],
      colorMoodChips: const [],
    );

    expect(suggestions.single.itemIds, ['top-1']);
    expect(suggestions.single.warnings.single, contains('Removed 1'));
  });
}
