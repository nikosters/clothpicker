import 'dart:convert';

import 'package:drift/drift.dart';

import 'app_database.dart';

List<String> _decodeStringList(String value) {
  Object? decoded;
  try {
    decoded = jsonDecode(value);
  } on FormatException {
    return const [];
  }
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
    this.fitPhotoPath,
    this.fitObservation,
    this.materials = const [],
    this.pattern,
    this.imagePathCutout,
    this.thumbnailPath,
    this.classificationStatus = 'manual',
    this.classificationError,
    this.backgroundRemovalStatus = 'notRequested',
    this.backgroundRemovalError,
    this.backgroundRemovalAttempts = 0,
    this.availability = 'available',
    this.archivedAt,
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
  final String? fitPhotoPath;
  final String? fitObservation;
  final List<String> materials;
  final String? pattern;
  final String imagePathOriginal;
  final String? imagePathCutout;
  final String? thumbnailPath;
  final String classificationStatus;
  final String? classificationError;
  final String backgroundRemovalStatus;
  final String? backgroundRemovalError;
  final int backgroundRemovalAttempts;
  final String availability;
  final DateTime? archivedAt;
}

enum ClothingSort { newest, oldest, name, category, recentlyUpdated }

class ClothingQuery {
  const ClothingQuery({
    this.search = '',
    this.category,
    this.color,
    this.season,
    this.availability,
    this.includeArchived = false,
    this.sort = ClothingSort.newest,
  });

  final String search;
  final String? category;
  final String? color;
  final String? season;
  final String? availability;
  final bool includeArchived;
  final ClothingSort sort;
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
    this.fit,
    this.fitObservation,
  });

  final String id;
  final String name;
  final String category;
  final List<String> tags;
  final List<String> colors;
  final int? formality;
  final String? notes;
  final String? fit;
  final String? fitObservation;

  Map<String, Object?> toJson() => {
    'id': id,
    'name': name,
    'category': category,
    'tags': tags,
    'colors': colors,
    'formality': formality,
    'notes': notes,
    'fit': fit,
    'fitObservation': fitObservation,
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

class OutfitFeedbackDraft {
  const OutfitFeedbackDraft({
    required this.id,
    required this.rating,
    required this.itemIds,
    this.reasons = const [],
    this.outfitId,
    this.createdAt,
  });

  final String id;
  final DateTime? createdAt;
  final int rating;
  final List<String> itemIds;
  final List<String> reasons;
  final String? outfitId;
}

class OutfitPlanDraft {
  const OutfitPlanDraft({
    required this.id,
    required this.plannedFor,
    required this.outfitId,
    this.note,
    this.weatherLocation,
    this.minTemperature,
    this.maxTemperature,
    this.weatherCode,
    this.createdAt,
  });

  final String id;
  final DateTime? createdAt;
  final DateTime plannedFor;
  final String outfitId;
  final String? note;
  final String? weatherLocation;
  final double? minTemperature;
  final double? maxTemperature;
  final int? weatherCode;
}

class PackingListDraft {
  const PackingListDraft({
    required this.id,
    required this.name,
    required this.startDate,
    required this.endDate,
    required this.climate,
    required this.occasions,
    required this.maxItems,
    required this.itemIds,
    this.createdAt,
  });

  final String id;
  final DateTime? createdAt;
  final String name;
  final DateTime startDate;
  final DateTime endDate;
  final String climate;
  final List<String> occasions;
  final int maxItems;
  final List<String> itemIds;
}

class WardrobeInsights {
  const WardrobeInsights({
    required this.totalItems,
    required this.unavailableItems,
    required this.totalWearEvents,
    required this.categoryCounts,
    required this.colorCounts,
    required this.neverWorn,
    required this.mostWorn,
  });

  final int totalItems;
  final int unavailableItems;
  final int totalWearEvents;
  final Map<String, int> categoryCounts;
  final Map<String, int> colorCounts;
  final List<ClothingItem> neverWorn;
  final List<MapEntry<ClothingItem, int>> mostWorn;
}

class WardrobeRepository {
  WardrobeRepository(this._db);

  final AppDatabase _db;

  Stream<List<ClothingItem>> watchClothing([
    ClothingQuery query = const ClothingQuery(),
  ]) {
    return (_db.select(_db.clothingItems)
          ..orderBy([(table) => OrderingTerm.desc(table.createdAt)]))
        .watch()
        .map((rows) => _applyClothingQuery(rows, query));
  }

  Future<List<ClothingItem>> listClothing([
    ClothingQuery query = const ClothingQuery(),
  ]) async {
    final rows = await (_db.select(
      _db.clothingItems,
    )..orderBy([(table) => OrderingTerm.desc(table.createdAt)])).get();
    return _applyClothingQuery(rows, query);
  }

  Stream<ClothingItem?> watchItem(String id) {
    return (_db.select(
      _db.clothingItems,
    )..where((item) => item.id.equals(id))).watchSingleOrNull();
  }

  Future<ClothingItem?> getClothing(String id) {
    return (_db.select(
      _db.clothingItems,
    )..where((item) => item.id.equals(id))).getSingleOrNull();
  }

  Future<List<ClothingItem>> getClothingDetails(List<String> ids) async {
    if (ids.isEmpty) {
      return const [];
    }
    final rows = await (_db.select(
      _db.clothingItems,
    )..where((item) => item.id.isIn(ids))).get();
    final byId = {for (final row in rows) row.id: row};
    return ids.map((id) => byId[id]).whereType<ClothingItem>().toList();
  }

  Future<void> upsertClothing(ClothingDraft draft) {
    return _db
        .into(_db.clothingItems)
        .insertOnConflictUpdate(_clothingValues(draft));
  }

  // A cutout can finish while the edit form or AI request is open.
  Future<void> updateClothingDetails(ClothingDraft draft) async {
    final values = _clothingValues(draft).copyWith(
      imagePathCutout: const Value.absent(),
      backgroundRemovalStatus: const Value.absent(),
      backgroundRemovalError: const Value.absent(),
      backgroundRemovalAttempts: const Value.absent(),
      availability: const Value.absent(),
      archivedAt: const Value.absent(),
    );
    final changed = await (_db.update(
      _db.clothingItems,
    )..where((row) => row.id.equals(draft.id))).write(values);
    if (changed == 0) throw StateError('This item was deleted.');
  }

  ClothingItemsCompanion _clothingValues(ClothingDraft draft) =>
      ClothingItemsCompanion.insert(
        id: draft.id,
        createdAt: draft.createdAt,
        updatedAt: draft.updatedAt,
        name: draft.name,
        category: canonicalClothingCategory(draft.category),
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
        fitPhotoPath: Value(draft.fitPhotoPath),
        fitObservation: Value(draft.fitObservation),
        pattern: Value(draft.pattern),
        imagePathCutout: Value(draft.imagePathCutout),
        thumbnailPath: Value(draft.thumbnailPath),
        classificationError: Value(draft.classificationError),
        backgroundRemovalStatus: Value(draft.backgroundRemovalStatus),
        backgroundRemovalError: Value(draft.backgroundRemovalError),
        backgroundRemovalAttempts: Value(draft.backgroundRemovalAttempts),
        availability: Value(draft.availability),
        archivedAt: Value(draft.archivedAt),
      );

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

  Future<void> prepareBackgroundRemovalQueue() async {
    await (_db.update(_db.clothingItems)
          ..where((item) => item.backgroundRemovalStatus.equals('processing')))
        .write(
          const ClothingItemsCompanion(
            backgroundRemovalStatus: Value('queued'),
          ),
        );
  }

  Stream<List<ClothingItem>> watchQueuedBackgroundRemovals() {
    return (_db.select(_db.clothingItems)
          ..where((item) => item.backgroundRemovalStatus.equals('queued'))
          ..orderBy([(item) => OrderingTerm.asc(item.createdAt)]))
        .watch();
  }

  Future<ClothingItem?> claimNextBackgroundRemoval() {
    return _db.transaction(() async {
      final item =
          await (_db.select(_db.clothingItems)
                ..where((item) => item.backgroundRemovalStatus.equals('queued'))
                ..orderBy([(item) => OrderingTerm.asc(item.createdAt)])
                ..limit(1))
              .getSingleOrNull();
      if (item == null) {
        return null;
      }
      await (_db.update(
        _db.clothingItems,
      )..where((row) => row.id.equals(item.id))).write(
        ClothingItemsCompanion(
          backgroundRemovalStatus: const Value('processing'),
          backgroundRemovalError: const Value(null),
          backgroundRemovalAttempts: Value(item.backgroundRemovalAttempts + 1),
        ),
      );
      return item;
    });
  }

  Future<int> completeBackgroundRemoval(String id, String cutoutPath) {
    return (_db.update(
      _db.clothingItems,
    )..where((item) => item.id.equals(id))).write(
      ClothingItemsCompanion(
        imagePathCutout: Value(cutoutPath),
        backgroundRemovalStatus: const Value('complete'),
        backgroundRemovalError: const Value(null),
      ),
    );
  }

  Future<void> failBackgroundRemoval(String id, Object error) {
    final message = error.toString();
    return (_db.update(
      _db.clothingItems,
    )..where((item) => item.id.equals(id))).write(
      ClothingItemsCompanion(
        backgroundRemovalStatus: const Value('failed'),
        backgroundRemovalError: Value(
          message.length > 500 ? '${message.substring(0, 500)}...' : message,
        ),
      ),
    );
  }

  Future<void> requeueBackgroundRemoval(String id) {
    return (_db.update(
      _db.clothingItems,
    )..where((item) => item.id.equals(id))).write(
      const ClothingItemsCompanion(
        backgroundRemovalStatus: Value('queued'),
        backgroundRemovalError: Value(null),
      ),
    );
  }

  Future<void> setClothingAvailability(String id, String availability) {
    return (_db.update(
      _db.clothingItems,
    )..where((item) => item.id.equals(id))).write(
      ClothingItemsCompanion(
        updatedAt: Value(DateTime.now()),
        availability: Value(availability),
      ),
    );
  }

  Future<void> setClothingArchived(String id, bool archived) {
    return (_db.update(
      _db.clothingItems,
    )..where((item) => item.id.equals(id))).write(
      ClothingItemsCompanion(
        updatedAt: Value(DateTime.now()),
        archivedAt: Value(archived ? DateTime.now() : null),
      ),
    );
  }

  Future<List<ClothingSummary>> wardrobeSummary() async {
    final rows = await listClothing(
      const ClothingQuery(availability: 'available'),
    );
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
            fit: item.fit,
            fitObservation: item.fitObservation,
          );
        })
        .toList(growable: false);
  }

  Future<String> insertOutfit(OutfitDraft draft) async {
    final now = draft.createdAt ?? DateTime.now();
    await _db.transaction(() async {
      await _db
          .into(_db.outfits)
          .insert(
            OutfitsCompanion.insert(
              id: draft.id,
              createdAt: now,
              title: draft.title,
              itemIds: _encodeStringList(draft.itemIds),
              rationale: draft.rationale,
              warnings: _encodeStringList(draft.warnings),
              requestedStyle: Value(draft.requestedStyle),
              userNote: Value(draft.userNote),
              canvasLayoutJson: Value(draft.canvasLayoutJson),
              updatedAt: Value(now),
            ),
          );
      await _db.batch((batch) {
        for (var index = 0; index < draft.itemIds.length; index++) {
          batch.insert(
            _db.outfitItems,
            OutfitItemsCompanion.insert(
              outfitId: draft.id,
              clothingId: draft.itemIds[index],
              position: index,
            ),
          );
        }
      });
    });
    return draft.id;
  }

  Stream<List<Outfit>> watchOutfits() {
    return (_db.select(
      _db.outfits,
    )..orderBy([(table) => OrderingTerm.desc(table.createdAt)])).watch();
  }

  Future<List<Outfit>> listOutfits() {
    return (_db.select(
      _db.outfits,
    )..orderBy([(table) => OrderingTerm.desc(table.createdAt)])).get();
  }

  Future<Outfit?> getOutfit(String id) {
    return (_db.select(
      _db.outfits,
    )..where((outfit) => outfit.id.equals(id))).getSingleOrNull();
  }

  Future<List<String>> outfitItemIds(String outfitId) async {
    final rows =
        await (_db.select(_db.outfitItems)
              ..where((item) => item.outfitId.equals(outfitId))
              ..orderBy([(item) => OrderingTerm.asc(item.position)]))
            .get();
    if (rows.isNotEmpty) {
      return rows.map((row) => row.clothingId).toList(growable: false);
    }
    final outfit = await getOutfit(outfitId);
    return outfit == null ? const [] : _decodeStringList(outfit.itemIds);
  }

  Future<List<ClothingItem>> getOutfitClothing(String outfitId) async {
    return getClothingDetails(await outfitItemIds(outfitId));
  }

  Future<void> updateOutfit({required String id, String? title}) {
    return (_db.update(
      _db.outfits,
    )..where((outfit) => outfit.id.equals(id))).write(
      OutfitsCompanion(
        updatedAt: Value(DateTime.now()),
        title: title == null ? const Value.absent() : Value(title.trim()),
      ),
    );
  }

  Future<void> deleteOutfit(String id) async {
    await _db.transaction(() async {
      await (_db.delete(
        _db.outfitPlans,
      )..where((plan) => plan.outfitId.equals(id))).go();
      await (_db.delete(
        _db.outfitItems,
      )..where((item) => item.outfitId.equals(id))).go();
      await (_db.delete(
        _db.outfits,
      )..where((outfit) => outfit.id.equals(id))).go();
    });
  }

  Future<void> recordClothingWear({
    required String id,
    required String clothingId,
    DateTime? wornAt,
    String? note,
  }) {
    return _db
        .into(_db.wearEvents)
        .insert(
          WearEventsCompanion.insert(
            id: id,
            wornAt: wornAt ?? DateTime.now(),
            clothingId: Value(clothingId),
            note: Value(note),
          ),
        );
  }

  Future<void> recordOutfitWear({
    required String id,
    required String outfitId,
    DateTime? wornAt,
    String? note,
  }) {
    return _db
        .into(_db.wearEvents)
        .insert(
          WearEventsCompanion.insert(
            id: id,
            wornAt: wornAt ?? DateTime.now(),
            outfitId: Value(outfitId),
            note: Value(note),
          ),
        );
  }

  Stream<List<WearEvent>> watchWearEvents() {
    return (_db.select(
      _db.wearEvents,
    )..orderBy([(event) => OrderingTerm.desc(event.wornAt)])).watch();
  }

  Future<void> insertFeedback(OutfitFeedbackDraft draft) {
    return _db
        .into(_db.outfitFeedbackEntries)
        .insert(
          OutfitFeedbackEntriesCompanion.insert(
            id: draft.id,
            createdAt: draft.createdAt ?? DateTime.now(),
            rating: draft.rating.clamp(-1, 1),
            itemIds: _encodeStringList(draft.itemIds),
            reasons: _encodeStringList(draft.reasons),
            outfitId: Value(draft.outfitId),
          ),
        );
  }

  Future<Map<String, Object?>> feedbackSummary() async {
    final rows =
        await (_db.select(_db.outfitFeedbackEntries)
              ..orderBy([(row) => OrderingTerm.desc(row.createdAt)])
              ..limit(30))
            .get();
    final reasonCounts = <String, int>{};
    for (final row in rows) {
      for (final reason in _decodeStringList(row.reasons)) {
        reasonCounts.update(reason, (value) => value + 1, ifAbsent: () => 1);
      }
    }
    return {
      'liked': rows.where((row) => row.rating > 0).length,
      'disliked': rows.where((row) => row.rating < 0).length,
      'common_reasons':
          (reasonCounts.entries.toList()
                ..sort((a, b) => b.value.compareTo(a.value)))
              .map((entry) => {'reason': entry.key, 'count': entry.value})
              .toList(growable: false),
    };
  }

  Future<void> insertPlan(OutfitPlanDraft draft) {
    return _db
        .into(_db.outfitPlans)
        .insert(
          OutfitPlansCompanion.insert(
            id: draft.id,
            createdAt: draft.createdAt ?? DateTime.now(),
            plannedFor: draft.plannedFor,
            outfitId: draft.outfitId,
            note: Value(draft.note),
            weatherLocation: Value(draft.weatherLocation),
            minTemperature: Value(draft.minTemperature),
            maxTemperature: Value(draft.maxTemperature),
            weatherCode: Value(draft.weatherCode),
          ),
        );
  }

  Stream<List<OutfitPlan>> watchPlans() {
    return (_db.select(
      _db.outfitPlans,
    )..orderBy([(plan) => OrderingTerm.asc(plan.plannedFor)])).watch();
  }

  Future<void> deletePlan(String id) {
    return (_db.delete(
      _db.outfitPlans,
    )..where((plan) => plan.id.equals(id))).go();
  }

  Future<void> insertPackingList(PackingListDraft draft) {
    return _db
        .into(_db.packingLists)
        .insert(
          PackingListsCompanion.insert(
            id: draft.id,
            createdAt: draft.createdAt ?? DateTime.now(),
            name: draft.name,
            startDate: draft.startDate,
            endDate: draft.endDate,
            climate: draft.climate,
            occasions: _encodeStringList(draft.occasions),
            maxItems: draft.maxItems,
            itemIds: _encodeStringList(draft.itemIds),
          ),
        );
  }

  Stream<List<PackingList>> watchPackingLists() {
    return (_db.select(
      _db.packingLists,
    )..orderBy([(list) => OrderingTerm.desc(list.createdAt)])).watch();
  }

  Future<void> deletePackingList(String id) {
    return (_db.delete(
      _db.packingLists,
    )..where((list) => list.id.equals(id))).go();
  }

  Future<void> setSetting(String key, String value) {
    return _db
        .into(_db.appSettingsEntries)
        .insertOnConflictUpdate(
          AppSettingsEntriesCompanion.insert(
            key: key,
            value: value,
            updatedAt: DateTime.now(),
          ),
        );
  }

  Future<String?> getSetting(String key) async {
    final row = await (_db.select(
      _db.appSettingsEntries,
    )..where((entry) => entry.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  Future<WardrobeInsights> insights() async {
    final clothing = await listClothing();
    final outfits = await listOutfits();
    final events = await _db.select(_db.wearEvents).get();
    final wearCounts = <String, int>{};
    for (final event in events) {
      final clothingId = event.clothingId;
      if (clothingId != null) {
        wearCounts.update(clothingId, (count) => count + 1, ifAbsent: () => 1);
      }
      final outfitId = event.outfitId;
      if (outfitId != null) {
        final outfit = outfits.where((row) => row.id == outfitId).firstOrNull;
        if (outfit != null) {
          for (final id in _decodeStringList(outfit.itemIds)) {
            wearCounts.update(id, (count) => count + 1, ifAbsent: () => 1);
          }
        }
      }
    }
    final categoryCounts = <String, int>{};
    final colorCounts = <String, int>{};
    for (final item in clothing) {
      categoryCounts.update(
        item.category,
        (count) => count + 1,
        ifAbsent: () => 1,
      );
      for (final color in _decodeStringList(item.primaryColors)) {
        colorCounts.update(color, (count) => count + 1, ifAbsent: () => 1);
      }
    }
    final mostWorn =
        clothing
            .where((item) => (wearCounts[item.id] ?? 0) > 0)
            .map((item) => MapEntry(item, wearCounts[item.id]!))
            .toList()
          ..sort((a, b) => b.value.compareTo(a.value));
    return WardrobeInsights(
      totalItems: clothing.length,
      unavailableItems: clothing
          .where((item) => item.availability != 'available')
          .length,
      totalWearEvents: events.length,
      categoryCounts: categoryCounts,
      colorCounts: colorCounts,
      neverWorn: clothing
          .where((item) => !wearCounts.containsKey(item.id))
          .toList(growable: false),
      mostWorn: mostWorn.take(10).toList(growable: false),
    );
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

  List<ClothingItem> _applyClothingQuery(
    List<ClothingItem> rows,
    ClothingQuery query,
  ) {
    final search = query.search.trim().toLowerCase();
    final filtered = rows.where((item) {
      if (!query.includeArchived && item.archivedAt != null) {
        return false;
      }
      if (query.category != null &&
          canonicalClothingCategory(item.category) !=
              canonicalClothingCategory(query.category!)) {
        return false;
      }
      if (query.availability != null &&
          item.availability != query.availability) {
        return false;
      }
      if (query.color != null &&
          ![
            ..._decodeStringList(item.primaryColors),
            ..._decodeStringList(item.secondaryColors),
          ].any(
            (value) => value.toLowerCase() == query.color!.trim().toLowerCase(),
          )) {
        return false;
      }
      if (query.season != null &&
          !_decodeStringList(item.seasonTags).any(
            (value) =>
                value.toLowerCase() == query.season!.trim().toLowerCase(),
          )) {
        return false;
      }
      if (search.isNotEmpty) {
        final haystack = [
          item.name,
          item.category,
          item.subCategory ?? '',
          item.description ?? '',
          item.userNotes ?? '',
          item.fit ?? '',
          item.fitObservation ?? '',
          item.primaryColors,
          item.styleTags,
          item.materials,
        ].join(' ').toLowerCase();
        if (!haystack.contains(search)) {
          return false;
        }
      }
      return true;
    }).toList();
    switch (query.sort) {
      case ClothingSort.newest:
        filtered.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      case ClothingSort.oldest:
        filtered.sort((a, b) => a.createdAt.compareTo(b.createdAt));
      case ClothingSort.name:
        filtered.sort(
          (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
        );
      case ClothingSort.category:
        filtered.sort(
          (a, b) =>
              a.category.toLowerCase().compareTo(b.category.toLowerCase()),
        );
      case ClothingSort.recentlyUpdated:
        filtered.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    }
    return filtered;
  }
}

String canonicalClothingCategory(String value) {
  return switch (value.trim().toLowerCase()) {
    'top' ||
    'tops' ||
    'shirt' ||
    'shirts' ||
    'sweater' ||
    'sweaters' ||
    'sweatshirt' ||
    'sweatshirts' ||
    'hoodie' ||
    'hoodies' ||
    'blouse' ||
    'blouses' ||
    't-shirt' ||
    't-shirts' ||
    'tshirt' ||
    'tshirts' => 'top',
    'bottom' ||
    'bottoms' ||
    'pants' ||
    'trousers' ||
    'jeans' ||
    'shorts' ||
    'legging' ||
    'leggings' ||
    'skirt' ||
    'skirts' => 'bottom',
    'dress' || 'dresses' || 'jumpsuit' || 'jumpsuits' => 'dress',
    'outerwear' ||
    'coat' ||
    'coats' ||
    'jacket' ||
    'jackets' ||
    'blazer' ||
    'blazers' => 'outerwear',
    'shoe' ||
    'shoes' ||
    'footwear' ||
    'sneaker' ||
    'sneakers' ||
    'boot' ||
    'boots' ||
    'sandal' ||
    'sandals' => 'shoes',
    'accessory' ||
    'accessories' ||
    'bag' ||
    'bags' ||
    'handbag' ||
    'handbags' ||
    'belt' ||
    'belts' ||
    'hat' ||
    'hats' ||
    'jewelry' ||
    'jewellery' ||
    'scarf' ||
    'scarves' ||
    'watch' ||
    'watches' ||
    'glasses' ||
    'sunglasses' => 'accessory',
    'other' => 'other',
    _ => 'other',
  };
}
