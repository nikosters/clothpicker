import 'package:clothpicker/main.dart';
import 'package:clothpicker/src/data/app_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('outfit board renders when cutout images are absent', (
    tester,
  ) async {
    final paths = <String>[];
    final item = ClothingItem(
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
    );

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
}
