import 'package:clothpicker/src/data/app_database.dart';
import 'package:drift/drift.dart' show OrderingTerm;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite;

import '../../test_sqlite.dart';

void main() {
  setUpAll(configureSqliteForTests);

  test('schema version 2 migrates clothing and ordered outfit items', () async {
    final rawDatabase = sqlite.sqlite3.openInMemory();
    rawDatabase.execute('''
      CREATE TABLE clothing_items (
        id TEXT NOT NULL PRIMARY KEY,
        created_at INTEGER NOT NULL,
        updated_at INTEGER NOT NULL,
        name TEXT NOT NULL,
        category TEXT NOT NULL,
        sub_category TEXT,
        description TEXT,
        user_notes TEXT,
        primary_colors TEXT NOT NULL,
        secondary_colors TEXT NOT NULL,
        style_tags TEXT NOT NULL,
        season_tags TEXT NOT NULL,
        occasion_tags TEXT NOT NULL,
        warmth_level INTEGER,
        formality INTEGER,
        fit TEXT,
        materials TEXT NOT NULL,
        pattern TEXT,
        image_path_original TEXT NOT NULL,
        image_path_cutout TEXT,
        thumbnail_path TEXT,
        classification_status TEXT NOT NULL,
        classification_error TEXT
      )
    ''');
    rawDatabase.execute('''
      CREATE TABLE outfits (
        id TEXT NOT NULL PRIMARY KEY,
        created_at INTEGER NOT NULL,
        title TEXT NOT NULL,
        requested_style TEXT,
        user_note TEXT,
        item_ids TEXT NOT NULL,
        rationale TEXT NOT NULL,
        warnings TEXT NOT NULL,
        canvas_layout_json TEXT
      )
    ''');
    final now = DateTime(2026).millisecondsSinceEpoch ~/ 1000;
    rawDatabase.execute(
      'INSERT INTO clothing_items VALUES (?, ?, ?, ?, ?, NULL, NULL, ?, ?, ?, ?, ?, ?, NULL, NULL, NULL, ?, NULL, ?, NULL, NULL, ?, NULL)',
      [
        'item',
        now,
        now,
        'Shirt',
        'top',
        'note',
        '[]',
        '[]',
        '[]',
        '[]',
        '[]',
        '[]',
        '/tmp/item.jpg',
        'manual',
      ],
    );
    rawDatabase.execute(
      'INSERT INTO outfits VALUES (?, ?, ?, NULL, NULL, ?, ?, ?, NULL)',
      ['outfit', now, 'Set', '["second","first"]', 'Good', '[]'],
    );
    rawDatabase.execute('PRAGMA user_version = 2');

    final executor = NativeDatabase.opened(rawDatabase);
    final db = AppDatabase.forTesting(executor);
    addTearDown(db.close);
    final item = (await db.select(db.clothingItems).get()).single;
    expect(item.name, 'Shirt');
    expect(item.fitPhotoPath, isNull);
    expect(item.fitObservation, isNull);
    expect(item.availability, 'available');
    expect(item.backgroundRemovalStatus, 'queued');
    expect(item.backgroundRemovalAttempts, 0);
    final outfitItems = await (db.select(
      db.outfitItems,
    )..orderBy([(row) => OrderingTerm.asc(row.position)])).get();
    expect(outfitItems.map((row) => row.clothingId), ['second', 'first']);
  });
}
