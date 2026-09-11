import 'package:clothpicker/main.dart';
import 'package:clothpicker/src/app_providers.dart';
import 'package:clothpicker/src/data/app_database.dart';
import 'package:clothpicker/src/data/wardrobe_repository.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('wardrobe selection and layout in ${brightness.name} mode', (
      tester,
    ) async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      final repository = WardrobeRepository(db);
      await repository.upsertClothing(
        ClothingDraft(
          id: 'tee',
          name: 'White crew-neck T-shirt',
          category: 'top',
          imagePathOriginal: '/missing-tee.png',
          description: 'White cotton T-shirt with a relaxed cut.',
          primaryColors: ['white'],
          seasonTags: ['spring', 'summer'],
          createdAt: DateTime(2026, 1, 2),
        ),
      );
      await repository.upsertClothing(
        ClothingDraft(
          id: 'trousers',
          name: 'Black trousers',
          category: 'bottom',
          imagePathOriginal: '/missing-trousers.png',
          createdAt: DateTime(2026, 1, 1),
        ),
      );
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (_, __) => const WardrobeScreen()),
        ],
      );
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(() async {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
        router.dispose();
        await db.close();
      });
      await tester.pumpWidget(
        ProviderScope(
          overrides: [wardrobeRepositoryProvider.overrideWithValue(repository)],
          child: MaterialApp.router(
            theme: clothpickerTheme(brightness),
            routerConfig: router,
          ),
        ),
      );
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pumpAndSettle();
      expect(find.text('01 / 02'), findsOneWidget);
      final selectedCategory = tester.widget<Container>(
        find
            .ancestor(of: find.text('All'), matching: find.byType(Container))
            .first,
      );
      final background = (selectedCategory.decoration! as BoxDecoration).color!;
      expect(background.computeLuminance(), lessThan(.2));
      final foreground = tester.widget<Text>(find.text('All')).style!.color!;
      final contrast =
          (foreground.computeLuminance() + .05) /
          (background.computeLuminance() + .05);
      expect(contrast, greaterThanOrEqualTo(4.5));
      await tester.tap(find.byTooltip('Next item').first);
      await tester.pumpAndSettle();
      expect(find.text('02 / 02'), findsOneWidget);
      expect(find.text('Black trousers'), findsOneWidget);
      await tester.tap(find.text('Tops'));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pumpAndSettle();
      expect(find.text('01 / 01'), findsOneWidget);
      expect(find.text('White crew-neck T-shirt'), findsOneWidget);
      expect(tester.takeException(), isNull);
      tester.view.physicalSize = const Size(320, 640);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();
    });
  }
}
