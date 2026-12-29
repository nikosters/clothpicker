import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class ClothingItems extends Table {
  TextColumn get id => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  TextColumn get name => text()();
  TextColumn get category => text()();
  TextColumn get subCategory => text().nullable()();
  TextColumn get description => text().nullable()();
  TextColumn get userNotes => text().nullable()();
  TextColumn get primaryColors => text()();
  TextColumn get secondaryColors => text()();
  TextColumn get styleTags => text()();
  TextColumn get seasonTags => text()();
  TextColumn get occasionTags => text()();
  IntColumn get warmthLevel => integer().nullable()();
  IntColumn get formality => integer().nullable()();
  TextColumn get fit => text().nullable()();
  TextColumn get materials => text()();
  TextColumn get pattern => text().nullable()();
  TextColumn get imagePathOriginal => text()();
  TextColumn get fitPhotoPath => text().nullable()();
  TextColumn get fitObservation => text().nullable()();
  TextColumn get imagePathCutout => text().nullable()();
  TextColumn get thumbnailPath => text().nullable()();
  TextColumn get classificationStatus => text()();
  TextColumn get classificationError => text().nullable()();
  TextColumn get backgroundRemovalStatus =>
      text().withDefault(const Constant('notRequested'))();
  TextColumn get backgroundRemovalError => text().nullable()();
  IntColumn get backgroundRemovalAttempts =>
      integer().withDefault(const Constant(0))();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();
  TextColumn get availability =>
      text().withDefault(const Constant('available'))();
  DateTimeColumn get archivedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Outfits extends Table {
  TextColumn get id => text()();
  DateTimeColumn get createdAt => dateTime()();
  TextColumn get title => text()();
  TextColumn get requestedStyle => text().nullable()();
  TextColumn get userNote => text().nullable()();
  TextColumn get itemIds => text()();
  TextColumn get rationale => text()();
  TextColumn get warnings => text()();
  TextColumn get canvasLayoutJson => text().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class OutfitItems extends Table {
  TextColumn get outfitId => text()();
  TextColumn get clothingId => text()();
  IntColumn get position => integer()();

  @override
  Set<Column<Object>> get primaryKey => {outfitId, position};
}

class WearEvents extends Table {
  TextColumn get id => text()();
  DateTimeColumn get wornAt => dateTime()();
  TextColumn get outfitId => text().nullable()();
  TextColumn get clothingId => text().nullable()();
  TextColumn get note => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class OutfitFeedbackEntries extends Table {
  TextColumn get id => text()();
  DateTimeColumn get createdAt => dateTime()();
  IntColumn get rating => integer()();
  TextColumn get itemIds => text()();
  TextColumn get reasons => text()();
  TextColumn get outfitId => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class OutfitPlans extends Table {
  TextColumn get id => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get plannedFor => dateTime()();
  TextColumn get outfitId => text()();
  TextColumn get note => text().nullable()();
  TextColumn get weatherLocation => text().nullable()();
  RealColumn get minTemperature => real().nullable()();
  RealColumn get maxTemperature => real().nullable()();
  IntColumn get weatherCode => integer().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class PackingLists extends Table {
  TextColumn get id => text()();
  DateTimeColumn get createdAt => dateTime()();
  TextColumn get name => text()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime()();
  TextColumn get climate => text()();
  TextColumn get occasions => text()();
  IntColumn get maxItems => integer()();
  TextColumn get itemIds => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class AppSettingsEntries extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

@DriftDatabase(
  tables: [
    ClothingItems,
    Outfits,
    OutfitItems,
    WearEvents,
    OutfitFeedbackEntries,
    OutfitPlans,
    PackingLists,
    AppSettingsEntries,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 8;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onUpgrade: (migrator, from, to) async {
        if (from < 2) {
          await migrator.addColumn(clothingItems, clothingItems.userNotes);
        }
        if (from < 3) {
          await migrator.addColumn(clothingItems, clothingItems.isFavorite);
          await migrator.addColumn(clothingItems, clothingItems.archivedAt);
        }
        if (from < 4) {
          await migrator.addColumn(outfits, outfits.updatedAt);
          await migrator.addColumn(outfits, outfits.isFavorite);
          await migrator.createTable(outfitItems);
          await _copyLegacyOutfitItems();
        }
        if (from < 5) {
          await migrator.addColumn(clothingItems, clothingItems.availability);
          await migrator.createTable(wearEvents);
        }
        if (from < 6) {
          await migrator.createTable(outfitFeedbackEntries);
          await migrator.createTable(outfitPlans);
          await migrator.createTable(packingLists);
          await migrator.createTable(appSettingsEntries);
        }
        if (from < 7) {
          await migrator.addColumn(
            clothingItems,
            clothingItems.backgroundRemovalStatus,
          );
          await migrator.addColumn(
            clothingItems,
            clothingItems.backgroundRemovalError,
          );
          await migrator.addColumn(
            clothingItems,
            clothingItems.backgroundRemovalAttempts,
          );
          await customStatement(
            "UPDATE clothing_items SET background_removal_status = "
            "CASE WHEN image_path_cutout IS NULL THEN 'queued' "
            "ELSE 'complete' END",
          );
        }
        if (from < 8) {
          await migrator.addColumn(clothingItems, clothingItems.fitPhotoPath);
          await migrator.addColumn(clothingItems, clothingItems.fitObservation);
        }
      },
      beforeOpen: (details) async {
        await customStatement(
          'CREATE INDEX IF NOT EXISTS clothing_category_idx '
          'ON clothing_items(category)',
        );
        await customStatement(
          'CREATE INDEX IF NOT EXISTS clothing_availability_idx '
          'ON clothing_items(availability)',
        );
        await customStatement(
          'CREATE INDEX IF NOT EXISTS clothing_background_removal_idx '
          'ON clothing_items(background_removal_status, created_at)',
        );
        await customStatement(
          'CREATE INDEX IF NOT EXISTS wear_events_date_idx '
          'ON wear_events(worn_at)',
        );
        await customStatement(
          'CREATE INDEX IF NOT EXISTS outfit_plans_date_idx '
          'ON outfit_plans(planned_for)',
        );
      },
    );
  }

  Future<void> _copyLegacyOutfitItems() async {
    final rows = await customSelect('SELECT id, item_ids FROM outfits').get();
    await batch((batch) {
      for (final row in rows) {
        final outfitId = row.read<String>('id');
        final rawItemIds = row.read<String>('item_ids');
        Object? decoded;
        try {
          decoded = jsonDecode(rawItemIds);
        } on FormatException {
          continue;
        }
        if (decoded is! List) {
          continue;
        }
        final ids = decoded.whereType<String>().toList(growable: false);
        for (var index = 0; index < ids.length; index++) {
          batch.insert(
            outfitItems,
            OutfitItemsCompanion.insert(
              outfitId: outfitId,
              clothingId: ids[index],
              position: index,
            ),
            mode: InsertMode.insertOrIgnore,
          );
        }
      }
    });
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File(p.join(directory.path, 'clothpicker.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
