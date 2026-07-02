import 'dart:convert';

import 'package:drift/drift.dart';

import 'app_database.dart';

List<String> _decodeStringList(String value) {
  final decoded = jsonDecode(value);
  if (decoded is! List) {
    return const [];
  }
  return decoded.whereType<String>().toList(growable: false);
}

String _encodeStringList(List<String> value) => jsonEncode(value);

class ClothingDraft {
  ClothingDraft({
    required this.id,
    required this.name,
    required this.category,
    required this.imagePathOriginal,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.subCategory,
    this.description,
    this.userNotes,
    this.primaryColors = const [],
    this.secondaryColors = const [],
    this.styleTags = const [],
    this.seasonTags = const [],
    this.occasionTags = const [],
    this.warmthLevel,
    this.formality,
    this.fit,
    this.materials = const [],
    this.pattern,
    this.imagePathCutout,
    this.thumbnailPath,
    this.classificationStatus = 'manual',
    this.classificationError,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String name;
  final String category;
  final String? subCategory;
  final String? description;
  final String? userNotes;
  final List<String> primaryColors;
  final List<String> secondaryColors;
  final List<String> styleTags;
  final List<String> seasonTags;
  final List<String> occasionTags;
  final int? warmthLevel;
  final int? formality;
  final String? fit;
  final List<String> materials;
  final String? pattern;
  final String imagePathOriginal;
  final String? imagePathCutout;
  final String? thumbnailPath;
  final String classificationStatus;
  final String? classificationError;
}

class ClothingSummary {
  const ClothingSummary({
    required this.id,
    required this.name,
    required this.category,
    required this.tags,
    required this.colors,
    required this.formality,
    this.notes,
  });

  final String id;
  final String name;
  final String category;
  final List<String> tags;
  final List<String> colors;
  final int? formality;
  final String? notes;

  Map<String, Object?> toJson() => {
    'id': id,
    'name': name,
    'category': category,
    'tags': tags,
    'colors': colors,
    'formality': formality,
    'notes': notes,
  };
}

class OutfitDraft {
  const OutfitDraft({
    required this.id,
    required this.title,
    required this.itemIds,
    required this.rationale,
    this.requestedStyle,
    this.userNote,
    this.warnings = const [],
    this.canvasLayoutJson,
    this.createdAt,
  });

  final String id;
  final DateTime? createdAt;
  final String title;
  final String? requestedStyle;
  final String? userNote;
  final List<String> itemIds;
  final String rationale;
  final List<String> warnings;
  final String? canvasLayoutJson;
}

class WardrobeRepository {
  WardrobeRepository(this._db);

  final AppDatabase _db;

  Stream<List<ClothingItem>> watchClothing() {
    return (_db.select(
      _db.clothingItems,
    )..orderBy([(table) => OrderingTerm.desc(table.createdAt)])).watch();
  }

  Future<List<ClothingItem>> listClothing() {
    return (_db.select(
      _db.clothingItems,
    )..orderBy([(table) => OrderingTerm.desc(table.createdAt)])).get();
  }

  Future<ClothingItem?> getClothing(String id) {
    return (_db.select(
      _db.clothingItems,
    )..where((item) => item.id.equals(id))).getSingleOrNull();
  }

  Future<List<ClothingItem>> getClothingDetails(List<String> ids) {
    return (_db.select(
      _db.clothingItems,
    )..where((item) => item.id.isIn(ids))).get();
  }

  Future<void> upsertClothing(ClothingDraft draft) {
    return _db
        .into(_db.clothingItems)
        .insertOnConflictUpdate(
          ClothingItemsCompanion.insert(
            id: draft.id,
            createdAt: draft.createdAt,
            updatedAt: draft.updatedAt,
            name: draft.name,
            category: draft.category,
            imagePathOriginal: draft.imagePathOriginal,
            primaryColors: _encodeStringList(draft.primaryColors),
            secondaryColors: _encodeStringList(draft.secondaryColors),
            styleTags: _encodeStringList(draft.styleTags),
            seasonTags: _encodeStringList(draft.seasonTags),
            occasionTags: _encodeStringList(draft.occasionTags),
            materials: _encodeStringList(draft.materials),
            classificationStatus: draft.classificationStatus,
            subCategory: Value(draft.subCategory),
            description: Value(draft.description),
            userNotes: Value(draft.userNotes),
            warmthLevel: Value(draft.warmthLevel),
            formality: Value(draft.formality),
            fit: Value(draft.fit),
            pattern: Value(draft.pattern),
            imagePathCutout: Value(draft.imagePathCutout),
            thumbnailPath: Value(draft.thumbnailPath),
            classificationError: Value(draft.classificationError),
          ),
        );
  }

  Future<void> deleteClothing(String id) {
    return (_db.delete(
      _db.clothingItems,
    )..where((item) => item.id.equals(id))).go();
  }

  Future<void> updateClothingNotes(String id, String? notes) {
    return (_db.update(
      _db.clothingItems,
    )..where((item) => item.id.equals(id))).write(
      ClothingItemsCompanion(
        updatedAt: Value(DateTime.now()),
        userNotes: Value(notes),
      ),
    );
  }

  Future<List<ClothingSummary>> wardrobeSummary({
    Map<String, Object?>? filters,
  }) async {
    final rows = await listClothing();
    return rows
        .map((item) {
          final colors = [
            ..._decodeStringList(item.primaryColors),
            ..._decodeStringList(item.secondaryColors),
          ];
          final tags = [
            ..._decodeStringList(item.styleTags),
            ..._decodeStringList(item.seasonTags),
            ..._decodeStringList(item.occasionTags),
          ];
          return ClothingSummary(
            id: item.id,
            name: item.name,
            category: item.category,
            tags: tags,
            colors: colors,
            formality: item.formality,
            notes: item.userNotes,
          );
        })
        .toList(growable: false);
  }

  Future<String> insertOutfit(OutfitDraft draft) async {
    await _db
        .into(_db.outfits)
        .insert(
          OutfitsCompanion.insert(
            id: draft.id,
            createdAt: draft.createdAt ?? DateTime.now(),
            title: draft.title,
            itemIds: _encodeStringList(draft.itemIds),
            rationale: draft.rationale,
            warnings: _encodeStringList(draft.warnings),
            requestedStyle: Value(draft.requestedStyle),
            userNote: Value(draft.userNote),
            canvasLayoutJson: Value(draft.canvasLayoutJson),
          ),
        );
    return draft.id;
  }

  Stream<List<Outfit>> watchOutfits() {
    return (_db.select(
      _db.outfits,
    )..orderBy([(table) => OrderingTerm.desc(table.createdAt)])).watch();
  }

  Future<Set<String>> existingItemIds() async {
    final ids =
        await (_db.selectOnly(_db.clothingItems)
              ..addColumns([_db.clothingItems.id]))
            .map((row) => row.read(_db.clothingItems.id)!)
            .get();
    return ids.toSet();
  }

  List<String> decodeListField(String value) => _decodeStringList(value);
}
