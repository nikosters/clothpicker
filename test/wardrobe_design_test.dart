import 'package:clothpicker/main.dart';
import 'package:clothpicker/src/app_providers.dart';
import 'package:clothpicker/src/data/app_database.dart';
import 'package:clothpicker/src/data/wardrobe_repository.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'test_sqlite.dart';

void main() {
  configureSqliteForTests();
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
      expect(find.byType(Hero), findsNWidgets(2));
      expect(find.bySemanticsLabel('Black trousers'), findsOneWidget);
      final context = tester.element(find.text('All'));
      final background = Theme.of(context).colorScheme.surface;
      final foreground = DefaultTextStyle.of(context).style.color!;
      final light = brightness == Brightness.light;
      expect(
        ((light ? background : foreground).computeLuminance() + .05) /
            ((light ? foreground : background).computeLuminance() + .05),
        greaterThanOrEqualTo(4.5),
      );
      await tester.tap(find.text('Tops'));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pumpAndSettle();
      expect(find.byType(Hero), findsOneWidget);
      expect(find.bySemanticsLabel('White crew-neck T-shirt'), findsOneWidget);
      expect(find.bySemanticsLabel('Black trousers'), findsNothing);
      expect(tester.takeException(), isNull);
      tester.view.physicalSize = const Size(320, 640);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();
    });
  }
}
