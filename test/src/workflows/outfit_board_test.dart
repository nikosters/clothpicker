import 'package:clothpicker/main.dart';
import 'package:clothpicker/src/data/app_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('outfit board renders when cutout images are absent', (
    tester,
  ) async {
    final paths = <String>[];
    final item = _clothingItem();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: OutfitBoard(
            items: [item],
            imageBuilder: (path) {
              paths.add(path);
              return const ColoredBox(color: Colors.black);
            },
          ),
        ),
      ),
    );

    expect(find.byType(OutfitBoard), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(OutfitBoard),
        matching: find.byType(ColoredBox),
      ),
      findsOneWidget,
    );
    expect(paths, ['/tmp/original.png']);
  });

  testWidgets('paper turntable pins a garment card', (tester) async {
    String? toggledId;
    final item = _clothingItem();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 390,
            child: PaperTurntableBoard(
              items: [item],
              pinnedItemIds: const {},
              onTogglePin: (id) => toggledId = id,
              imageBuilder: (_) => const ColoredBox(color: Colors.black),
            ),
          ),
        ),
      ),
    );

    expect(find.byType(PaperTurntableBoard), findsOneWidget);
    expect(find.byTooltip('Pin Black tee'), findsOneWidget);
    await tester.tap(find.byTooltip('Pin Black tee'));
    expect(toggledId, 'item-1');

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 390,
            child: PaperTurntableBoard(
              items: [item],
              pinnedItemIds: const {'item-1'},
              onTogglePin: (_) {},
              imageBuilder: (_) => const ColoredBox(color: Colors.black),
            ),
          ),
        ),
      ),
    );
    expect(find.byTooltip('Unpin Black tee'), findsOneWidget);
    expect(find.byIcon(Icons.push_pin), findsOneWidget);
  });
}

ClothingItem _clothingItem() {
  return ClothingItem(
    id: 'item-1',
    createdAt: DateTime(2026),
    updatedAt: DateTime(2026),
    name: 'Black tee',
    category: 'top',
    subCategory: null,
    description: null,
    primaryColors: '["black"]',
    secondaryColors: '[]',
    styleTags: '[]',
    seasonTags: '[]',
    occasionTags: '[]',
    warmthLevel: null,
    formality: null,
    fit: null,
    materials: '[]',
    pattern: null,
    imagePathOriginal: '/tmp/original.png',
    imagePathCutout: null,
    thumbnailPath: null,
    classificationStatus: 'manual',
    classificationError: null,
    backgroundRemovalStatus: 'queued',
    backgroundRemovalError: null,
    backgroundRemovalAttempts: 0,
    isFavorite: false,
    availability: 'available',
  );
}
