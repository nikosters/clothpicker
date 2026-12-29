import 'package:clothpicker/main.dart';
import 'package:clothpicker/src/app_providers.dart';
import 'package:clothpicker/src/data/app_database.dart';
import 'package:clothpicker/src/data/wardrobe_repository.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../test_sqlite.dart';

void main() {
  testWidgets('wardrobe filters and add flow work at phone width', (
    tester,
  ) async {
    configureSqliteForTests();
    tester.view.physicalSize = const Size(390, 820);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    final repository = WardrobeRepository(db);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          codexTokensProvider.overrideWith((_) async => null),
        ],
        child: const ClothpickerApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Your first piece'), findsOneWidget);
    await tester.tap(find.text('Tops'));
    await tester.pumpAndSettle();
    expect(find.text('No matches'), findsOneWidget);
    await tester.tap(find.text('Clear filters'));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.add_box_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Add a fit photo'), findsOneWidget);
    await tester.tap(find.text('Add a fit photo'));
    await tester.pumpAndSettle();
    expect(find.text('Choose from gallery'), findsOneWidget);
    expect(find.text('Take a photo'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    await repository.upsertClothing(
      ClothingDraft(
        id: 'tee',
        name: 'Black tee',
        category: 'top',
        imagePathOriginal: '/missing.jpg',
        fit: 'Slim fit',
        fitPhotoPath: '/missing-fit.jpg',
        fitObservation: 'Room at the shoulders.\n\nLayer over a tee.',
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(GridView), findsOneWidget);
    await tester.tap(find.byType(Hero).first);
    await tester.pumpAndSettle();
    expect(find.text('Slim fit'), findsOneWidget);
    expect(find.text('How it fits'), findsOneWidget);
    expect(find.textContaining('Room at the shoulders.'), findsOneWidget);
    await tester.ensureVisible(find.text('Edit details and fit'));
    await tester.tap(find.text('Edit details and fit'));
    await tester.pumpAndSettle();
    expect(find.text('Replace fit photo'), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, 'Boxy');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect((await repository.getClothing('tee'))!.fit, 'Boxy');
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.style_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Suggest an outfit'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.bookmark_border_rounded));
    await tester.pumpAndSettle();
    expect(find.text('No saved outfits'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Continue with ChatGPT'), findsOneWidget);
    expect(find.text('Sign out'), findsNothing);
    await tester.scrollUntilVisible(
      find.text('Import clothing'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Import clothing'));
    await tester.pumpAndSettle();
    expect(find.text('Passphrase'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Restore encrypted backup'));
    await tester.tap(find.text('Restore encrypted backup'));
    await tester.pumpAndSettle();
    expect(find.text('Replace wardrobe?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    await db.close();
  });
}
