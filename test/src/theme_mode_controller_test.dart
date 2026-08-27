import 'package:clothpicker/src/app_providers.dart';
import 'package:clothpicker/src/data/app_database.dart';
import 'package:clothpicker/src/data/wardrobe_repository.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../test_sqlite.dart';

void main() {
  late AppDatabase database;
  late WardrobeRepository repository;

  setUp(() {
    configureSqliteForTests();
    database = AppDatabase.forTesting(NativeDatabase.memory());
    repository = WardrobeRepository(database);
  });

  tearDown(() => database.close());

  test(
    'appearance defaults to system and persists an explicit choice',
    () async {
      final controller = ThemeModeController(repository);
      addTearDown(controller.dispose);

      expect(controller.state, ThemeMode.system);
      await controller.load();
      expect(controller.state, ThemeMode.system);

      await controller.setMode(ThemeMode.dark);
      expect(controller.state, ThemeMode.dark);
      expect(await repository.getSetting(themeModeSettingKey), 'dark');

      final restoredController = ThemeModeController(repository);
      addTearDown(restoredController.dispose);
      await restoredController.load();
      expect(restoredController.state, ThemeMode.dark);
    },
  );

  test('unknown stored appearance falls back to system', () async {
    await repository.setSetting(themeModeSettingKey, 'sepia');
    final controller = ThemeModeController(repository);
    addTearDown(controller.dispose);

    await controller.load();

    expect(controller.state, ThemeMode.system);
  });
}
