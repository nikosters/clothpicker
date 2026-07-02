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
  TextColumn get imagePathCutout => text().nullable()();
  TextColumn get thumbnailPath => text().nullable()();
  TextColumn get classificationStatus => text()();
  TextColumn get classificationError => text().nullable()();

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

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(tables: [ClothingItems, Outfits])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onUpgrade: (migrator, from, to) async {
        if (from < 2) {
          await migrator.addColumn(clothingItems, clothingItems.userNotes);
        }
      },
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File(p.join(directory.path, 'clothpicker.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
