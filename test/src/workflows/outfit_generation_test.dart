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
        fit: 'Loose cuffs',
        fitObservation: 'Roomy shoulders',
        fitPhotoPath: '/private/wearing.jpg',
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
              {'type': 'reasoning', 'id': 'reasoning-1'},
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
    expect(requests.first['model'], 'gpt-6.3-astra');
    for (final request in requests) {
      expect((request['input'] as List).first['role'], 'developer');
      final namespace = (request['tools'] as List).single;
      expect(namespace['type'], 'namespace');
      expect(namespace['name'], 'wardrobe');
      expect(namespace['tools'], hasLength(2));
      final payload = jsonEncode(request);
      expect(payload, contains('Loose cuffs'));
      expect(payload, contains('Roomy shoulders'));
      expect(payload, isNot(contains('/private/wearing.jpg')));
      expect(payload, isNot(contains('input_image')));
    }
    final secondInput = requests[1]['input']! as List;
    expect(secondInput[2]['type'], 'reasoning');
    expect(secondInput[3]['type'], 'function_call');
    expect(secondInput.last['type'], 'function_call_output');
    expect(requests.first['input'] as List, hasLength(2));
    final schema =
        ((requests.first['text'] as Map)['format'] as Map)['schema'] as Map;
    expect(schema['type'], 'object');
    expect(schema['required'], ['suggestions']);
    expect(suggestions.single.itemIds, ['top-1', 'bottom-1']);
  });

  test('tool-call loop retains history and stops at its limit', () async {
    var requests = 0;
    final workflow = OutfitGenerationWorkflow(
      wardrobe: repository,
      responseCreator: (body) async {
        expect(body['input'] as List, hasLength(2 + requests * 2));
        requests++;
        return {
          'output': [
            {
              'type': 'function_call',
              'name': 'get_clothing_details',
              'call_id': 'call-$requests',
              'arguments': '{"ids":["top-1"]}',
            },
          ],
        };
      },
    );
    await expectLater(
      workflow.generate(
        styleChips: [],
        occasionChips: [],
        seasonChips: [],
        colorMoodChips: [],
      ),
      throwsStateError,
    );
    expect(requests, 5);
  });

  test('invalid outfit item IDs are removed', () async {
    final workflow = OutfitGenerationWorkflow(
      wardrobe: repository,
      responseCreator: (_) async => {
        'output_text': jsonEncode([
          {
            'title': 'Filtered',
            'itemIds': ['top-1', 'missing', 'top-1'],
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
    expect(suggestions.single.warnings.single, contains('Removed 2'));
  });

  test('pinned items are sent to the model and kept in suggestions', () async {
    Map<String, Object?>? request;
    final workflow = OutfitGenerationWorkflow(
      wardrobe: repository,
      responseCreator: (body) async {
        request = body;
        return {
          'output_text': jsonEncode([
            {
              'title': 'Pinned base',
              'itemIds': ['bottom-1'],
              'rationale': 'Keeps the chosen shirt.',
              'warnings': [],
            },
          ]),
        };
      },
    );

    final suggestions = await workflow.generate(
      styleChips: const [],
      occasionChips: const [],
      seasonChips: const [],
      colorMoodChips: const [],
      pinnedItemIds: const ['top-1', 'missing'],
    );

    final input = request!['input']! as List;
    final userMessage = input[1] as Map<String, Object?>;
    final payload = jsonDecode(userMessage['content']! as String) as Map;
    expect(payload['pinned_item_ids'], ['top-1']);
    expect(suggestions.single.itemIds, ['bottom-1', 'top-1']);
    expect(suggestions.single.warnings.single, contains('1 pinned item'));
  });

  test('empty wardrobes do not call the model', () async {
    await repository.deleteClothing('top-1');
    await repository.deleteClothing('bottom-1');
    var callCount = 0;
    final workflow = OutfitGenerationWorkflow(
      wardrobe: repository,
      responseCreator: (_) async {
        callCount++;
        return const {};
      },
    );

    final suggestions = await workflow.generate(
      styleChips: const [],
      occasionChips: const [],
      seasonChips: const [],
      colorMoodChips: const [],
    );

    expect(suggestions, isEmpty);
    expect(callCount, 0);
  });
}
