// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ClothingItemsTable extends ClothingItems
    with TableInfo<$ClothingItemsTable, ClothingItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClothingItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subCategoryMeta = const VerificationMeta(
    'subCategory',
  );
  @override
  late final GeneratedColumn<String> subCategory = GeneratedColumn<String>(
    'sub_category',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _userNotesMeta = const VerificationMeta(
    'userNotes',
  );
  @override
  late final GeneratedColumn<String> userNotes = GeneratedColumn<String>(
    'user_notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _primaryColorsMeta = const VerificationMeta(
    'primaryColors',
  );
  @override
  late final GeneratedColumn<String> primaryColors = GeneratedColumn<String>(
    'primary_colors',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _secondaryColorsMeta = const VerificationMeta(
    'secondaryColors',
  );
  @override
  late final GeneratedColumn<String> secondaryColors = GeneratedColumn<String>(
    'secondary_colors',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _styleTagsMeta = const VerificationMeta(
    'styleTags',
  );
  @override
  late final GeneratedColumn<String> styleTags = GeneratedColumn<String>(
    'style_tags',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seasonTagsMeta = const VerificationMeta(
    'seasonTags',
  );
  @override
  late final GeneratedColumn<String> seasonTags = GeneratedColumn<String>(
    'season_tags',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _occasionTagsMeta = const VerificationMeta(
    'occasionTags',
  );
  @override
  late final GeneratedColumn<String> occasionTags = GeneratedColumn<String>(
    'occasion_tags',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _warmthLevelMeta = const VerificationMeta(
    'warmthLevel',
  );
  @override
  late final GeneratedColumn<int> warmthLevel = GeneratedColumn<int>(
    'warmth_level',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _formalityMeta = const VerificationMeta(
    'formality',
  );
  @override
  late final GeneratedColumn<int> formality = GeneratedColumn<int>(
    'formality',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fitMeta = const VerificationMeta('fit');
  @override
  late final GeneratedColumn<String> fit = GeneratedColumn<String>(
    'fit',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _materialsMeta = const VerificationMeta(
    'materials',
  );
  @override
  late final GeneratedColumn<String> materials = GeneratedColumn<String>(
    'materials',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _patternMeta = const VerificationMeta(
    'pattern',
  );
  @override
  late final GeneratedColumn<String> pattern = GeneratedColumn<String>(
    'pattern',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imagePathOriginalMeta = const VerificationMeta(
    'imagePathOriginal',
  );
  @override
  late final GeneratedColumn<String> imagePathOriginal =
      GeneratedColumn<String>(
        'image_path_original',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _fitPhotoPathMeta = const VerificationMeta(
    'fitPhotoPath',
  );
  @override
  late final GeneratedColumn<String> fitPhotoPath = GeneratedColumn<String>(
    'fit_photo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fitObservationMeta = const VerificationMeta(
    'fitObservation',
  );
  @override
  late final GeneratedColumn<String> fitObservation = GeneratedColumn<String>(
    'fit_observation',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imagePathCutoutMeta = const VerificationMeta(
    'imagePathCutout',
  );
  @override
  late final GeneratedColumn<String> imagePathCutout = GeneratedColumn<String>(
    'image_path_cutout',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _thumbnailPathMeta = const VerificationMeta(
    'thumbnailPath',
  );
  @override
  late final GeneratedColumn<String> thumbnailPath = GeneratedColumn<String>(
    'thumbnail_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _classificationStatusMeta =
      const VerificationMeta('classificationStatus');
  @override
  late final GeneratedColumn<String> classificationStatus =
      GeneratedColumn<String>(
        'classification_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _classificationErrorMeta =
      const VerificationMeta('classificationError');
  @override
  late final GeneratedColumn<String> classificationError =
      GeneratedColumn<String>(
        'classification_error',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _backgroundRemovalStatusMeta =
      const VerificationMeta('backgroundRemovalStatus');
  @override
  late final GeneratedColumn<String> backgroundRemovalStatus =
      GeneratedColumn<String>(
        'background_removal_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('notRequested'),
      );
  static const VerificationMeta _backgroundRemovalErrorMeta =
      const VerificationMeta('backgroundRemovalError');
  @override
  late final GeneratedColumn<String> backgroundRemovalError =
      GeneratedColumn<String>(
        'background_removal_error',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _backgroundRemovalAttemptsMeta =
      const VerificationMeta('backgroundRemovalAttempts');
  @override
  late final GeneratedColumn<int> backgroundRemovalAttempts =
      GeneratedColumn<int>(
        'background_removal_attempts',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _isFavoriteMeta = const VerificationMeta(
    'isFavorite',
  );
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
    'is_favorite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_favorite" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _availabilityMeta = const VerificationMeta(
    'availability',
  );
  @override
  late final GeneratedColumn<String> availability = GeneratedColumn<String>(
    'availability',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('available'),
  );
  static const VerificationMeta _archivedAtMeta = const VerificationMeta(
    'archivedAt',
  );
  @override
  late final GeneratedColumn<DateTime> archivedAt = GeneratedColumn<DateTime>(
    'archived_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    name,
    category,
    subCategory,
    description,
    userNotes,
    primaryColors,
    secondaryColors,
    styleTags,
    seasonTags,
    occasionTags,
    warmthLevel,
    formality,
    fit,
    materials,
    pattern,
    imagePathOriginal,
    fitPhotoPath,
    fitObservation,
    imagePathCutout,
    thumbnailPath,
    classificationStatus,
    classificationError,
    backgroundRemovalStatus,
    backgroundRemovalError,
    backgroundRemovalAttempts,
    isFavorite,
    availability,
    archivedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clothing_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<ClothingItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('sub_category')) {
      context.handle(
        _subCategoryMeta,
        subCategory.isAcceptableOrUnknown(
          data['sub_category']!,
          _subCategoryMeta,
        ),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('user_notes')) {
      context.handle(
        _userNotesMeta,
        userNotes.isAcceptableOrUnknown(data['user_notes']!, _userNotesMeta),
      );
    }
    if (data.containsKey('primary_colors')) {
      context.handle(
        _primaryColorsMeta,
        primaryColors.isAcceptableOrUnknown(
          data['primary_colors']!,
          _primaryColorsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_primaryColorsMeta);
    }
    if (data.containsKey('secondary_colors')) {
      context.handle(
        _secondaryColorsMeta,
        secondaryColors.isAcceptableOrUnknown(
          data['secondary_colors']!,
          _secondaryColorsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_secondaryColorsMeta);
    }
    if (data.containsKey('style_tags')) {
      context.handle(
        _styleTagsMeta,
        styleTags.isAcceptableOrUnknown(data['style_tags']!, _styleTagsMeta),
      );
    } else if (isInserting) {
      context.missing(_styleTagsMeta);
    }
    if (data.containsKey('season_tags')) {
      context.handle(
        _seasonTagsMeta,
        seasonTags.isAcceptableOrUnknown(data['season_tags']!, _seasonTagsMeta),
      );
    } else if (isInserting) {
      context.missing(_seasonTagsMeta);
    }
    if (data.containsKey('occasion_tags')) {
      context.handle(
        _occasionTagsMeta,
        occasionTags.isAcceptableOrUnknown(
          data['occasion_tags']!,
          _occasionTagsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_occasionTagsMeta);
    }
    if (data.containsKey('warmth_level')) {
      context.handle(
        _warmthLevelMeta,
        warmthLevel.isAcceptableOrUnknown(
          data['warmth_level']!,
          _warmthLevelMeta,
        ),
      );
    }
    if (data.containsKey('formality')) {
      context.handle(
        _formalityMeta,
        formality.isAcceptableOrUnknown(data['formality']!, _formalityMeta),
      );
    }
    if (data.containsKey('fit')) {
      context.handle(
        _fitMeta,
        fit.isAcceptableOrUnknown(data['fit']!, _fitMeta),
      );
    }
    if (data.containsKey('materials')) {
      context.handle(
        _materialsMeta,
        materials.isAcceptableOrUnknown(data['materials']!, _materialsMeta),
      );
    } else if (isInserting) {
      context.missing(_materialsMeta);
    }
    if (data.containsKey('pattern')) {
      context.handle(
        _patternMeta,
        pattern.isAcceptableOrUnknown(data['pattern']!, _patternMeta),
      );
    }
    if (data.containsKey('image_path_original')) {
      context.handle(
        _imagePathOriginalMeta,
        imagePathOriginal.isAcceptableOrUnknown(
          data['image_path_original']!,
          _imagePathOriginalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_imagePathOriginalMeta);
    }
    if (data.containsKey('fit_photo_path')) {
      context.handle(
        _fitPhotoPathMeta,
        fitPhotoPath.isAcceptableOrUnknown(
          data['fit_photo_path']!,
          _fitPhotoPathMeta,
        ),
      );
    }
    if (data.containsKey('fit_observation')) {
      context.handle(
        _fitObservationMeta,
        fitObservation.isAcceptableOrUnknown(
          data['fit_observation']!,
          _fitObservationMeta,
        ),
      );
    }
    if (data.containsKey('image_path_cutout')) {
      context.handle(
        _imagePathCutoutMeta,
        imagePathCutout.isAcceptableOrUnknown(
          data['image_path_cutout']!,
          _imagePathCutoutMeta,
        ),
      );
    }
    if (data.containsKey('thumbnail_path')) {
      context.handle(
        _thumbnailPathMeta,
        thumbnailPath.isAcceptableOrUnknown(
          data['thumbnail_path']!,
          _thumbnailPathMeta,
        ),
      );
    }
    if (data.containsKey('classification_status')) {
      context.handle(
        _classificationStatusMeta,
        classificationStatus.isAcceptableOrUnknown(
          data['classification_status']!,
          _classificationStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_classificationStatusMeta);
    }
    if (data.containsKey('classification_error')) {
      context.handle(
        _classificationErrorMeta,
        classificationError.isAcceptableOrUnknown(
          data['classification_error']!,
          _classificationErrorMeta,
        ),
      );
    }
    if (data.containsKey('background_removal_status')) {
      context.handle(
        _backgroundRemovalStatusMeta,
        backgroundRemovalStatus.isAcceptableOrUnknown(
          data['background_removal_status']!,
          _backgroundRemovalStatusMeta,
        ),
      );
    }
    if (data.containsKey('background_removal_error')) {
      context.handle(
        _backgroundRemovalErrorMeta,
        backgroundRemovalError.isAcceptableOrUnknown(
          data['background_removal_error']!,
          _backgroundRemovalErrorMeta,
        ),
      );
    }
    if (data.containsKey('background_removal_attempts')) {
      context.handle(
        _backgroundRemovalAttemptsMeta,
        backgroundRemovalAttempts.isAcceptableOrUnknown(
          data['background_removal_attempts']!,
          _backgroundRemovalAttemptsMeta,
        ),
      );
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
        _isFavoriteMeta,
        isFavorite.isAcceptableOrUnknown(data['is_favorite']!, _isFavoriteMeta),
      );
    }
    if (data.containsKey('availability')) {
      context.handle(
        _availabilityMeta,
        availability.isAcceptableOrUnknown(
          data['availability']!,
          _availabilityMeta,
        ),
      );
    }
    if (data.containsKey('archived_at')) {
      context.handle(
        _archivedAtMeta,
        archivedAt.isAcceptableOrUnknown(data['archived_at']!, _archivedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClothingItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClothingItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      subCategory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sub_category'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      userNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_notes'],
      ),
      primaryColors: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}primary_colors'],
      )!,
      secondaryColors: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}secondary_colors'],
      )!,
      styleTags: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}style_tags'],
      )!,
      seasonTags: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}season_tags'],
      )!,
      occasionTags: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}occasion_tags'],
      )!,
      warmthLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}warmth_level'],
      ),
      formality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}formality'],
      ),
      fit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fit'],
      ),
      materials: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}materials'],
      )!,
      pattern: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pattern'],
      ),
      imagePathOriginal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path_original'],
      )!,
      fitPhotoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fit_photo_path'],
      ),
      fitObservation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fit_observation'],
      ),
      imagePathCutout: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path_cutout'],
      ),
      thumbnailPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}thumbnail_path'],
      ),
      classificationStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}classification_status'],
      )!,
      classificationError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}classification_error'],
      ),
      backgroundRemovalStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}background_removal_status'],
      )!,
      backgroundRemovalError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}background_removal_error'],
      ),
      backgroundRemovalAttempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}background_removal_attempts'],
      )!,
      isFavorite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favorite'],
      )!,
      availability: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}availability'],
      )!,
      archivedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}archived_at'],
      ),
    );
  }

  @override
  $ClothingItemsTable createAlias(String alias) {
    return $ClothingItemsTable(attachedDatabase, alias);
  }
}

class ClothingItem extends DataClass implements Insertable<ClothingItem> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String name;
  final String category;
  final String? subCategory;
  final String? description;
  final String? userNotes;
  final String primaryColors;
  final String secondaryColors;
  final String styleTags;
  final String seasonTags;
  final String occasionTags;
  final int? warmthLevel;
  final int? formality;
  final String? fit;
  final String materials;
  final String? pattern;
  final String imagePathOriginal;
  final String? fitPhotoPath;
  final String? fitObservation;
  final String? imagePathCutout;
  final String? thumbnailPath;
  final String classificationStatus;
  final String? classificationError;
  final String backgroundRemovalStatus;
  final String? backgroundRemovalError;
  final int backgroundRemovalAttempts;
  final bool isFavorite;
  final String availability;
  final DateTime? archivedAt;
  const ClothingItem({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.name,
    required this.category,
    this.subCategory,
    this.description,
    this.userNotes,
    required this.primaryColors,
    required this.secondaryColors,
    required this.styleTags,
    required this.seasonTags,
    required this.occasionTags,
    this.warmthLevel,
    this.formality,
    this.fit,
    required this.materials,
    this.pattern,
    required this.imagePathOriginal,
    this.fitPhotoPath,
    this.fitObservation,
    this.imagePathCutout,
    this.thumbnailPath,
    required this.classificationStatus,
    this.classificationError,
    required this.backgroundRemovalStatus,
    this.backgroundRemovalError,
    required this.backgroundRemovalAttempts,
    required this.isFavorite,
    required this.availability,
    this.archivedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['name'] = Variable<String>(name);
    map['category'] = Variable<String>(category);
    if (!nullToAbsent || subCategory != null) {
      map['sub_category'] = Variable<String>(subCategory);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || userNotes != null) {
      map['user_notes'] = Variable<String>(userNotes);
    }
    map['primary_colors'] = Variable<String>(primaryColors);
    map['secondary_colors'] = Variable<String>(secondaryColors);
    map['style_tags'] = Variable<String>(styleTags);
    map['season_tags'] = Variable<String>(seasonTags);
    map['occasion_tags'] = Variable<String>(occasionTags);
    if (!nullToAbsent || warmthLevel != null) {
      map['warmth_level'] = Variable<int>(warmthLevel);
    }
    if (!nullToAbsent || formality != null) {
      map['formality'] = Variable<int>(formality);
    }
    if (!nullToAbsent || fit != null) {
      map['fit'] = Variable<String>(fit);
    }
    map['materials'] = Variable<String>(materials);
    if (!nullToAbsent || pattern != null) {
      map['pattern'] = Variable<String>(pattern);
    }
    map['image_path_original'] = Variable<String>(imagePathOriginal);
    if (!nullToAbsent || fitPhotoPath != null) {
      map['fit_photo_path'] = Variable<String>(fitPhotoPath);
    }
    if (!nullToAbsent || fitObservation != null) {
      map['fit_observation'] = Variable<String>(fitObservation);
    }
    if (!nullToAbsent || imagePathCutout != null) {
      map['image_path_cutout'] = Variable<String>(imagePathCutout);
    }
    if (!nullToAbsent || thumbnailPath != null) {
      map['thumbnail_path'] = Variable<String>(thumbnailPath);
    }
    map['classification_status'] = Variable<String>(classificationStatus);
    if (!nullToAbsent || classificationError != null) {
      map['classification_error'] = Variable<String>(classificationError);
    }
    map['background_removal_status'] = Variable<String>(
      backgroundRemovalStatus,
    );
    if (!nullToAbsent || backgroundRemovalError != null) {
      map['background_removal_error'] = Variable<String>(
        backgroundRemovalError,
      );
    }
    map['background_removal_attempts'] = Variable<int>(
      backgroundRemovalAttempts,
    );
    map['is_favorite'] = Variable<bool>(isFavorite);
    map['availability'] = Variable<String>(availability);
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<DateTime>(archivedAt);
    }
    return map;
  }

  ClothingItemsCompanion toCompanion(bool nullToAbsent) {
    return ClothingItemsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      name: Value(name),
      category: Value(category),
      subCategory: subCategory == null && nullToAbsent
          ? const Value.absent()
          : Value(subCategory),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      userNotes: userNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(userNotes),
      primaryColors: Value(primaryColors),
      secondaryColors: Value(secondaryColors),
      styleTags: Value(styleTags),
      seasonTags: Value(seasonTags),
      occasionTags: Value(occasionTags),
      warmthLevel: warmthLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(warmthLevel),
      formality: formality == null && nullToAbsent
          ? const Value.absent()
          : Value(formality),
      fit: fit == null && nullToAbsent ? const Value.absent() : Value(fit),
      materials: Value(materials),
      pattern: pattern == null && nullToAbsent
          ? const Value.absent()
          : Value(pattern),
      imagePathOriginal: Value(imagePathOriginal),
      fitPhotoPath: fitPhotoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(fitPhotoPath),
      fitObservation: fitObservation == null && nullToAbsent
          ? const Value.absent()
          : Value(fitObservation),
      imagePathCutout: imagePathCutout == null && nullToAbsent
          ? const Value.absent()
          : Value(imagePathCutout),
      thumbnailPath: thumbnailPath == null && nullToAbsent
          ? const Value.absent()
          : Value(thumbnailPath),
      classificationStatus: Value(classificationStatus),
      classificationError: classificationError == null && nullToAbsent
          ? const Value.absent()
          : Value(classificationError),
      backgroundRemovalStatus: Value(backgroundRemovalStatus),
      backgroundRemovalError: backgroundRemovalError == null && nullToAbsent
          ? const Value.absent()
          : Value(backgroundRemovalError),
      backgroundRemovalAttempts: Value(backgroundRemovalAttempts),
      isFavorite: Value(isFavorite),
      availability: Value(availability),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
    );
  }

  factory ClothingItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClothingItem(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      name: serializer.fromJson<String>(json['name']),
      category: serializer.fromJson<String>(json['category']),
      subCategory: serializer.fromJson<String?>(json['subCategory']),
      description: serializer.fromJson<String?>(json['description']),
      userNotes: serializer.fromJson<String?>(json['userNotes']),
      primaryColors: serializer.fromJson<String>(json['primaryColors']),
      secondaryColors: serializer.fromJson<String>(json['secondaryColors']),
      styleTags: serializer.fromJson<String>(json['styleTags']),
      seasonTags: serializer.fromJson<String>(json['seasonTags']),
      occasionTags: serializer.fromJson<String>(json['occasionTags']),
      warmthLevel: serializer.fromJson<int?>(json['warmthLevel']),
      formality: serializer.fromJson<int?>(json['formality']),
      fit: serializer.fromJson<String?>(json['fit']),
      materials: serializer.fromJson<String>(json['materials']),
      pattern: serializer.fromJson<String?>(json['pattern']),
      imagePathOriginal: serializer.fromJson<String>(json['imagePathOriginal']),
      fitPhotoPath: serializer.fromJson<String?>(json['fitPhotoPath']),
      fitObservation: serializer.fromJson<String?>(json['fitObservation']),
      imagePathCutout: serializer.fromJson<String?>(json['imagePathCutout']),
      thumbnailPath: serializer.fromJson<String?>(json['thumbnailPath']),
      classificationStatus: serializer.fromJson<String>(
        json['classificationStatus'],
      ),
      classificationError: serializer.fromJson<String?>(
        json['classificationError'],
      ),
      backgroundRemovalStatus: serializer.fromJson<String>(
        json['backgroundRemovalStatus'],
      ),
      backgroundRemovalError: serializer.fromJson<String?>(
        json['backgroundRemovalError'],
      ),
      backgroundRemovalAttempts: serializer.fromJson<int>(
        json['backgroundRemovalAttempts'],
      ),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
      availability: serializer.fromJson<String>(json['availability']),
      archivedAt: serializer.fromJson<DateTime?>(json['archivedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String>(category),
      'subCategory': serializer.toJson<String?>(subCategory),
      'description': serializer.toJson<String?>(description),
      'userNotes': serializer.toJson<String?>(userNotes),
      'primaryColors': serializer.toJson<String>(primaryColors),
      'secondaryColors': serializer.toJson<String>(secondaryColors),
      'styleTags': serializer.toJson<String>(styleTags),
      'seasonTags': serializer.toJson<String>(seasonTags),
      'occasionTags': serializer.toJson<String>(occasionTags),
      'warmthLevel': serializer.toJson<int?>(warmthLevel),
      'formality': serializer.toJson<int?>(formality),
      'fit': serializer.toJson<String?>(fit),
      'materials': serializer.toJson<String>(materials),
      'pattern': serializer.toJson<String?>(pattern),
      'imagePathOriginal': serializer.toJson<String>(imagePathOriginal),
      'fitPhotoPath': serializer.toJson<String?>(fitPhotoPath),
      'fitObservation': serializer.toJson<String?>(fitObservation),
      'imagePathCutout': serializer.toJson<String?>(imagePathCutout),
      'thumbnailPath': serializer.toJson<String?>(thumbnailPath),
      'classificationStatus': serializer.toJson<String>(classificationStatus),
      'classificationError': serializer.toJson<String?>(classificationError),
      'backgroundRemovalStatus': serializer.toJson<String>(
        backgroundRemovalStatus,
      ),
      'backgroundRemovalError': serializer.toJson<String?>(
        backgroundRemovalError,
      ),
      'backgroundRemovalAttempts': serializer.toJson<int>(
        backgroundRemovalAttempts,
      ),
      'isFavorite': serializer.toJson<bool>(isFavorite),
      'availability': serializer.toJson<String>(availability),
      'archivedAt': serializer.toJson<DateTime?>(archivedAt),
    };
  }

  ClothingItem copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? name,
    String? category,
    Value<String?> subCategory = const Value.absent(),
    Value<String?> description = const Value.absent(),
    Value<String?> userNotes = const Value.absent(),
    String? primaryColors,
    String? secondaryColors,
    String? styleTags,
    String? seasonTags,
    String? occasionTags,
    Value<int?> warmthLevel = const Value.absent(),
    Value<int?> formality = const Value.absent(),
    Value<String?> fit = const Value.absent(),
    String? materials,
    Value<String?> pattern = const Value.absent(),
    String? imagePathOriginal,
    Value<String?> fitPhotoPath = const Value.absent(),
    Value<String?> fitObservation = const Value.absent(),
    Value<String?> imagePathCutout = const Value.absent(),
    Value<String?> thumbnailPath = const Value.absent(),
    String? classificationStatus,
    Value<String?> classificationError = const Value.absent(),
    String? backgroundRemovalStatus,
    Value<String?> backgroundRemovalError = const Value.absent(),
    int? backgroundRemovalAttempts,
    bool? isFavorite,
    String? availability,
    Value<DateTime?> archivedAt = const Value.absent(),
  }) => ClothingItem(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    name: name ?? this.name,
    category: category ?? this.category,
    subCategory: subCategory.present ? subCategory.value : this.subCategory,
    description: description.present ? description.value : this.description,
    userNotes: userNotes.present ? userNotes.value : this.userNotes,
    primaryColors: primaryColors ?? this.primaryColors,
    secondaryColors: secondaryColors ?? this.secondaryColors,
    styleTags: styleTags ?? this.styleTags,
    seasonTags: seasonTags ?? this.seasonTags,
    occasionTags: occasionTags ?? this.occasionTags,
    warmthLevel: warmthLevel.present ? warmthLevel.value : this.warmthLevel,
    formality: formality.present ? formality.value : this.formality,
    fit: fit.present ? fit.value : this.fit,
    materials: materials ?? this.materials,
    pattern: pattern.present ? pattern.value : this.pattern,
    imagePathOriginal: imagePathOriginal ?? this.imagePathOriginal,
    fitPhotoPath: fitPhotoPath.present ? fitPhotoPath.value : this.fitPhotoPath,
    fitObservation: fitObservation.present
        ? fitObservation.value
        : this.fitObservation,
    imagePathCutout: imagePathCutout.present
        ? imagePathCutout.value
        : this.imagePathCutout,
    thumbnailPath: thumbnailPath.present
        ? thumbnailPath.value
        : this.thumbnailPath,
    classificationStatus: classificationStatus ?? this.classificationStatus,
    classificationError: classificationError.present
        ? classificationError.value
        : this.classificationError,
    backgroundRemovalStatus:
        backgroundRemovalStatus ?? this.backgroundRemovalStatus,
    backgroundRemovalError: backgroundRemovalError.present
        ? backgroundRemovalError.value
        : this.backgroundRemovalError,
    backgroundRemovalAttempts:
        backgroundRemovalAttempts ?? this.backgroundRemovalAttempts,
    isFavorite: isFavorite ?? this.isFavorite,
    availability: availability ?? this.availability,
    archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
  );
  ClothingItem copyWithCompanion(ClothingItemsCompanion data) {
    return ClothingItem(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      subCategory: data.subCategory.present
          ? data.subCategory.value
          : this.subCategory,
      description: data.description.present
          ? data.description.value
          : this.description,
      userNotes: data.userNotes.present ? data.userNotes.value : this.userNotes,
      primaryColors: data.primaryColors.present
          ? data.primaryColors.value
          : this.primaryColors,
      secondaryColors: data.secondaryColors.present
          ? data.secondaryColors.value
          : this.secondaryColors,
      styleTags: data.styleTags.present ? data.styleTags.value : this.styleTags,
      seasonTags: data.seasonTags.present
          ? data.seasonTags.value
          : this.seasonTags,
      occasionTags: data.occasionTags.present
          ? data.occasionTags.value
          : this.occasionTags,
      warmthLevel: data.warmthLevel.present
          ? data.warmthLevel.value
          : this.warmthLevel,
      formality: data.formality.present ? data.formality.value : this.formality,
      fit: data.fit.present ? data.fit.value : this.fit,
      materials: data.materials.present ? data.materials.value : this.materials,
      pattern: data.pattern.present ? data.pattern.value : this.pattern,
      imagePathOriginal: data.imagePathOriginal.present
          ? data.imagePathOriginal.value
          : this.imagePathOriginal,
      fitPhotoPath: data.fitPhotoPath.present
          ? data.fitPhotoPath.value
          : this.fitPhotoPath,
      fitObservation: data.fitObservation.present
          ? data.fitObservation.value
          : this.fitObservation,
      imagePathCutout: data.imagePathCutout.present
          ? data.imagePathCutout.value
          : this.imagePathCutout,
      thumbnailPath: data.thumbnailPath.present
          ? data.thumbnailPath.value
          : this.thumbnailPath,
      classificationStatus: data.classificationStatus.present
          ? data.classificationStatus.value
          : this.classificationStatus,
      classificationError: data.classificationError.present
          ? data.classificationError.value
          : this.classificationError,
      backgroundRemovalStatus: data.backgroundRemovalStatus.present
          ? data.backgroundRemovalStatus.value
          : this.backgroundRemovalStatus,
      backgroundRemovalError: data.backgroundRemovalError.present
          ? data.backgroundRemovalError.value
          : this.backgroundRemovalError,
      backgroundRemovalAttempts: data.backgroundRemovalAttempts.present
          ? data.backgroundRemovalAttempts.value
          : this.backgroundRemovalAttempts,
      isFavorite: data.isFavorite.present
          ? data.isFavorite.value
          : this.isFavorite,
      availability: data.availability.present
          ? data.availability.value
          : this.availability,
      archivedAt: data.archivedAt.present
          ? data.archivedAt.value
          : this.archivedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClothingItem(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('subCategory: $subCategory, ')
          ..write('description: $description, ')
          ..write('userNotes: $userNotes, ')
          ..write('primaryColors: $primaryColors, ')
          ..write('secondaryColors: $secondaryColors, ')
          ..write('styleTags: $styleTags, ')
          ..write('seasonTags: $seasonTags, ')
          ..write('occasionTags: $occasionTags, ')
          ..write('warmthLevel: $warmthLevel, ')
          ..write('formality: $formality, ')
          ..write('fit: $fit, ')
          ..write('materials: $materials, ')
          ..write('pattern: $pattern, ')
          ..write('imagePathOriginal: $imagePathOriginal, ')
          ..write('fitPhotoPath: $fitPhotoPath, ')
          ..write('fitObservation: $fitObservation, ')
          ..write('imagePathCutout: $imagePathCutout, ')
          ..write('thumbnailPath: $thumbnailPath, ')
          ..write('classificationStatus: $classificationStatus, ')
          ..write('classificationError: $classificationError, ')
          ..write('backgroundRemovalStatus: $backgroundRemovalStatus, ')
          ..write('backgroundRemovalError: $backgroundRemovalError, ')
          ..write('backgroundRemovalAttempts: $backgroundRemovalAttempts, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('availability: $availability, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    createdAt,
    updatedAt,
    name,
    category,
    subCategory,
    description,
    userNotes,
    primaryColors,
    secondaryColors,
    styleTags,
    seasonTags,
    occasionTags,
    warmthLevel,
    formality,
    fit,
    materials,
    pattern,
    imagePathOriginal,
    fitPhotoPath,
    fitObservation,
    imagePathCutout,
    thumbnailPath,
    classificationStatus,
    classificationError,
    backgroundRemovalStatus,
    backgroundRemovalError,
    backgroundRemovalAttempts,
    isFavorite,
    availability,
    archivedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClothingItem &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.name == this.name &&
          other.category == this.category &&
          other.subCategory == this.subCategory &&
          other.description == this.description &&
          other.userNotes == this.userNotes &&
          other.primaryColors == this.primaryColors &&
          other.secondaryColors == this.secondaryColors &&
          other.styleTags == this.styleTags &&
          other.seasonTags == this.seasonTags &&
          other.occasionTags == this.occasionTags &&
          other.warmthLevel == this.warmthLevel &&
          other.formality == this.formality &&
          other.fit == this.fit &&
          other.materials == this.materials &&
          other.pattern == this.pattern &&
          other.imagePathOriginal == this.imagePathOriginal &&
          other.fitPhotoPath == this.fitPhotoPath &&
          other.fitObservation == this.fitObservation &&
          other.imagePathCutout == this.imagePathCutout &&
          other.thumbnailPath == this.thumbnailPath &&
          other.classificationStatus == this.classificationStatus &&
          other.classificationError == this.classificationError &&
          other.backgroundRemovalStatus == this.backgroundRemovalStatus &&
          other.backgroundRemovalError == this.backgroundRemovalError &&
          other.backgroundRemovalAttempts == this.backgroundRemovalAttempts &&
          other.isFavorite == this.isFavorite &&
          other.availability == this.availability &&
          other.archivedAt == this.archivedAt);
}

class ClothingItemsCompanion extends UpdateCompanion<ClothingItem> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> name;
  final Value<String> category;
  final Value<String?> subCategory;
  final Value<String?> description;
  final Value<String?> userNotes;
  final Value<String> primaryColors;
  final Value<String> secondaryColors;
  final Value<String> styleTags;
  final Value<String> seasonTags;
  final Value<String> occasionTags;
  final Value<int?> warmthLevel;
  final Value<int?> formality;
  final Value<String?> fit;
  final Value<String> materials;
  final Value<String?> pattern;
  final Value<String> imagePathOriginal;
  final Value<String?> fitPhotoPath;
  final Value<String?> fitObservation;
  final Value<String?> imagePathCutout;
  final Value<String?> thumbnailPath;
  final Value<String> classificationStatus;
  final Value<String?> classificationError;
  final Value<String> backgroundRemovalStatus;
  final Value<String?> backgroundRemovalError;
  final Value<int> backgroundRemovalAttempts;
  final Value<bool> isFavorite;
  final Value<String> availability;
  final Value<DateTime?> archivedAt;
  final Value<int> rowid;
  const ClothingItemsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.subCategory = const Value.absent(),
    this.description = const Value.absent(),
    this.userNotes = const Value.absent(),
    this.primaryColors = const Value.absent(),
    this.secondaryColors = const Value.absent(),
    this.styleTags = const Value.absent(),
    this.seasonTags = const Value.absent(),
    this.occasionTags = const Value.absent(),
    this.warmthLevel = const Value.absent(),
    this.formality = const Value.absent(),
    this.fit = const Value.absent(),
    this.materials = const Value.absent(),
    this.pattern = const Value.absent(),
    this.imagePathOriginal = const Value.absent(),
    this.fitPhotoPath = const Value.absent(),
    this.fitObservation = const Value.absent(),
    this.imagePathCutout = const Value.absent(),
    this.thumbnailPath = const Value.absent(),
    this.classificationStatus = const Value.absent(),
    this.classificationError = const Value.absent(),
    this.backgroundRemovalStatus = const Value.absent(),
    this.backgroundRemovalError = const Value.absent(),
    this.backgroundRemovalAttempts = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.availability = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ClothingItemsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    required String name,
    required String category,
    this.subCategory = const Value.absent(),
    this.description = const Value.absent(),
    this.userNotes = const Value.absent(),
    required String primaryColors,
    required String secondaryColors,
    required String styleTags,
    required String seasonTags,
    required String occasionTags,
    this.warmthLevel = const Value.absent(),
    this.formality = const Value.absent(),
    this.fit = const Value.absent(),
    required String materials,
    this.pattern = const Value.absent(),
    required String imagePathOriginal,
    this.fitPhotoPath = const Value.absent(),
    this.fitObservation = const Value.absent(),
    this.imagePathCutout = const Value.absent(),
    this.thumbnailPath = const Value.absent(),
    required String classificationStatus,
    this.classificationError = const Value.absent(),
    this.backgroundRemovalStatus = const Value.absent(),
    this.backgroundRemovalError = const Value.absent(),
    this.backgroundRemovalAttempts = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.availability = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       name = Value(name),
       category = Value(category),
       primaryColors = Value(primaryColors),
       secondaryColors = Value(secondaryColors),
       styleTags = Value(styleTags),
       seasonTags = Value(seasonTags),
       occasionTags = Value(occasionTags),
       materials = Value(materials),
       imagePathOriginal = Value(imagePathOriginal),
       classificationStatus = Value(classificationStatus);
  static Insertable<ClothingItem> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? name,
    Expression<String>? category,
    Expression<String>? subCategory,
    Expression<String>? description,
    Expression<String>? userNotes,
    Expression<String>? primaryColors,
    Expression<String>? secondaryColors,
    Expression<String>? styleTags,
    Expression<String>? seasonTags,
    Expression<String>? occasionTags,
    Expression<int>? warmthLevel,
    Expression<int>? formality,
    Expression<String>? fit,
    Expression<String>? materials,
    Expression<String>? pattern,
    Expression<String>? imagePathOriginal,
    Expression<String>? fitPhotoPath,
    Expression<String>? fitObservation,
    Expression<String>? imagePathCutout,
    Expression<String>? thumbnailPath,
    Expression<String>? classificationStatus,
    Expression<String>? classificationError,
    Expression<String>? backgroundRemovalStatus,
    Expression<String>? backgroundRemovalError,
    Expression<int>? backgroundRemovalAttempts,
    Expression<bool>? isFavorite,
    Expression<String>? availability,
    Expression<DateTime>? archivedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (subCategory != null) 'sub_category': subCategory,
      if (description != null) 'description': description,
      if (userNotes != null) 'user_notes': userNotes,
      if (primaryColors != null) 'primary_colors': primaryColors,
      if (secondaryColors != null) 'secondary_colors': secondaryColors,
      if (styleTags != null) 'style_tags': styleTags,
      if (seasonTags != null) 'season_tags': seasonTags,
      if (occasionTags != null) 'occasion_tags': occasionTags,
      if (warmthLevel != null) 'warmth_level': warmthLevel,
      if (formality != null) 'formality': formality,
      if (fit != null) 'fit': fit,
      if (materials != null) 'materials': materials,
      if (pattern != null) 'pattern': pattern,
      if (imagePathOriginal != null) 'image_path_original': imagePathOriginal,
      if (fitPhotoPath != null) 'fit_photo_path': fitPhotoPath,
      if (fitObservation != null) 'fit_observation': fitObservation,
      if (imagePathCutout != null) 'image_path_cutout': imagePathCutout,
      if (thumbnailPath != null) 'thumbnail_path': thumbnailPath,
      if (classificationStatus != null)
        'classification_status': classificationStatus,
      if (classificationError != null)
        'classification_error': classificationError,
      if (backgroundRemovalStatus != null)
        'background_removal_status': backgroundRemovalStatus,
      if (backgroundRemovalError != null)
        'background_removal_error': backgroundRemovalError,
      if (backgroundRemovalAttempts != null)
        'background_removal_attempts': backgroundRemovalAttempts,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (availability != null) 'availability': availability,
      if (archivedAt != null) 'archived_at': archivedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ClothingItemsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String>? name,
    Value<String>? category,
    Value<String?>? subCategory,
    Value<String?>? description,
    Value<String?>? userNotes,
    Value<String>? primaryColors,
    Value<String>? secondaryColors,
    Value<String>? styleTags,
    Value<String>? seasonTags,
    Value<String>? occasionTags,
    Value<int?>? warmthLevel,
    Value<int?>? formality,
    Value<String?>? fit,
    Value<String>? materials,
    Value<String?>? pattern,
    Value<String>? imagePathOriginal,
    Value<String?>? fitPhotoPath,
    Value<String?>? fitObservation,
    Value<String?>? imagePathCutout,
    Value<String?>? thumbnailPath,
    Value<String>? classificationStatus,
    Value<String?>? classificationError,
    Value<String>? backgroundRemovalStatus,
    Value<String?>? backgroundRemovalError,
    Value<int>? backgroundRemovalAttempts,
    Value<bool>? isFavorite,
    Value<String>? availability,
    Value<DateTime?>? archivedAt,
    Value<int>? rowid,
  }) {
    return ClothingItemsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      name: name ?? this.name,
      category: category ?? this.category,
      subCategory: subCategory ?? this.subCategory,
      description: description ?? this.description,
      userNotes: userNotes ?? this.userNotes,
      primaryColors: primaryColors ?? this.primaryColors,
      secondaryColors: secondaryColors ?? this.secondaryColors,
      styleTags: styleTags ?? this.styleTags,
      seasonTags: seasonTags ?? this.seasonTags,
      occasionTags: occasionTags ?? this.occasionTags,
      warmthLevel: warmthLevel ?? this.warmthLevel,
      formality: formality ?? this.formality,
      fit: fit ?? this.fit,
      materials: materials ?? this.materials,
      pattern: pattern ?? this.pattern,
      imagePathOriginal: imagePathOriginal ?? this.imagePathOriginal,
      fitPhotoPath: fitPhotoPath ?? this.fitPhotoPath,
      fitObservation: fitObservation ?? this.fitObservation,
      imagePathCutout: imagePathCutout ?? this.imagePathCutout,
      thumbnailPath: thumbnailPath ?? this.thumbnailPath,
      classificationStatus: classificationStatus ?? this.classificationStatus,
      classificationError: classificationError ?? this.classificationError,
      backgroundRemovalStatus:
          backgroundRemovalStatus ?? this.backgroundRemovalStatus,
      backgroundRemovalError:
          backgroundRemovalError ?? this.backgroundRemovalError,
      backgroundRemovalAttempts:
          backgroundRemovalAttempts ?? this.backgroundRemovalAttempts,
      isFavorite: isFavorite ?? this.isFavorite,
      availability: availability ?? this.availability,
      archivedAt: archivedAt ?? this.archivedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (subCategory.present) {
      map['sub_category'] = Variable<String>(subCategory.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (userNotes.present) {
      map['user_notes'] = Variable<String>(userNotes.value);
    }
    if (primaryColors.present) {
      map['primary_colors'] = Variable<String>(primaryColors.value);
    }
    if (secondaryColors.present) {
      map['secondary_colors'] = Variable<String>(secondaryColors.value);
    }
    if (styleTags.present) {
      map['style_tags'] = Variable<String>(styleTags.value);
    }
    if (seasonTags.present) {
      map['season_tags'] = Variable<String>(seasonTags.value);
    }
    if (occasionTags.present) {
      map['occasion_tags'] = Variable<String>(occasionTags.value);
    }
    if (warmthLevel.present) {
      map['warmth_level'] = Variable<int>(warmthLevel.value);
    }
    if (formality.present) {
      map['formality'] = Variable<int>(formality.value);
    }
    if (fit.present) {
      map['fit'] = Variable<String>(fit.value);
    }
    if (materials.present) {
      map['materials'] = Variable<String>(materials.value);
    }
    if (pattern.present) {
      map['pattern'] = Variable<String>(pattern.value);
    }
    if (imagePathOriginal.present) {
      map['image_path_original'] = Variable<String>(imagePathOriginal.value);
    }
    if (fitPhotoPath.present) {
      map['fit_photo_path'] = Variable<String>(fitPhotoPath.value);
    }
    if (fitObservation.present) {
      map['fit_observation'] = Variable<String>(fitObservation.value);
    }
    if (imagePathCutout.present) {
      map['image_path_cutout'] = Variable<String>(imagePathCutout.value);
    }
    if (thumbnailPath.present) {
      map['thumbnail_path'] = Variable<String>(thumbnailPath.value);
    }
    if (classificationStatus.present) {
      map['classification_status'] = Variable<String>(
        classificationStatus.value,
      );
    }
    if (classificationError.present) {
      map['classification_error'] = Variable<String>(classificationError.value);
    }
    if (backgroundRemovalStatus.present) {
      map['background_removal_status'] = Variable<String>(
        backgroundRemovalStatus.value,
      );
    }
    if (backgroundRemovalError.present) {
      map['background_removal_error'] = Variable<String>(
        backgroundRemovalError.value,
      );
    }
    if (backgroundRemovalAttempts.present) {
      map['background_removal_attempts'] = Variable<int>(
        backgroundRemovalAttempts.value,
      );
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    if (availability.present) {
      map['availability'] = Variable<String>(availability.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<DateTime>(archivedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClothingItemsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('subCategory: $subCategory, ')
          ..write('description: $description, ')
          ..write('userNotes: $userNotes, ')
          ..write('primaryColors: $primaryColors, ')
          ..write('secondaryColors: $secondaryColors, ')
          ..write('styleTags: $styleTags, ')
          ..write('seasonTags: $seasonTags, ')
          ..write('occasionTags: $occasionTags, ')
          ..write('warmthLevel: $warmthLevel, ')
          ..write('formality: $formality, ')
          ..write('fit: $fit, ')
          ..write('materials: $materials, ')
          ..write('pattern: $pattern, ')
          ..write('imagePathOriginal: $imagePathOriginal, ')
          ..write('fitPhotoPath: $fitPhotoPath, ')
          ..write('fitObservation: $fitObservation, ')
          ..write('imagePathCutout: $imagePathCutout, ')
          ..write('thumbnailPath: $thumbnailPath, ')
          ..write('classificationStatus: $classificationStatus, ')
          ..write('classificationError: $classificationError, ')
          ..write('backgroundRemovalStatus: $backgroundRemovalStatus, ')
          ..write('backgroundRemovalError: $backgroundRemovalError, ')
          ..write('backgroundRemovalAttempts: $backgroundRemovalAttempts, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('availability: $availability, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OutfitsTable extends Outfits with TableInfo<$OutfitsTable, Outfit> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OutfitsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _requestedStyleMeta = const VerificationMeta(
    'requestedStyle',
  );
  @override
  late final GeneratedColumn<String> requestedStyle = GeneratedColumn<String>(
    'requested_style',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _userNoteMeta = const VerificationMeta(
    'userNote',
  );
  @override
  late final GeneratedColumn<String> userNote = GeneratedColumn<String>(
    'user_note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _itemIdsMeta = const VerificationMeta(
    'itemIds',
  );
  @override
  late final GeneratedColumn<String> itemIds = GeneratedColumn<String>(
    'item_ids',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rationaleMeta = const VerificationMeta(
    'rationale',
  );
  @override
  late final GeneratedColumn<String> rationale = GeneratedColumn<String>(
    'rationale',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _warningsMeta = const VerificationMeta(
    'warnings',
  );
  @override
  late final GeneratedColumn<String> warnings = GeneratedColumn<String>(
    'warnings',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _canvasLayoutJsonMeta = const VerificationMeta(
    'canvasLayoutJson',
  );
  @override
  late final GeneratedColumn<String> canvasLayoutJson = GeneratedColumn<String>(
    'canvas_layout_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isFavoriteMeta = const VerificationMeta(
    'isFavorite',
  );
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
    'is_favorite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_favorite" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    title,
    requestedStyle,
    userNote,
    itemIds,
    rationale,
    warnings,
    canvasLayoutJson,
    updatedAt,
    isFavorite,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'outfits';
  @override
  VerificationContext validateIntegrity(
    Insertable<Outfit> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('requested_style')) {
      context.handle(
        _requestedStyleMeta,
        requestedStyle.isAcceptableOrUnknown(
          data['requested_style']!,
          _requestedStyleMeta,
        ),
      );
    }
    if (data.containsKey('user_note')) {
      context.handle(
        _userNoteMeta,
        userNote.isAcceptableOrUnknown(data['user_note']!, _userNoteMeta),
      );
    }
    if (data.containsKey('item_ids')) {
      context.handle(
        _itemIdsMeta,
        itemIds.isAcceptableOrUnknown(data['item_ids']!, _itemIdsMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdsMeta);
    }
    if (data.containsKey('rationale')) {
      context.handle(
        _rationaleMeta,
        rationale.isAcceptableOrUnknown(data['rationale']!, _rationaleMeta),
      );
    } else if (isInserting) {
      context.missing(_rationaleMeta);
    }
    if (data.containsKey('warnings')) {
      context.handle(
        _warningsMeta,
        warnings.isAcceptableOrUnknown(data['warnings']!, _warningsMeta),
      );
    } else if (isInserting) {
      context.missing(_warningsMeta);
    }
    if (data.containsKey('canvas_layout_json')) {
      context.handle(
        _canvasLayoutJsonMeta,
        canvasLayoutJson.isAcceptableOrUnknown(
          data['canvas_layout_json']!,
          _canvasLayoutJsonMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
        _isFavoriteMeta,
        isFavorite.isAcceptableOrUnknown(data['is_favorite']!, _isFavoriteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Outfit map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Outfit(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      requestedStyle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}requested_style'],
      ),
      userNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_note'],
      ),
      itemIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_ids'],
      )!,
      rationale: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rationale'],
      )!,
      warnings: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}warnings'],
      )!,
      canvasLayoutJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}canvas_layout_json'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      isFavorite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favorite'],
      )!,
    );
  }

  @override
  $OutfitsTable createAlias(String alias) {
    return $OutfitsTable(attachedDatabase, alias);
  }
}

class Outfit extends DataClass implements Insertable<Outfit> {
  final String id;
  final DateTime createdAt;
  final String title;
  final String? requestedStyle;
  final String? userNote;
  final String itemIds;
  final String rationale;
  final String warnings;
  final String? canvasLayoutJson;
  final DateTime? updatedAt;
  final bool isFavorite;
  const Outfit({
    required this.id,
    required this.createdAt,
    required this.title,
    this.requestedStyle,
    this.userNote,
    required this.itemIds,
    required this.rationale,
    required this.warnings,
    this.canvasLayoutJson,
    this.updatedAt,
    required this.isFavorite,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || requestedStyle != null) {
      map['requested_style'] = Variable<String>(requestedStyle);
    }
    if (!nullToAbsent || userNote != null) {
      map['user_note'] = Variable<String>(userNote);
    }
    map['item_ids'] = Variable<String>(itemIds);
    map['rationale'] = Variable<String>(rationale);
    map['warnings'] = Variable<String>(warnings);
    if (!nullToAbsent || canvasLayoutJson != null) {
      map['canvas_layout_json'] = Variable<String>(canvasLayoutJson);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['is_favorite'] = Variable<bool>(isFavorite);
    return map;
  }

  OutfitsCompanion toCompanion(bool nullToAbsent) {
    return OutfitsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      title: Value(title),
      requestedStyle: requestedStyle == null && nullToAbsent
          ? const Value.absent()
          : Value(requestedStyle),
      userNote: userNote == null && nullToAbsent
          ? const Value.absent()
          : Value(userNote),
      itemIds: Value(itemIds),
      rationale: Value(rationale),
      warnings: Value(warnings),
      canvasLayoutJson: canvasLayoutJson == null && nullToAbsent
          ? const Value.absent()
          : Value(canvasLayoutJson),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      isFavorite: Value(isFavorite),
    );
  }

  factory Outfit.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Outfit(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      title: serializer.fromJson<String>(json['title']),
      requestedStyle: serializer.fromJson<String?>(json['requestedStyle']),
      userNote: serializer.fromJson<String?>(json['userNote']),
      itemIds: serializer.fromJson<String>(json['itemIds']),
      rationale: serializer.fromJson<String>(json['rationale']),
      warnings: serializer.fromJson<String>(json['warnings']),
      canvasLayoutJson: serializer.fromJson<String?>(json['canvasLayoutJson']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'title': serializer.toJson<String>(title),
      'requestedStyle': serializer.toJson<String?>(requestedStyle),
      'userNote': serializer.toJson<String?>(userNote),
      'itemIds': serializer.toJson<String>(itemIds),
      'rationale': serializer.toJson<String>(rationale),
      'warnings': serializer.toJson<String>(warnings),
      'canvasLayoutJson': serializer.toJson<String?>(canvasLayoutJson),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'isFavorite': serializer.toJson<bool>(isFavorite),
    };
  }

  Outfit copyWith({
    String? id,
    DateTime? createdAt,
    String? title,
    Value<String?> requestedStyle = const Value.absent(),
    Value<String?> userNote = const Value.absent(),
    String? itemIds,
    String? rationale,
    String? warnings,
    Value<String?> canvasLayoutJson = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    bool? isFavorite,
  }) => Outfit(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    title: title ?? this.title,
    requestedStyle: requestedStyle.present
        ? requestedStyle.value
        : this.requestedStyle,
    userNote: userNote.present ? userNote.value : this.userNote,
    itemIds: itemIds ?? this.itemIds,
    rationale: rationale ?? this.rationale,
    warnings: warnings ?? this.warnings,
    canvasLayoutJson: canvasLayoutJson.present
        ? canvasLayoutJson.value
        : this.canvasLayoutJson,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    isFavorite: isFavorite ?? this.isFavorite,
  );
  Outfit copyWithCompanion(OutfitsCompanion data) {
    return Outfit(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      title: data.title.present ? data.title.value : this.title,
      requestedStyle: data.requestedStyle.present
          ? data.requestedStyle.value
          : this.requestedStyle,
      userNote: data.userNote.present ? data.userNote.value : this.userNote,
      itemIds: data.itemIds.present ? data.itemIds.value : this.itemIds,
      rationale: data.rationale.present ? data.rationale.value : this.rationale,
      warnings: data.warnings.present ? data.warnings.value : this.warnings,
      canvasLayoutJson: data.canvasLayoutJson.present
          ? data.canvasLayoutJson.value
          : this.canvasLayoutJson,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isFavorite: data.isFavorite.present
          ? data.isFavorite.value
          : this.isFavorite,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Outfit(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('title: $title, ')
          ..write('requestedStyle: $requestedStyle, ')
          ..write('userNote: $userNote, ')
          ..write('itemIds: $itemIds, ')
          ..write('rationale: $rationale, ')
          ..write('warnings: $warnings, ')
          ..write('canvasLayoutJson: $canvasLayoutJson, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isFavorite: $isFavorite')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    title,
    requestedStyle,
    userNote,
    itemIds,
    rationale,
    warnings,
    canvasLayoutJson,
    updatedAt,
    isFavorite,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Outfit &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.title == this.title &&
          other.requestedStyle == this.requestedStyle &&
          other.userNote == this.userNote &&
          other.itemIds == this.itemIds &&
          other.rationale == this.rationale &&
          other.warnings == this.warnings &&
          other.canvasLayoutJson == this.canvasLayoutJson &&
          other.updatedAt == this.updatedAt &&
          other.isFavorite == this.isFavorite);
}

class OutfitsCompanion extends UpdateCompanion<Outfit> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<String> title;
  final Value<String?> requestedStyle;
  final Value<String?> userNote;
  final Value<String> itemIds;
  final Value<String> rationale;
  final Value<String> warnings;
  final Value<String?> canvasLayoutJson;
  final Value<DateTime?> updatedAt;
  final Value<bool> isFavorite;
  final Value<int> rowid;
  const OutfitsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.title = const Value.absent(),
    this.requestedStyle = const Value.absent(),
    this.userNote = const Value.absent(),
    this.itemIds = const Value.absent(),
    this.rationale = const Value.absent(),
    this.warnings = const Value.absent(),
    this.canvasLayoutJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OutfitsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required String title,
    this.requestedStyle = const Value.absent(),
    this.userNote = const Value.absent(),
    required String itemIds,
    required String rationale,
    required String warnings,
    this.canvasLayoutJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       title = Value(title),
       itemIds = Value(itemIds),
       rationale = Value(rationale),
       warnings = Value(warnings);
  static Insertable<Outfit> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<String>? title,
    Expression<String>? requestedStyle,
    Expression<String>? userNote,
    Expression<String>? itemIds,
    Expression<String>? rationale,
    Expression<String>? warnings,
    Expression<String>? canvasLayoutJson,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isFavorite,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (title != null) 'title': title,
      if (requestedStyle != null) 'requested_style': requestedStyle,
      if (userNote != null) 'user_note': userNote,
      if (itemIds != null) 'item_ids': itemIds,
      if (rationale != null) 'rationale': rationale,
      if (warnings != null) 'warnings': warnings,
      if (canvasLayoutJson != null) 'canvas_layout_json': canvasLayoutJson,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OutfitsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<String>? title,
    Value<String?>? requestedStyle,
    Value<String?>? userNote,
    Value<String>? itemIds,
    Value<String>? rationale,
    Value<String>? warnings,
    Value<String?>? canvasLayoutJson,
    Value<DateTime?>? updatedAt,
    Value<bool>? isFavorite,
    Value<int>? rowid,
  }) {
    return OutfitsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      title: title ?? this.title,
      requestedStyle: requestedStyle ?? this.requestedStyle,
      userNote: userNote ?? this.userNote,
      itemIds: itemIds ?? this.itemIds,
      rationale: rationale ?? this.rationale,
      warnings: warnings ?? this.warnings,
      canvasLayoutJson: canvasLayoutJson ?? this.canvasLayoutJson,
      updatedAt: updatedAt ?? this.updatedAt,
      isFavorite: isFavorite ?? this.isFavorite,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (requestedStyle.present) {
      map['requested_style'] = Variable<String>(requestedStyle.value);
    }
    if (userNote.present) {
      map['user_note'] = Variable<String>(userNote.value);
    }
    if (itemIds.present) {
      map['item_ids'] = Variable<String>(itemIds.value);
    }
    if (rationale.present) {
      map['rationale'] = Variable<String>(rationale.value);
    }
    if (warnings.present) {
      map['warnings'] = Variable<String>(warnings.value);
    }
    if (canvasLayoutJson.present) {
      map['canvas_layout_json'] = Variable<String>(canvasLayoutJson.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OutfitsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('title: $title, ')
          ..write('requestedStyle: $requestedStyle, ')
          ..write('userNote: $userNote, ')
          ..write('itemIds: $itemIds, ')
          ..write('rationale: $rationale, ')
          ..write('warnings: $warnings, ')
          ..write('canvasLayoutJson: $canvasLayoutJson, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OutfitItemsTable extends OutfitItems
    with TableInfo<$OutfitItemsTable, OutfitItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OutfitItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _outfitIdMeta = const VerificationMeta(
    'outfitId',
  );
  @override
  late final GeneratedColumn<String> outfitId = GeneratedColumn<String>(
    'outfit_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clothingIdMeta = const VerificationMeta(
    'clothingId',
  );
  @override
  late final GeneratedColumn<String> clothingId = GeneratedColumn<String>(
    'clothing_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [outfitId, clothingId, position];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'outfit_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<OutfitItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('outfit_id')) {
      context.handle(
        _outfitIdMeta,
        outfitId.isAcceptableOrUnknown(data['outfit_id']!, _outfitIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outfitIdMeta);
    }
    if (data.containsKey('clothing_id')) {
      context.handle(
        _clothingIdMeta,
        clothingId.isAcceptableOrUnknown(data['clothing_id']!, _clothingIdMeta),
      );
    } else if (isInserting) {
      context.missing(_clothingIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {outfitId, position};
  @override
  OutfitItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OutfitItem(
      outfitId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outfit_id'],
      )!,
      clothingId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clothing_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
    );
  }

  @override
  $OutfitItemsTable createAlias(String alias) {
    return $OutfitItemsTable(attachedDatabase, alias);
  }
}

class OutfitItem extends DataClass implements Insertable<OutfitItem> {
  final String outfitId;
  final String clothingId;
  final int position;
  const OutfitItem({
    required this.outfitId,
    required this.clothingId,
    required this.position,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['outfit_id'] = Variable<String>(outfitId);
    map['clothing_id'] = Variable<String>(clothingId);
    map['position'] = Variable<int>(position);
    return map;
  }

  OutfitItemsCompanion toCompanion(bool nullToAbsent) {
    return OutfitItemsCompanion(
      outfitId: Value(outfitId),
      clothingId: Value(clothingId),
      position: Value(position),
    );
  }

  factory OutfitItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OutfitItem(
      outfitId: serializer.fromJson<String>(json['outfitId']),
      clothingId: serializer.fromJson<String>(json['clothingId']),
      position: serializer.fromJson<int>(json['position']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'outfitId': serializer.toJson<String>(outfitId),
      'clothingId': serializer.toJson<String>(clothingId),
      'position': serializer.toJson<int>(position),
    };
  }

  OutfitItem copyWith({String? outfitId, String? clothingId, int? position}) =>
      OutfitItem(
        outfitId: outfitId ?? this.outfitId,
        clothingId: clothingId ?? this.clothingId,
        position: position ?? this.position,
      );
  OutfitItem copyWithCompanion(OutfitItemsCompanion data) {
    return OutfitItem(
      outfitId: data.outfitId.present ? data.outfitId.value : this.outfitId,
      clothingId: data.clothingId.present
          ? data.clothingId.value
          : this.clothingId,
      position: data.position.present ? data.position.value : this.position,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OutfitItem(')
          ..write('outfitId: $outfitId, ')
          ..write('clothingId: $clothingId, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(outfitId, clothingId, position);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OutfitItem &&
          other.outfitId == this.outfitId &&
          other.clothingId == this.clothingId &&
          other.position == this.position);
}

class OutfitItemsCompanion extends UpdateCompanion<OutfitItem> {
  final Value<String> outfitId;
  final Value<String> clothingId;
  final Value<int> position;
  final Value<int> rowid;
  const OutfitItemsCompanion({
    this.outfitId = const Value.absent(),
    this.clothingId = const Value.absent(),
    this.position = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OutfitItemsCompanion.insert({
    required String outfitId,
    required String clothingId,
    required int position,
    this.rowid = const Value.absent(),
  }) : outfitId = Value(outfitId),
       clothingId = Value(clothingId),
       position = Value(position);
  static Insertable<OutfitItem> custom({
    Expression<String>? outfitId,
    Expression<String>? clothingId,
    Expression<int>? position,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (outfitId != null) 'outfit_id': outfitId,
      if (clothingId != null) 'clothing_id': clothingId,
      if (position != null) 'position': position,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OutfitItemsCompanion copyWith({
    Value<String>? outfitId,
    Value<String>? clothingId,
    Value<int>? position,
    Value<int>? rowid,
  }) {
    return OutfitItemsCompanion(
      outfitId: outfitId ?? this.outfitId,
      clothingId: clothingId ?? this.clothingId,
      position: position ?? this.position,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (outfitId.present) {
      map['outfit_id'] = Variable<String>(outfitId.value);
    }
    if (clothingId.present) {
      map['clothing_id'] = Variable<String>(clothingId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OutfitItemsCompanion(')
          ..write('outfitId: $outfitId, ')
          ..write('clothingId: $clothingId, ')
          ..write('position: $position, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WearEventsTable extends WearEvents
    with TableInfo<$WearEventsTable, WearEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WearEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _wornAtMeta = const VerificationMeta('wornAt');
  @override
  late final GeneratedColumn<DateTime> wornAt = GeneratedColumn<DateTime>(
    'worn_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outfitIdMeta = const VerificationMeta(
    'outfitId',
  );
  @override
  late final GeneratedColumn<String> outfitId = GeneratedColumn<String>(
    'outfit_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _clothingIdMeta = const VerificationMeta(
    'clothingId',
  );
  @override
  late final GeneratedColumn<String> clothingId = GeneratedColumn<String>(
    'clothing_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    wornAt,
    outfitId,
    clothingId,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'wear_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<WearEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('worn_at')) {
      context.handle(
        _wornAtMeta,
        wornAt.isAcceptableOrUnknown(data['worn_at']!, _wornAtMeta),
      );
    } else if (isInserting) {
      context.missing(_wornAtMeta);
    }
    if (data.containsKey('outfit_id')) {
      context.handle(
        _outfitIdMeta,
        outfitId.isAcceptableOrUnknown(data['outfit_id']!, _outfitIdMeta),
      );
    }
    if (data.containsKey('clothing_id')) {
      context.handle(
        _clothingIdMeta,
        clothingId.isAcceptableOrUnknown(data['clothing_id']!, _clothingIdMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WearEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WearEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      wornAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}worn_at'],
      )!,
      outfitId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outfit_id'],
      ),
      clothingId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clothing_id'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $WearEventsTable createAlias(String alias) {
    return $WearEventsTable(attachedDatabase, alias);
  }
}

class WearEvent extends DataClass implements Insertable<WearEvent> {
  final String id;
  final DateTime wornAt;
  final String? outfitId;
  final String? clothingId;
  final String? note;
  const WearEvent({
    required this.id,
    required this.wornAt,
    this.outfitId,
    this.clothingId,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['worn_at'] = Variable<DateTime>(wornAt);
    if (!nullToAbsent || outfitId != null) {
      map['outfit_id'] = Variable<String>(outfitId);
    }
    if (!nullToAbsent || clothingId != null) {
      map['clothing_id'] = Variable<String>(clothingId);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  WearEventsCompanion toCompanion(bool nullToAbsent) {
    return WearEventsCompanion(
      id: Value(id),
      wornAt: Value(wornAt),
      outfitId: outfitId == null && nullToAbsent
          ? const Value.absent()
          : Value(outfitId),
      clothingId: clothingId == null && nullToAbsent
          ? const Value.absent()
          : Value(clothingId),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory WearEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WearEvent(
      id: serializer.fromJson<String>(json['id']),
      wornAt: serializer.fromJson<DateTime>(json['wornAt']),
      outfitId: serializer.fromJson<String?>(json['outfitId']),
      clothingId: serializer.fromJson<String?>(json['clothingId']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'wornAt': serializer.toJson<DateTime>(wornAt),
      'outfitId': serializer.toJson<String?>(outfitId),
      'clothingId': serializer.toJson<String?>(clothingId),
      'note': serializer.toJson<String?>(note),
    };
  }

  WearEvent copyWith({
    String? id,
    DateTime? wornAt,
    Value<String?> outfitId = const Value.absent(),
    Value<String?> clothingId = const Value.absent(),
    Value<String?> note = const Value.absent(),
  }) => WearEvent(
    id: id ?? this.id,
    wornAt: wornAt ?? this.wornAt,
    outfitId: outfitId.present ? outfitId.value : this.outfitId,
    clothingId: clothingId.present ? clothingId.value : this.clothingId,
    note: note.present ? note.value : this.note,
  );
  WearEvent copyWithCompanion(WearEventsCompanion data) {
    return WearEvent(
      id: data.id.present ? data.id.value : this.id,
      wornAt: data.wornAt.present ? data.wornAt.value : this.wornAt,
      outfitId: data.outfitId.present ? data.outfitId.value : this.outfitId,
      clothingId: data.clothingId.present
          ? data.clothingId.value
          : this.clothingId,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WearEvent(')
          ..write('id: $id, ')
          ..write('wornAt: $wornAt, ')
          ..write('outfitId: $outfitId, ')
          ..write('clothingId: $clothingId, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, wornAt, outfitId, clothingId, note);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WearEvent &&
          other.id == this.id &&
          other.wornAt == this.wornAt &&
          other.outfitId == this.outfitId &&
          other.clothingId == this.clothingId &&
          other.note == this.note);
}

class WearEventsCompanion extends UpdateCompanion<WearEvent> {
  final Value<String> id;
  final Value<DateTime> wornAt;
  final Value<String?> outfitId;
  final Value<String?> clothingId;
  final Value<String?> note;
  final Value<int> rowid;
  const WearEventsCompanion({
    this.id = const Value.absent(),
    this.wornAt = const Value.absent(),
    this.outfitId = const Value.absent(),
    this.clothingId = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WearEventsCompanion.insert({
    required String id,
    required DateTime wornAt,
    this.outfitId = const Value.absent(),
    this.clothingId = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       wornAt = Value(wornAt);
  static Insertable<WearEvent> custom({
    Expression<String>? id,
    Expression<DateTime>? wornAt,
    Expression<String>? outfitId,
    Expression<String>? clothingId,
    Expression<String>? note,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (wornAt != null) 'worn_at': wornAt,
      if (outfitId != null) 'outfit_id': outfitId,
      if (clothingId != null) 'clothing_id': clothingId,
      if (note != null) 'note': note,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WearEventsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? wornAt,
    Value<String?>? outfitId,
    Value<String?>? clothingId,
    Value<String?>? note,
    Value<int>? rowid,
  }) {
    return WearEventsCompanion(
      id: id ?? this.id,
      wornAt: wornAt ?? this.wornAt,
      outfitId: outfitId ?? this.outfitId,
      clothingId: clothingId ?? this.clothingId,
      note: note ?? this.note,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (wornAt.present) {
      map['worn_at'] = Variable<DateTime>(wornAt.value);
    }
    if (outfitId.present) {
      map['outfit_id'] = Variable<String>(outfitId.value);
    }
    if (clothingId.present) {
      map['clothing_id'] = Variable<String>(clothingId.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WearEventsCompanion(')
          ..write('id: $id, ')
          ..write('wornAt: $wornAt, ')
          ..write('outfitId: $outfitId, ')
          ..write('clothingId: $clothingId, ')
          ..write('note: $note, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OutfitFeedbackEntriesTable extends OutfitFeedbackEntries
    with TableInfo<$OutfitFeedbackEntriesTable, OutfitFeedbackEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OutfitFeedbackEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<int> rating = GeneratedColumn<int>(
    'rating',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdsMeta = const VerificationMeta(
    'itemIds',
  );
  @override
  late final GeneratedColumn<String> itemIds = GeneratedColumn<String>(
    'item_ids',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reasonsMeta = const VerificationMeta(
    'reasons',
  );
  @override
  late final GeneratedColumn<String> reasons = GeneratedColumn<String>(
    'reasons',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outfitIdMeta = const VerificationMeta(
    'outfitId',
  );
  @override
  late final GeneratedColumn<String> outfitId = GeneratedColumn<String>(
    'outfit_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    rating,
    itemIds,
    reasons,
    outfitId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'outfit_feedback_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<OutfitFeedbackEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    } else if (isInserting) {
      context.missing(_ratingMeta);
    }
    if (data.containsKey('item_ids')) {
      context.handle(
        _itemIdsMeta,
        itemIds.isAcceptableOrUnknown(data['item_ids']!, _itemIdsMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdsMeta);
    }
    if (data.containsKey('reasons')) {
      context.handle(
        _reasonsMeta,
        reasons.isAcceptableOrUnknown(data['reasons']!, _reasonsMeta),
      );
    } else if (isInserting) {
      context.missing(_reasonsMeta);
    }
    if (data.containsKey('outfit_id')) {
      context.handle(
        _outfitIdMeta,
        outfitId.isAcceptableOrUnknown(data['outfit_id']!, _outfitIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OutfitFeedbackEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OutfitFeedbackEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rating'],
      )!,
      itemIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_ids'],
      )!,
      reasons: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reasons'],
      )!,
      outfitId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outfit_id'],
      ),
    );
  }

  @override
  $OutfitFeedbackEntriesTable createAlias(String alias) {
    return $OutfitFeedbackEntriesTable(attachedDatabase, alias);
  }
}

class OutfitFeedbackEntry extends DataClass
    implements Insertable<OutfitFeedbackEntry> {
  final String id;
  final DateTime createdAt;
  final int rating;
  final String itemIds;
  final String reasons;
  final String? outfitId;
  const OutfitFeedbackEntry({
    required this.id,
    required this.createdAt,
    required this.rating,
    required this.itemIds,
    required this.reasons,
    this.outfitId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['rating'] = Variable<int>(rating);
    map['item_ids'] = Variable<String>(itemIds);
    map['reasons'] = Variable<String>(reasons);
    if (!nullToAbsent || outfitId != null) {
      map['outfit_id'] = Variable<String>(outfitId);
    }
    return map;
  }

  OutfitFeedbackEntriesCompanion toCompanion(bool nullToAbsent) {
    return OutfitFeedbackEntriesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      rating: Value(rating),
      itemIds: Value(itemIds),
      reasons: Value(reasons),
      outfitId: outfitId == null && nullToAbsent
          ? const Value.absent()
          : Value(outfitId),
    );
  }

  factory OutfitFeedbackEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OutfitFeedbackEntry(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      rating: serializer.fromJson<int>(json['rating']),
      itemIds: serializer.fromJson<String>(json['itemIds']),
      reasons: serializer.fromJson<String>(json['reasons']),
      outfitId: serializer.fromJson<String?>(json['outfitId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'rating': serializer.toJson<int>(rating),
      'itemIds': serializer.toJson<String>(itemIds),
      'reasons': serializer.toJson<String>(reasons),
      'outfitId': serializer.toJson<String?>(outfitId),
    };
  }

  OutfitFeedbackEntry copyWith({
    String? id,
    DateTime? createdAt,
    int? rating,
    String? itemIds,
    String? reasons,
    Value<String?> outfitId = const Value.absent(),
  }) => OutfitFeedbackEntry(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    rating: rating ?? this.rating,
    itemIds: itemIds ?? this.itemIds,
    reasons: reasons ?? this.reasons,
    outfitId: outfitId.present ? outfitId.value : this.outfitId,
  );
  OutfitFeedbackEntry copyWithCompanion(OutfitFeedbackEntriesCompanion data) {
    return OutfitFeedbackEntry(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      rating: data.rating.present ? data.rating.value : this.rating,
      itemIds: data.itemIds.present ? data.itemIds.value : this.itemIds,
      reasons: data.reasons.present ? data.reasons.value : this.reasons,
      outfitId: data.outfitId.present ? data.outfitId.value : this.outfitId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OutfitFeedbackEntry(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('rating: $rating, ')
          ..write('itemIds: $itemIds, ')
          ..write('reasons: $reasons, ')
          ..write('outfitId: $outfitId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, createdAt, rating, itemIds, reasons, outfitId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OutfitFeedbackEntry &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.rating == this.rating &&
          other.itemIds == this.itemIds &&
          other.reasons == this.reasons &&
          other.outfitId == this.outfitId);
}

class OutfitFeedbackEntriesCompanion
    extends UpdateCompanion<OutfitFeedbackEntry> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<int> rating;
  final Value<String> itemIds;
  final Value<String> reasons;
  final Value<String?> outfitId;
  final Value<int> rowid;
  const OutfitFeedbackEntriesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rating = const Value.absent(),
    this.itemIds = const Value.absent(),
    this.reasons = const Value.absent(),
    this.outfitId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OutfitFeedbackEntriesCompanion.insert({
    required String id,
    required DateTime createdAt,
    required int rating,
    required String itemIds,
    required String reasons,
    this.outfitId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       rating = Value(rating),
       itemIds = Value(itemIds),
       reasons = Value(reasons);
  static Insertable<OutfitFeedbackEntry> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<int>? rating,
    Expression<String>? itemIds,
    Expression<String>? reasons,
    Expression<String>? outfitId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (rating != null) 'rating': rating,
      if (itemIds != null) 'item_ids': itemIds,
      if (reasons != null) 'reasons': reasons,
      if (outfitId != null) 'outfit_id': outfitId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OutfitFeedbackEntriesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<int>? rating,
    Value<String>? itemIds,
    Value<String>? reasons,
    Value<String?>? outfitId,
    Value<int>? rowid,
  }) {
    return OutfitFeedbackEntriesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      rating: rating ?? this.rating,
      itemIds: itemIds ?? this.itemIds,
      reasons: reasons ?? this.reasons,
      outfitId: outfitId ?? this.outfitId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rating.present) {
      map['rating'] = Variable<int>(rating.value);
    }
    if (itemIds.present) {
      map['item_ids'] = Variable<String>(itemIds.value);
    }
    if (reasons.present) {
      map['reasons'] = Variable<String>(reasons.value);
    }
    if (outfitId.present) {
      map['outfit_id'] = Variable<String>(outfitId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OutfitFeedbackEntriesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('rating: $rating, ')
          ..write('itemIds: $itemIds, ')
          ..write('reasons: $reasons, ')
          ..write('outfitId: $outfitId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OutfitPlansTable extends OutfitPlans
    with TableInfo<$OutfitPlansTable, OutfitPlan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OutfitPlansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _plannedForMeta = const VerificationMeta(
    'plannedFor',
  );
  @override
  late final GeneratedColumn<DateTime> plannedFor = GeneratedColumn<DateTime>(
    'planned_for',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outfitIdMeta = const VerificationMeta(
    'outfitId',
  );
  @override
  late final GeneratedColumn<String> outfitId = GeneratedColumn<String>(
    'outfit_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weatherLocationMeta = const VerificationMeta(
    'weatherLocation',
  );
  @override
  late final GeneratedColumn<String> weatherLocation = GeneratedColumn<String>(
    'weather_location',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _minTemperatureMeta = const VerificationMeta(
    'minTemperature',
  );
  @override
  late final GeneratedColumn<double> minTemperature = GeneratedColumn<double>(
    'min_temperature',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _maxTemperatureMeta = const VerificationMeta(
    'maxTemperature',
  );
  @override
  late final GeneratedColumn<double> maxTemperature = GeneratedColumn<double>(
    'max_temperature',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weatherCodeMeta = const VerificationMeta(
    'weatherCode',
  );
  @override
  late final GeneratedColumn<int> weatherCode = GeneratedColumn<int>(
    'weather_code',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    plannedFor,
    outfitId,
    note,
    weatherLocation,
    minTemperature,
    maxTemperature,
    weatherCode,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'outfit_plans';
  @override
  VerificationContext validateIntegrity(
    Insertable<OutfitPlan> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('planned_for')) {
      context.handle(
        _plannedForMeta,
        plannedFor.isAcceptableOrUnknown(data['planned_for']!, _plannedForMeta),
      );
    } else if (isInserting) {
      context.missing(_plannedForMeta);
    }
    if (data.containsKey('outfit_id')) {
      context.handle(
        _outfitIdMeta,
        outfitId.isAcceptableOrUnknown(data['outfit_id']!, _outfitIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outfitIdMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('weather_location')) {
      context.handle(
        _weatherLocationMeta,
        weatherLocation.isAcceptableOrUnknown(
          data['weather_location']!,
          _weatherLocationMeta,
        ),
      );
    }
    if (data.containsKey('min_temperature')) {
      context.handle(
        _minTemperatureMeta,
        minTemperature.isAcceptableOrUnknown(
          data['min_temperature']!,
          _minTemperatureMeta,
        ),
      );
    }
    if (data.containsKey('max_temperature')) {
      context.handle(
        _maxTemperatureMeta,
        maxTemperature.isAcceptableOrUnknown(
          data['max_temperature']!,
          _maxTemperatureMeta,
        ),
      );
    }
    if (data.containsKey('weather_code')) {
      context.handle(
        _weatherCodeMeta,
        weatherCode.isAcceptableOrUnknown(
          data['weather_code']!,
          _weatherCodeMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OutfitPlan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OutfitPlan(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      plannedFor: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}planned_for'],
      )!,
      outfitId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outfit_id'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      weatherLocation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weather_location'],
      ),
      minTemperature: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}min_temperature'],
      ),
      maxTemperature: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}max_temperature'],
      ),
      weatherCode: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weather_code'],
      ),
    );
  }

  @override
  $OutfitPlansTable createAlias(String alias) {
    return $OutfitPlansTable(attachedDatabase, alias);
  }
}

class OutfitPlan extends DataClass implements Insertable<OutfitPlan> {
  final String id;
  final DateTime createdAt;
  final DateTime plannedFor;
  final String outfitId;
  final String? note;
  final String? weatherLocation;
  final double? minTemperature;
  final double? maxTemperature;
  final int? weatherCode;
  const OutfitPlan({
    required this.id,
    required this.createdAt,
    required this.plannedFor,
    required this.outfitId,
    this.note,
    this.weatherLocation,
    this.minTemperature,
    this.maxTemperature,
    this.weatherCode,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['planned_for'] = Variable<DateTime>(plannedFor);
    map['outfit_id'] = Variable<String>(outfitId);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || weatherLocation != null) {
      map['weather_location'] = Variable<String>(weatherLocation);
    }
    if (!nullToAbsent || minTemperature != null) {
      map['min_temperature'] = Variable<double>(minTemperature);
    }
    if (!nullToAbsent || maxTemperature != null) {
      map['max_temperature'] = Variable<double>(maxTemperature);
    }
    if (!nullToAbsent || weatherCode != null) {
      map['weather_code'] = Variable<int>(weatherCode);
    }
    return map;
  }

  OutfitPlansCompanion toCompanion(bool nullToAbsent) {
    return OutfitPlansCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      plannedFor: Value(plannedFor),
      outfitId: Value(outfitId),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      weatherLocation: weatherLocation == null && nullToAbsent
          ? const Value.absent()
          : Value(weatherLocation),
      minTemperature: minTemperature == null && nullToAbsent
          ? const Value.absent()
          : Value(minTemperature),
      maxTemperature: maxTemperature == null && nullToAbsent
          ? const Value.absent()
          : Value(maxTemperature),
      weatherCode: weatherCode == null && nullToAbsent
          ? const Value.absent()
          : Value(weatherCode),
    );
  }

  factory OutfitPlan.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OutfitPlan(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      plannedFor: serializer.fromJson<DateTime>(json['plannedFor']),
      outfitId: serializer.fromJson<String>(json['outfitId']),
      note: serializer.fromJson<String?>(json['note']),
      weatherLocation: serializer.fromJson<String?>(json['weatherLocation']),
      minTemperature: serializer.fromJson<double?>(json['minTemperature']),
      maxTemperature: serializer.fromJson<double?>(json['maxTemperature']),
      weatherCode: serializer.fromJson<int?>(json['weatherCode']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'plannedFor': serializer.toJson<DateTime>(plannedFor),
      'outfitId': serializer.toJson<String>(outfitId),
      'note': serializer.toJson<String?>(note),
      'weatherLocation': serializer.toJson<String?>(weatherLocation),
      'minTemperature': serializer.toJson<double?>(minTemperature),
      'maxTemperature': serializer.toJson<double?>(maxTemperature),
      'weatherCode': serializer.toJson<int?>(weatherCode),
    };
  }

  OutfitPlan copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? plannedFor,
    String? outfitId,
    Value<String?> note = const Value.absent(),
    Value<String?> weatherLocation = const Value.absent(),
    Value<double?> minTemperature = const Value.absent(),
    Value<double?> maxTemperature = const Value.absent(),
    Value<int?> weatherCode = const Value.absent(),
  }) => OutfitPlan(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    plannedFor: plannedFor ?? this.plannedFor,
    outfitId: outfitId ?? this.outfitId,
    note: note.present ? note.value : this.note,
    weatherLocation: weatherLocation.present
        ? weatherLocation.value
        : this.weatherLocation,
    minTemperature: minTemperature.present
        ? minTemperature.value
        : this.minTemperature,
    maxTemperature: maxTemperature.present
        ? maxTemperature.value
        : this.maxTemperature,
    weatherCode: weatherCode.present ? weatherCode.value : this.weatherCode,
  );
  OutfitPlan copyWithCompanion(OutfitPlansCompanion data) {
    return OutfitPlan(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      plannedFor: data.plannedFor.present
          ? data.plannedFor.value
          : this.plannedFor,
      outfitId: data.outfitId.present ? data.outfitId.value : this.outfitId,
      note: data.note.present ? data.note.value : this.note,
      weatherLocation: data.weatherLocation.present
          ? data.weatherLocation.value
          : this.weatherLocation,
      minTemperature: data.minTemperature.present
          ? data.minTemperature.value
          : this.minTemperature,
      maxTemperature: data.maxTemperature.present
          ? data.maxTemperature.value
          : this.maxTemperature,
      weatherCode: data.weatherCode.present
          ? data.weatherCode.value
          : this.weatherCode,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OutfitPlan(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('plannedFor: $plannedFor, ')
          ..write('outfitId: $outfitId, ')
          ..write('note: $note, ')
          ..write('weatherLocation: $weatherLocation, ')
          ..write('minTemperature: $minTemperature, ')
          ..write('maxTemperature: $maxTemperature, ')
          ..write('weatherCode: $weatherCode')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    plannedFor,
    outfitId,
    note,
    weatherLocation,
    minTemperature,
    maxTemperature,
    weatherCode,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OutfitPlan &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.plannedFor == this.plannedFor &&
          other.outfitId == this.outfitId &&
          other.note == this.note &&
          other.weatherLocation == this.weatherLocation &&
          other.minTemperature == this.minTemperature &&
          other.maxTemperature == this.maxTemperature &&
          other.weatherCode == this.weatherCode);
}

class OutfitPlansCompanion extends UpdateCompanion<OutfitPlan> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> plannedFor;
  final Value<String> outfitId;
  final Value<String?> note;
  final Value<String?> weatherLocation;
  final Value<double?> minTemperature;
  final Value<double?> maxTemperature;
  final Value<int?> weatherCode;
  final Value<int> rowid;
  const OutfitPlansCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.plannedFor = const Value.absent(),
    this.outfitId = const Value.absent(),
    this.note = const Value.absent(),
    this.weatherLocation = const Value.absent(),
    this.minTemperature = const Value.absent(),
    this.maxTemperature = const Value.absent(),
    this.weatherCode = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OutfitPlansCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime plannedFor,
    required String outfitId,
    this.note = const Value.absent(),
    this.weatherLocation = const Value.absent(),
    this.minTemperature = const Value.absent(),
    this.maxTemperature = const Value.absent(),
    this.weatherCode = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       plannedFor = Value(plannedFor),
       outfitId = Value(outfitId);
  static Insertable<OutfitPlan> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? plannedFor,
    Expression<String>? outfitId,
    Expression<String>? note,
    Expression<String>? weatherLocation,
    Expression<double>? minTemperature,
    Expression<double>? maxTemperature,
    Expression<int>? weatherCode,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (plannedFor != null) 'planned_for': plannedFor,
      if (outfitId != null) 'outfit_id': outfitId,
      if (note != null) 'note': note,
      if (weatherLocation != null) 'weather_location': weatherLocation,
      if (minTemperature != null) 'min_temperature': minTemperature,
      if (maxTemperature != null) 'max_temperature': maxTemperature,
      if (weatherCode != null) 'weather_code': weatherCode,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OutfitPlansCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? plannedFor,
    Value<String>? outfitId,
    Value<String?>? note,
    Value<String?>? weatherLocation,
    Value<double?>? minTemperature,
    Value<double?>? maxTemperature,
    Value<int?>? weatherCode,
    Value<int>? rowid,
  }) {
    return OutfitPlansCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      plannedFor: plannedFor ?? this.plannedFor,
      outfitId: outfitId ?? this.outfitId,
      note: note ?? this.note,
      weatherLocation: weatherLocation ?? this.weatherLocation,
      minTemperature: minTemperature ?? this.minTemperature,
      maxTemperature: maxTemperature ?? this.maxTemperature,
      weatherCode: weatherCode ?? this.weatherCode,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (plannedFor.present) {
      map['planned_for'] = Variable<DateTime>(plannedFor.value);
    }
    if (outfitId.present) {
      map['outfit_id'] = Variable<String>(outfitId.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (weatherLocation.present) {
      map['weather_location'] = Variable<String>(weatherLocation.value);
    }
    if (minTemperature.present) {
      map['min_temperature'] = Variable<double>(minTemperature.value);
    }
    if (maxTemperature.present) {
      map['max_temperature'] = Variable<double>(maxTemperature.value);
    }
    if (weatherCode.present) {
      map['weather_code'] = Variable<int>(weatherCode.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OutfitPlansCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('plannedFor: $plannedFor, ')
          ..write('outfitId: $outfitId, ')
          ..write('note: $note, ')
          ..write('weatherLocation: $weatherLocation, ')
          ..write('minTemperature: $minTemperature, ')
          ..write('maxTemperature: $maxTemperature, ')
          ..write('weatherCode: $weatherCode, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PackingListsTable extends PackingLists
    with TableInfo<$PackingListsTable, PackingList> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PackingListsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _climateMeta = const VerificationMeta(
    'climate',
  );
  @override
  late final GeneratedColumn<String> climate = GeneratedColumn<String>(
    'climate',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _occasionsMeta = const VerificationMeta(
    'occasions',
  );
  @override
  late final GeneratedColumn<String> occasions = GeneratedColumn<String>(
    'occasions',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maxItemsMeta = const VerificationMeta(
    'maxItems',
  );
  @override
  late final GeneratedColumn<int> maxItems = GeneratedColumn<int>(
    'max_items',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdsMeta = const VerificationMeta(
    'itemIds',
  );
  @override
  late final GeneratedColumn<String> itemIds = GeneratedColumn<String>(
    'item_ids',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    name,
    startDate,
    endDate,
    climate,
    occasions,
    maxItems,
    itemIds,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'packing_lists';
  @override
  VerificationContext validateIntegrity(
    Insertable<PackingList> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    } else if (isInserting) {
      context.missing(_endDateMeta);
    }
    if (data.containsKey('climate')) {
      context.handle(
        _climateMeta,
        climate.isAcceptableOrUnknown(data['climate']!, _climateMeta),
      );
    } else if (isInserting) {
      context.missing(_climateMeta);
    }
    if (data.containsKey('occasions')) {
      context.handle(
        _occasionsMeta,
        occasions.isAcceptableOrUnknown(data['occasions']!, _occasionsMeta),
      );
    } else if (isInserting) {
      context.missing(_occasionsMeta);
    }
    if (data.containsKey('max_items')) {
      context.handle(
        _maxItemsMeta,
        maxItems.isAcceptableOrUnknown(data['max_items']!, _maxItemsMeta),
      );
    } else if (isInserting) {
      context.missing(_maxItemsMeta);
    }
    if (data.containsKey('item_ids')) {
      context.handle(
        _itemIdsMeta,
        itemIds.isAcceptableOrUnknown(data['item_ids']!, _itemIdsMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PackingList map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PackingList(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      )!,
      climate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}climate'],
      )!,
      occasions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}occasions'],
      )!,
      maxItems: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_items'],
      )!,
      itemIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_ids'],
      )!,
    );
  }

  @override
  $PackingListsTable createAlias(String alias) {
    return $PackingListsTable(attachedDatabase, alias);
  }
}

class PackingList extends DataClass implements Insertable<PackingList> {
  final String id;
  final DateTime createdAt;
  final String name;
  final DateTime startDate;
  final DateTime endDate;
  final String climate;
  final String occasions;
  final int maxItems;
  final String itemIds;
  const PackingList({
    required this.id,
    required this.createdAt,
    required this.name,
    required this.startDate,
    required this.endDate,
    required this.climate,
    required this.occasions,
    required this.maxItems,
    required this.itemIds,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['name'] = Variable<String>(name);
    map['start_date'] = Variable<DateTime>(startDate);
    map['end_date'] = Variable<DateTime>(endDate);
    map['climate'] = Variable<String>(climate);
    map['occasions'] = Variable<String>(occasions);
    map['max_items'] = Variable<int>(maxItems);
    map['item_ids'] = Variable<String>(itemIds);
    return map;
  }

  PackingListsCompanion toCompanion(bool nullToAbsent) {
    return PackingListsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      name: Value(name),
      startDate: Value(startDate),
      endDate: Value(endDate),
      climate: Value(climate),
      occasions: Value(occasions),
      maxItems: Value(maxItems),
      itemIds: Value(itemIds),
    );
  }

  factory PackingList.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PackingList(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      name: serializer.fromJson<String>(json['name']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime>(json['endDate']),
      climate: serializer.fromJson<String>(json['climate']),
      occasions: serializer.fromJson<String>(json['occasions']),
      maxItems: serializer.fromJson<int>(json['maxItems']),
      itemIds: serializer.fromJson<String>(json['itemIds']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'name': serializer.toJson<String>(name),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime>(endDate),
      'climate': serializer.toJson<String>(climate),
      'occasions': serializer.toJson<String>(occasions),
      'maxItems': serializer.toJson<int>(maxItems),
      'itemIds': serializer.toJson<String>(itemIds),
    };
  }

  PackingList copyWith({
    String? id,
    DateTime? createdAt,
    String? name,
    DateTime? startDate,
    DateTime? endDate,
    String? climate,
    String? occasions,
    int? maxItems,
    String? itemIds,
  }) => PackingList(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    name: name ?? this.name,
    startDate: startDate ?? this.startDate,
    endDate: endDate ?? this.endDate,
    climate: climate ?? this.climate,
    occasions: occasions ?? this.occasions,
    maxItems: maxItems ?? this.maxItems,
    itemIds: itemIds ?? this.itemIds,
  );
  PackingList copyWithCompanion(PackingListsCompanion data) {
    return PackingList(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      name: data.name.present ? data.name.value : this.name,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      climate: data.climate.present ? data.climate.value : this.climate,
      occasions: data.occasions.present ? data.occasions.value : this.occasions,
      maxItems: data.maxItems.present ? data.maxItems.value : this.maxItems,
      itemIds: data.itemIds.present ? data.itemIds.value : this.itemIds,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PackingList(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('name: $name, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('climate: $climate, ')
          ..write('occasions: $occasions, ')
          ..write('maxItems: $maxItems, ')
          ..write('itemIds: $itemIds')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    name,
    startDate,
    endDate,
    climate,
    occasions,
    maxItems,
    itemIds,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PackingList &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.name == this.name &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.climate == this.climate &&
          other.occasions == this.occasions &&
          other.maxItems == this.maxItems &&
          other.itemIds == this.itemIds);
}

class PackingListsCompanion extends UpdateCompanion<PackingList> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<String> name;
  final Value<DateTime> startDate;
  final Value<DateTime> endDate;
  final Value<String> climate;
  final Value<String> occasions;
  final Value<int> maxItems;
  final Value<String> itemIds;
  final Value<int> rowid;
  const PackingListsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.name = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.climate = const Value.absent(),
    this.occasions = const Value.absent(),
    this.maxItems = const Value.absent(),
    this.itemIds = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PackingListsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required String name,
    required DateTime startDate,
    required DateTime endDate,
    required String climate,
    required String occasions,
    required int maxItems,
    required String itemIds,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       name = Value(name),
       startDate = Value(startDate),
       endDate = Value(endDate),
       climate = Value(climate),
       occasions = Value(occasions),
       maxItems = Value(maxItems),
       itemIds = Value(itemIds);
  static Insertable<PackingList> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<String>? name,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<String>? climate,
    Expression<String>? occasions,
    Expression<int>? maxItems,
    Expression<String>? itemIds,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (name != null) 'name': name,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (climate != null) 'climate': climate,
      if (occasions != null) 'occasions': occasions,
      if (maxItems != null) 'max_items': maxItems,
      if (itemIds != null) 'item_ids': itemIds,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PackingListsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<String>? name,
    Value<DateTime>? startDate,
    Value<DateTime>? endDate,
    Value<String>? climate,
    Value<String>? occasions,
    Value<int>? maxItems,
    Value<String>? itemIds,
    Value<int>? rowid,
  }) {
    return PackingListsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      name: name ?? this.name,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      climate: climate ?? this.climate,
      occasions: occasions ?? this.occasions,
      maxItems: maxItems ?? this.maxItems,
      itemIds: itemIds ?? this.itemIds,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (climate.present) {
      map['climate'] = Variable<String>(climate.value);
    }
    if (occasions.present) {
      map['occasions'] = Variable<String>(occasions.value);
    }
    if (maxItems.present) {
      map['max_items'] = Variable<int>(maxItems.value);
    }
    if (itemIds.present) {
      map['item_ids'] = Variable<String>(itemIds.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PackingListsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('name: $name, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('climate: $climate, ')
          ..write('occasions: $occasions, ')
          ..write('maxItems: $maxItems, ')
          ..write('itemIds: $itemIds, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsEntriesTable extends AppSettingsEntries
    with TableInfo<$AppSettingsEntriesTable, AppSettingsEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSettingsEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppSettingsEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSettingsEntry(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AppSettingsEntriesTable createAlias(String alias) {
    return $AppSettingsEntriesTable(attachedDatabase, alias);
  }
}

class AppSettingsEntry extends DataClass
    implements Insertable<AppSettingsEntry> {
  final String key;
  final String value;
  final DateTime updatedAt;
  const AppSettingsEntry({
    required this.key,
    required this.value,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AppSettingsEntriesCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsEntriesCompanion(
      key: Value(key),
      value: Value(value),
      updatedAt: Value(updatedAt),
    );
  }

  factory AppSettingsEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSettingsEntry(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  AppSettingsEntry copyWith({
    String? key,
    String? value,
    DateTime? updatedAt,
  }) => AppSettingsEntry(
    key: key ?? this.key,
    value: value ?? this.value,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AppSettingsEntry copyWithCompanion(AppSettingsEntriesCompanion data) {
    return AppSettingsEntry(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsEntry(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSettingsEntry &&
          other.key == this.key &&
          other.value == this.value &&
          other.updatedAt == this.updatedAt);
}

class AppSettingsEntriesCompanion extends UpdateCompanion<AppSettingsEntry> {
  final Value<String> key;
  final Value<String> value;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const AppSettingsEntriesCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsEntriesCompanion.insert({
    required String key,
    required String value,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value),
       updatedAt = Value(updatedAt);
  static Insertable<AppSettingsEntry> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsEntriesCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return AppSettingsEntriesCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsEntriesCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ClothingItemsTable clothingItems = $ClothingItemsTable(this);
  late final $OutfitsTable outfits = $OutfitsTable(this);
  late final $OutfitItemsTable outfitItems = $OutfitItemsTable(this);
  late final $WearEventsTable wearEvents = $WearEventsTable(this);
  late final $OutfitFeedbackEntriesTable outfitFeedbackEntries =
      $OutfitFeedbackEntriesTable(this);
  late final $OutfitPlansTable outfitPlans = $OutfitPlansTable(this);
  late final $PackingListsTable packingLists = $PackingListsTable(this);
  late final $AppSettingsEntriesTable appSettingsEntries =
      $AppSettingsEntriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    clothingItems,
    outfits,
    outfitItems,
    wearEvents,
    outfitFeedbackEntries,
    outfitPlans,
    packingLists,
    appSettingsEntries,
  ];
}

typedef $$ClothingItemsTableCreateCompanionBuilder =
    ClothingItemsCompanion Function({
      required String id,
      required DateTime createdAt,
      required DateTime updatedAt,
      required String name,
      required String category,
      Value<String?> subCategory,
      Value<String?> description,
      Value<String?> userNotes,
      required String primaryColors,
      required String secondaryColors,
      required String styleTags,
      required String seasonTags,
      required String occasionTags,
      Value<int?> warmthLevel,
      Value<int?> formality,
      Value<String?> fit,
      required String materials,
      Value<String?> pattern,
      required String imagePathOriginal,
      Value<String?> fitPhotoPath,
      Value<String?> fitObservation,
      Value<String?> imagePathCutout,
      Value<String?> thumbnailPath,
      required String classificationStatus,
      Value<String?> classificationError,
      Value<String> backgroundRemovalStatus,
      Value<String?> backgroundRemovalError,
      Value<int> backgroundRemovalAttempts,
      Value<bool> isFavorite,
      Value<String> availability,
      Value<DateTime?> archivedAt,
      Value<int> rowid,
    });
typedef $$ClothingItemsTableUpdateCompanionBuilder =
    ClothingItemsCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<String> name,
      Value<String> category,
      Value<String?> subCategory,
      Value<String?> description,
      Value<String?> userNotes,
      Value<String> primaryColors,
      Value<String> secondaryColors,
      Value<String> styleTags,
      Value<String> seasonTags,
      Value<String> occasionTags,
      Value<int?> warmthLevel,
      Value<int?> formality,
      Value<String?> fit,
      Value<String> materials,
      Value<String?> pattern,
      Value<String> imagePathOriginal,
      Value<String?> fitPhotoPath,
      Value<String?> fitObservation,
      Value<String?> imagePathCutout,
      Value<String?> thumbnailPath,
      Value<String> classificationStatus,
      Value<String?> classificationError,
      Value<String> backgroundRemovalStatus,
      Value<String?> backgroundRemovalError,
      Value<int> backgroundRemovalAttempts,
      Value<bool> isFavorite,
      Value<String> availability,
      Value<DateTime?> archivedAt,
      Value<int> rowid,
    });

class $$ClothingItemsTableFilterComposer
    extends Composer<_$AppDatabase, $ClothingItemsTable> {
  $$ClothingItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subCategory => $composableBuilder(
    column: $table.subCategory,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userNotes => $composableBuilder(
    column: $table.userNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get primaryColors => $composableBuilder(
    column: $table.primaryColors,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get secondaryColors => $composableBuilder(
    column: $table.secondaryColors,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get styleTags => $composableBuilder(
    column: $table.styleTags,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get seasonTags => $composableBuilder(
    column: $table.seasonTags,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get occasionTags => $composableBuilder(
    column: $table.occasionTags,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get warmthLevel => $composableBuilder(
    column: $table.warmthLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get formality => $composableBuilder(
    column: $table.formality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fit => $composableBuilder(
    column: $table.fit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get materials => $composableBuilder(
    column: $table.materials,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pattern => $composableBuilder(
    column: $table.pattern,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePathOriginal => $composableBuilder(
    column: $table.imagePathOriginal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fitPhotoPath => $composableBuilder(
    column: $table.fitPhotoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fitObservation => $composableBuilder(
    column: $table.fitObservation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePathCutout => $composableBuilder(
    column: $table.imagePathCutout,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get thumbnailPath => $composableBuilder(
    column: $table.thumbnailPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get classificationStatus => $composableBuilder(
    column: $table.classificationStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get classificationError => $composableBuilder(
    column: $table.classificationError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get backgroundRemovalStatus => $composableBuilder(
    column: $table.backgroundRemovalStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get backgroundRemovalError => $composableBuilder(
    column: $table.backgroundRemovalError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get backgroundRemovalAttempts => $composableBuilder(
    column: $table.backgroundRemovalAttempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get availability => $composableBuilder(
    column: $table.availability,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ClothingItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $ClothingItemsTable> {
  $$ClothingItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subCategory => $composableBuilder(
    column: $table.subCategory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userNotes => $composableBuilder(
    column: $table.userNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get primaryColors => $composableBuilder(
    column: $table.primaryColors,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get secondaryColors => $composableBuilder(
    column: $table.secondaryColors,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get styleTags => $composableBuilder(
    column: $table.styleTags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get seasonTags => $composableBuilder(
    column: $table.seasonTags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get occasionTags => $composableBuilder(
    column: $table.occasionTags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get warmthLevel => $composableBuilder(
    column: $table.warmthLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get formality => $composableBuilder(
    column: $table.formality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fit => $composableBuilder(
    column: $table.fit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get materials => $composableBuilder(
    column: $table.materials,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pattern => $composableBuilder(
    column: $table.pattern,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePathOriginal => $composableBuilder(
    column: $table.imagePathOriginal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fitPhotoPath => $composableBuilder(
    column: $table.fitPhotoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fitObservation => $composableBuilder(
    column: $table.fitObservation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePathCutout => $composableBuilder(
    column: $table.imagePathCutout,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get thumbnailPath => $composableBuilder(
    column: $table.thumbnailPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get classificationStatus => $composableBuilder(
    column: $table.classificationStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get classificationError => $composableBuilder(
    column: $table.classificationError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get backgroundRemovalStatus => $composableBuilder(
    column: $table.backgroundRemovalStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get backgroundRemovalError => $composableBuilder(
    column: $table.backgroundRemovalError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get backgroundRemovalAttempts => $composableBuilder(
    column: $table.backgroundRemovalAttempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get availability => $composableBuilder(
    column: $table.availability,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ClothingItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClothingItemsTable> {
  $$ClothingItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get subCategory => $composableBuilder(
    column: $table.subCategory,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get userNotes =>
      $composableBuilder(column: $table.userNotes, builder: (column) => column);

  GeneratedColumn<String> get primaryColors => $composableBuilder(
    column: $table.primaryColors,
    builder: (column) => column,
  );

  GeneratedColumn<String> get secondaryColors => $composableBuilder(
    column: $table.secondaryColors,
    builder: (column) => column,
  );

  GeneratedColumn<String> get styleTags =>
      $composableBuilder(column: $table.styleTags, builder: (column) => column);

  GeneratedColumn<String> get seasonTags => $composableBuilder(
    column: $table.seasonTags,
    builder: (column) => column,
  );

  GeneratedColumn<String> get occasionTags => $composableBuilder(
    column: $table.occasionTags,
    builder: (column) => column,
  );

  GeneratedColumn<int> get warmthLevel => $composableBuilder(
    column: $table.warmthLevel,
    builder: (column) => column,
  );

  GeneratedColumn<int> get formality =>
      $composableBuilder(column: $table.formality, builder: (column) => column);

  GeneratedColumn<String> get fit =>
      $composableBuilder(column: $table.fit, builder: (column) => column);

  GeneratedColumn<String> get materials =>
      $composableBuilder(column: $table.materials, builder: (column) => column);

  GeneratedColumn<String> get pattern =>
      $composableBuilder(column: $table.pattern, builder: (column) => column);

  GeneratedColumn<String> get imagePathOriginal => $composableBuilder(
    column: $table.imagePathOriginal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fitPhotoPath => $composableBuilder(
    column: $table.fitPhotoPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fitObservation => $composableBuilder(
    column: $table.fitObservation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imagePathCutout => $composableBuilder(
    column: $table.imagePathCutout,
    builder: (column) => column,
  );

  GeneratedColumn<String> get thumbnailPath => $composableBuilder(
    column: $table.thumbnailPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get classificationStatus => $composableBuilder(
    column: $table.classificationStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get classificationError => $composableBuilder(
    column: $table.classificationError,
    builder: (column) => column,
  );

  GeneratedColumn<String> get backgroundRemovalStatus => $composableBuilder(
    column: $table.backgroundRemovalStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get backgroundRemovalError => $composableBuilder(
    column: $table.backgroundRemovalError,
    builder: (column) => column,
  );

  GeneratedColumn<int> get backgroundRemovalAttempts => $composableBuilder(
    column: $table.backgroundRemovalAttempts,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => column,
  );

  GeneratedColumn<String> get availability => $composableBuilder(
    column: $table.availability,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => column,
  );
}

class $$ClothingItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClothingItemsTable,
          ClothingItem,
          $$ClothingItemsTableFilterComposer,
          $$ClothingItemsTableOrderingComposer,
          $$ClothingItemsTableAnnotationComposer,
          $$ClothingItemsTableCreateCompanionBuilder,
          $$ClothingItemsTableUpdateCompanionBuilder,
          (
            ClothingItem,
            BaseReferences<_$AppDatabase, $ClothingItemsTable, ClothingItem>,
          ),
          ClothingItem,
          PrefetchHooks Function()
        > {
  $$ClothingItemsTableTableManager(_$AppDatabase db, $ClothingItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClothingItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClothingItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClothingItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String?> subCategory = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> userNotes = const Value.absent(),
                Value<String> primaryColors = const Value.absent(),
                Value<String> secondaryColors = const Value.absent(),
                Value<String> styleTags = const Value.absent(),
                Value<String> seasonTags = const Value.absent(),
                Value<String> occasionTags = const Value.absent(),
                Value<int?> warmthLevel = const Value.absent(),
                Value<int?> formality = const Value.absent(),
                Value<String?> fit = const Value.absent(),
                Value<String> materials = const Value.absent(),
                Value<String?> pattern = const Value.absent(),
                Value<String> imagePathOriginal = const Value.absent(),
                Value<String?> fitPhotoPath = const Value.absent(),
                Value<String?> fitObservation = const Value.absent(),
                Value<String?> imagePathCutout = const Value.absent(),
                Value<String?> thumbnailPath = const Value.absent(),
                Value<String> classificationStatus = const Value.absent(),
                Value<String?> classificationError = const Value.absent(),
                Value<String> backgroundRemovalStatus = const Value.absent(),
                Value<String?> backgroundRemovalError = const Value.absent(),
                Value<int> backgroundRemovalAttempts = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<String> availability = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClothingItemsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                name: name,
                category: category,
                subCategory: subCategory,
                description: description,
                userNotes: userNotes,
                primaryColors: primaryColors,
                secondaryColors: secondaryColors,
                styleTags: styleTags,
                seasonTags: seasonTags,
                occasionTags: occasionTags,
                warmthLevel: warmthLevel,
                formality: formality,
                fit: fit,
                materials: materials,
                pattern: pattern,
                imagePathOriginal: imagePathOriginal,
                fitPhotoPath: fitPhotoPath,
                fitObservation: fitObservation,
                imagePathCutout: imagePathCutout,
                thumbnailPath: thumbnailPath,
                classificationStatus: classificationStatus,
                classificationError: classificationError,
                backgroundRemovalStatus: backgroundRemovalStatus,
                backgroundRemovalError: backgroundRemovalError,
                backgroundRemovalAttempts: backgroundRemovalAttempts,
                isFavorite: isFavorite,
                availability: availability,
                archivedAt: archivedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                required String name,
                required String category,
                Value<String?> subCategory = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> userNotes = const Value.absent(),
                required String primaryColors,
                required String secondaryColors,
                required String styleTags,
                required String seasonTags,
                required String occasionTags,
                Value<int?> warmthLevel = const Value.absent(),
                Value<int?> formality = const Value.absent(),
                Value<String?> fit = const Value.absent(),
                required String materials,
                Value<String?> pattern = const Value.absent(),
                required String imagePathOriginal,
                Value<String?> fitPhotoPath = const Value.absent(),
                Value<String?> fitObservation = const Value.absent(),
                Value<String?> imagePathCutout = const Value.absent(),
                Value<String?> thumbnailPath = const Value.absent(),
                required String classificationStatus,
                Value<String?> classificationError = const Value.absent(),
                Value<String> backgroundRemovalStatus = const Value.absent(),
                Value<String?> backgroundRemovalError = const Value.absent(),
                Value<int> backgroundRemovalAttempts = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<String> availability = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClothingItemsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                name: name,
                category: category,
                subCategory: subCategory,
                description: description,
                userNotes: userNotes,
                primaryColors: primaryColors,
                secondaryColors: secondaryColors,
                styleTags: styleTags,
                seasonTags: seasonTags,
                occasionTags: occasionTags,
                warmthLevel: warmthLevel,
                formality: formality,
                fit: fit,
                materials: materials,
                pattern: pattern,
                imagePathOriginal: imagePathOriginal,
                fitPhotoPath: fitPhotoPath,
                fitObservation: fitObservation,
                imagePathCutout: imagePathCutout,
                thumbnailPath: thumbnailPath,
                classificationStatus: classificationStatus,
                classificationError: classificationError,
                backgroundRemovalStatus: backgroundRemovalStatus,
                backgroundRemovalError: backgroundRemovalError,
                backgroundRemovalAttempts: backgroundRemovalAttempts,
                isFavorite: isFavorite,
                availability: availability,
                archivedAt: archivedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ClothingItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClothingItemsTable,
      ClothingItem,
      $$ClothingItemsTableFilterComposer,
      $$ClothingItemsTableOrderingComposer,
      $$ClothingItemsTableAnnotationComposer,
      $$ClothingItemsTableCreateCompanionBuilder,
      $$ClothingItemsTableUpdateCompanionBuilder,
      (
        ClothingItem,
        BaseReferences<_$AppDatabase, $ClothingItemsTable, ClothingItem>,
      ),
      ClothingItem,
      PrefetchHooks Function()
    >;
typedef $$OutfitsTableCreateCompanionBuilder =
    OutfitsCompanion Function({
      required String id,
      required DateTime createdAt,
      required String title,
      Value<String?> requestedStyle,
      Value<String?> userNote,
      required String itemIds,
      required String rationale,
      required String warnings,
      Value<String?> canvasLayoutJson,
      Value<DateTime?> updatedAt,
      Value<bool> isFavorite,
      Value<int> rowid,
    });
typedef $$OutfitsTableUpdateCompanionBuilder =
    OutfitsCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<String> title,
      Value<String?> requestedStyle,
      Value<String?> userNote,
      Value<String> itemIds,
      Value<String> rationale,
      Value<String> warnings,
      Value<String?> canvasLayoutJson,
      Value<DateTime?> updatedAt,
      Value<bool> isFavorite,
      Value<int> rowid,
    });

class $$OutfitsTableFilterComposer
    extends Composer<_$AppDatabase, $OutfitsTable> {
  $$OutfitsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get requestedStyle => $composableBuilder(
    column: $table.requestedStyle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userNote => $composableBuilder(
    column: $table.userNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemIds => $composableBuilder(
    column: $table.itemIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rationale => $composableBuilder(
    column: $table.rationale,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get warnings => $composableBuilder(
    column: $table.warnings,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get canvasLayoutJson => $composableBuilder(
    column: $table.canvasLayoutJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OutfitsTableOrderingComposer
    extends Composer<_$AppDatabase, $OutfitsTable> {
  $$OutfitsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get requestedStyle => $composableBuilder(
    column: $table.requestedStyle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userNote => $composableBuilder(
    column: $table.userNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemIds => $composableBuilder(
    column: $table.itemIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rationale => $composableBuilder(
    column: $table.rationale,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get warnings => $composableBuilder(
    column: $table.warnings,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get canvasLayoutJson => $composableBuilder(
    column: $table.canvasLayoutJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OutfitsTableAnnotationComposer
    extends Composer<_$AppDatabase, $OutfitsTable> {
  $$OutfitsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get requestedStyle => $composableBuilder(
    column: $table.requestedStyle,
    builder: (column) => column,
  );

  GeneratedColumn<String> get userNote =>
      $composableBuilder(column: $table.userNote, builder: (column) => column);

  GeneratedColumn<String> get itemIds =>
      $composableBuilder(column: $table.itemIds, builder: (column) => column);

  GeneratedColumn<String> get rationale =>
      $composableBuilder(column: $table.rationale, builder: (column) => column);

  GeneratedColumn<String> get warnings =>
      $composableBuilder(column: $table.warnings, builder: (column) => column);

  GeneratedColumn<String> get canvasLayoutJson => $composableBuilder(
    column: $table.canvasLayoutJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => column,
  );
}

class $$OutfitsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OutfitsTable,
          Outfit,
          $$OutfitsTableFilterComposer,
          $$OutfitsTableOrderingComposer,
          $$OutfitsTableAnnotationComposer,
          $$OutfitsTableCreateCompanionBuilder,
          $$OutfitsTableUpdateCompanionBuilder,
          (Outfit, BaseReferences<_$AppDatabase, $OutfitsTable, Outfit>),
          Outfit,
          PrefetchHooks Function()
        > {
  $$OutfitsTableTableManager(_$AppDatabase db, $OutfitsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OutfitsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OutfitsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OutfitsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> requestedStyle = const Value.absent(),
                Value<String?> userNote = const Value.absent(),
                Value<String> itemIds = const Value.absent(),
                Value<String> rationale = const Value.absent(),
                Value<String> warnings = const Value.absent(),
                Value<String?> canvasLayoutJson = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OutfitsCompanion(
                id: id,
                createdAt: createdAt,
                title: title,
                requestedStyle: requestedStyle,
                userNote: userNote,
                itemIds: itemIds,
                rationale: rationale,
                warnings: warnings,
                canvasLayoutJson: canvasLayoutJson,
                updatedAt: updatedAt,
                isFavorite: isFavorite,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required String title,
                Value<String?> requestedStyle = const Value.absent(),
                Value<String?> userNote = const Value.absent(),
                required String itemIds,
                required String rationale,
                required String warnings,
                Value<String?> canvasLayoutJson = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OutfitsCompanion.insert(
                id: id,
                createdAt: createdAt,
                title: title,
                requestedStyle: requestedStyle,
                userNote: userNote,
                itemIds: itemIds,
                rationale: rationale,
                warnings: warnings,
                canvasLayoutJson: canvasLayoutJson,
                updatedAt: updatedAt,
                isFavorite: isFavorite,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OutfitsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OutfitsTable,
      Outfit,
      $$OutfitsTableFilterComposer,
      $$OutfitsTableOrderingComposer,
      $$OutfitsTableAnnotationComposer,
      $$OutfitsTableCreateCompanionBuilder,
      $$OutfitsTableUpdateCompanionBuilder,
      (Outfit, BaseReferences<_$AppDatabase, $OutfitsTable, Outfit>),
      Outfit,
      PrefetchHooks Function()
    >;
typedef $$OutfitItemsTableCreateCompanionBuilder =
    OutfitItemsCompanion Function({
      required String outfitId,
      required String clothingId,
      required int position,
      Value<int> rowid,
    });
typedef $$OutfitItemsTableUpdateCompanionBuilder =
    OutfitItemsCompanion Function({
      Value<String> outfitId,
      Value<String> clothingId,
      Value<int> position,
      Value<int> rowid,
    });

class $$OutfitItemsTableFilterComposer
    extends Composer<_$AppDatabase, $OutfitItemsTable> {
  $$OutfitItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get outfitId => $composableBuilder(
    column: $table.outfitId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clothingId => $composableBuilder(
    column: $table.clothingId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OutfitItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $OutfitItemsTable> {
  $$OutfitItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get outfitId => $composableBuilder(
    column: $table.outfitId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clothingId => $composableBuilder(
    column: $table.clothingId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OutfitItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $OutfitItemsTable> {
  $$OutfitItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get outfitId =>
      $composableBuilder(column: $table.outfitId, builder: (column) => column);

  GeneratedColumn<String> get clothingId => $composableBuilder(
    column: $table.clothingId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);
}

class $$OutfitItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OutfitItemsTable,
          OutfitItem,
          $$OutfitItemsTableFilterComposer,
          $$OutfitItemsTableOrderingComposer,
          $$OutfitItemsTableAnnotationComposer,
          $$OutfitItemsTableCreateCompanionBuilder,
          $$OutfitItemsTableUpdateCompanionBuilder,
          (
            OutfitItem,
            BaseReferences<_$AppDatabase, $OutfitItemsTable, OutfitItem>,
          ),
          OutfitItem,
          PrefetchHooks Function()
        > {
  $$OutfitItemsTableTableManager(_$AppDatabase db, $OutfitItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OutfitItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OutfitItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OutfitItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> outfitId = const Value.absent(),
                Value<String> clothingId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OutfitItemsCompanion(
                outfitId: outfitId,
                clothingId: clothingId,
                position: position,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String outfitId,
                required String clothingId,
                required int position,
                Value<int> rowid = const Value.absent(),
              }) => OutfitItemsCompanion.insert(
                outfitId: outfitId,
                clothingId: clothingId,
                position: position,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OutfitItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OutfitItemsTable,
      OutfitItem,
      $$OutfitItemsTableFilterComposer,
      $$OutfitItemsTableOrderingComposer,
      $$OutfitItemsTableAnnotationComposer,
      $$OutfitItemsTableCreateCompanionBuilder,
      $$OutfitItemsTableUpdateCompanionBuilder,
      (
        OutfitItem,
        BaseReferences<_$AppDatabase, $OutfitItemsTable, OutfitItem>,
      ),
      OutfitItem,
      PrefetchHooks Function()
    >;
typedef $$WearEventsTableCreateCompanionBuilder =
    WearEventsCompanion Function({
      required String id,
      required DateTime wornAt,
      Value<String?> outfitId,
      Value<String?> clothingId,
      Value<String?> note,
      Value<int> rowid,
    });
typedef $$WearEventsTableUpdateCompanionBuilder =
    WearEventsCompanion Function({
      Value<String> id,
      Value<DateTime> wornAt,
      Value<String?> outfitId,
      Value<String?> clothingId,
      Value<String?> note,
      Value<int> rowid,
    });

class $$WearEventsTableFilterComposer
    extends Composer<_$AppDatabase, $WearEventsTable> {
  $$WearEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get wornAt => $composableBuilder(
    column: $table.wornAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outfitId => $composableBuilder(
    column: $table.outfitId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clothingId => $composableBuilder(
    column: $table.clothingId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WearEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $WearEventsTable> {
  $$WearEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get wornAt => $composableBuilder(
    column: $table.wornAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outfitId => $composableBuilder(
    column: $table.outfitId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clothingId => $composableBuilder(
    column: $table.clothingId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WearEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WearEventsTable> {
  $$WearEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get wornAt =>
      $composableBuilder(column: $table.wornAt, builder: (column) => column);

  GeneratedColumn<String> get outfitId =>
      $composableBuilder(column: $table.outfitId, builder: (column) => column);

  GeneratedColumn<String> get clothingId => $composableBuilder(
    column: $table.clothingId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);
}

class $$WearEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WearEventsTable,
          WearEvent,
          $$WearEventsTableFilterComposer,
          $$WearEventsTableOrderingComposer,
          $$WearEventsTableAnnotationComposer,
          $$WearEventsTableCreateCompanionBuilder,
          $$WearEventsTableUpdateCompanionBuilder,
          (
            WearEvent,
            BaseReferences<_$AppDatabase, $WearEventsTable, WearEvent>,
          ),
          WearEvent,
          PrefetchHooks Function()
        > {
  $$WearEventsTableTableManager(_$AppDatabase db, $WearEventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WearEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WearEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WearEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> wornAt = const Value.absent(),
                Value<String?> outfitId = const Value.absent(),
                Value<String?> clothingId = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WearEventsCompanion(
                id: id,
                wornAt: wornAt,
                outfitId: outfitId,
                clothingId: clothingId,
                note: note,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime wornAt,
                Value<String?> outfitId = const Value.absent(),
                Value<String?> clothingId = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WearEventsCompanion.insert(
                id: id,
                wornAt: wornAt,
                outfitId: outfitId,
                clothingId: clothingId,
                note: note,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WearEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WearEventsTable,
      WearEvent,
      $$WearEventsTableFilterComposer,
      $$WearEventsTableOrderingComposer,
      $$WearEventsTableAnnotationComposer,
      $$WearEventsTableCreateCompanionBuilder,
      $$WearEventsTableUpdateCompanionBuilder,
      (WearEvent, BaseReferences<_$AppDatabase, $WearEventsTable, WearEvent>),
      WearEvent,
      PrefetchHooks Function()
    >;
typedef $$OutfitFeedbackEntriesTableCreateCompanionBuilder =
    OutfitFeedbackEntriesCompanion Function({
      required String id,
      required DateTime createdAt,
      required int rating,
      required String itemIds,
      required String reasons,
      Value<String?> outfitId,
      Value<int> rowid,
    });
typedef $$OutfitFeedbackEntriesTableUpdateCompanionBuilder =
    OutfitFeedbackEntriesCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<int> rating,
      Value<String> itemIds,
      Value<String> reasons,
      Value<String?> outfitId,
      Value<int> rowid,
    });

class $$OutfitFeedbackEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $OutfitFeedbackEntriesTable> {
  $$OutfitFeedbackEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemIds => $composableBuilder(
    column: $table.itemIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reasons => $composableBuilder(
    column: $table.reasons,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outfitId => $composableBuilder(
    column: $table.outfitId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OutfitFeedbackEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $OutfitFeedbackEntriesTable> {
  $$OutfitFeedbackEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemIds => $composableBuilder(
    column: $table.itemIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reasons => $composableBuilder(
    column: $table.reasons,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outfitId => $composableBuilder(
    column: $table.outfitId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OutfitFeedbackEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $OutfitFeedbackEntriesTable> {
  $$OutfitFeedbackEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<String> get itemIds =>
      $composableBuilder(column: $table.itemIds, builder: (column) => column);

  GeneratedColumn<String> get reasons =>
      $composableBuilder(column: $table.reasons, builder: (column) => column);

  GeneratedColumn<String> get outfitId =>
      $composableBuilder(column: $table.outfitId, builder: (column) => column);
}

class $$OutfitFeedbackEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OutfitFeedbackEntriesTable,
          OutfitFeedbackEntry,
          $$OutfitFeedbackEntriesTableFilterComposer,
          $$OutfitFeedbackEntriesTableOrderingComposer,
          $$OutfitFeedbackEntriesTableAnnotationComposer,
          $$OutfitFeedbackEntriesTableCreateCompanionBuilder,
          $$OutfitFeedbackEntriesTableUpdateCompanionBuilder,
          (
            OutfitFeedbackEntry,
            BaseReferences<
              _$AppDatabase,
              $OutfitFeedbackEntriesTable,
              OutfitFeedbackEntry
            >,
          ),
          OutfitFeedbackEntry,
          PrefetchHooks Function()
        > {
  $$OutfitFeedbackEntriesTableTableManager(
    _$AppDatabase db,
    $OutfitFeedbackEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OutfitFeedbackEntriesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$OutfitFeedbackEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$OutfitFeedbackEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rating = const Value.absent(),
                Value<String> itemIds = const Value.absent(),
                Value<String> reasons = const Value.absent(),
                Value<String?> outfitId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OutfitFeedbackEntriesCompanion(
                id: id,
                createdAt: createdAt,
                rating: rating,
                itemIds: itemIds,
                reasons: reasons,
                outfitId: outfitId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required int rating,
                required String itemIds,
                required String reasons,
                Value<String?> outfitId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OutfitFeedbackEntriesCompanion.insert(
                id: id,
                createdAt: createdAt,
                rating: rating,
                itemIds: itemIds,
                reasons: reasons,
                outfitId: outfitId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OutfitFeedbackEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OutfitFeedbackEntriesTable,
      OutfitFeedbackEntry,
      $$OutfitFeedbackEntriesTableFilterComposer,
      $$OutfitFeedbackEntriesTableOrderingComposer,
      $$OutfitFeedbackEntriesTableAnnotationComposer,
      $$OutfitFeedbackEntriesTableCreateCompanionBuilder,
      $$OutfitFeedbackEntriesTableUpdateCompanionBuilder,
      (
        OutfitFeedbackEntry,
        BaseReferences<
          _$AppDatabase,
          $OutfitFeedbackEntriesTable,
          OutfitFeedbackEntry
        >,
      ),
      OutfitFeedbackEntry,
      PrefetchHooks Function()
    >;
typedef $$OutfitPlansTableCreateCompanionBuilder =
    OutfitPlansCompanion Function({
      required String id,
      required DateTime createdAt,
      required DateTime plannedFor,
      required String outfitId,
      Value<String?> note,
      Value<String?> weatherLocation,
      Value<double?> minTemperature,
      Value<double?> maxTemperature,
      Value<int?> weatherCode,
      Value<int> rowid,
    });
typedef $$OutfitPlansTableUpdateCompanionBuilder =
    OutfitPlansCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> plannedFor,
      Value<String> outfitId,
      Value<String?> note,
      Value<String?> weatherLocation,
      Value<double?> minTemperature,
      Value<double?> maxTemperature,
      Value<int?> weatherCode,
      Value<int> rowid,
    });

class $$OutfitPlansTableFilterComposer
    extends Composer<_$AppDatabase, $OutfitPlansTable> {
  $$OutfitPlansTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get plannedFor => $composableBuilder(
    column: $table.plannedFor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outfitId => $composableBuilder(
    column: $table.outfitId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get weatherLocation => $composableBuilder(
    column: $table.weatherLocation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get minTemperature => $composableBuilder(
    column: $table.minTemperature,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxTemperature => $composableBuilder(
    column: $table.maxTemperature,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weatherCode => $composableBuilder(
    column: $table.weatherCode,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OutfitPlansTableOrderingComposer
    extends Composer<_$AppDatabase, $OutfitPlansTable> {
  $$OutfitPlansTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get plannedFor => $composableBuilder(
    column: $table.plannedFor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outfitId => $composableBuilder(
    column: $table.outfitId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weatherLocation => $composableBuilder(
    column: $table.weatherLocation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get minTemperature => $composableBuilder(
    column: $table.minTemperature,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxTemperature => $composableBuilder(
    column: $table.maxTemperature,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weatherCode => $composableBuilder(
    column: $table.weatherCode,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OutfitPlansTableAnnotationComposer
    extends Composer<_$AppDatabase, $OutfitPlansTable> {
  $$OutfitPlansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get plannedFor => $composableBuilder(
    column: $table.plannedFor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get outfitId =>
      $composableBuilder(column: $table.outfitId, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get weatherLocation => $composableBuilder(
    column: $table.weatherLocation,
    builder: (column) => column,
  );

  GeneratedColumn<double> get minTemperature => $composableBuilder(
    column: $table.minTemperature,
    builder: (column) => column,
  );

  GeneratedColumn<double> get maxTemperature => $composableBuilder(
    column: $table.maxTemperature,
    builder: (column) => column,
  );

  GeneratedColumn<int> get weatherCode => $composableBuilder(
    column: $table.weatherCode,
    builder: (column) => column,
  );
}

class $$OutfitPlansTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OutfitPlansTable,
          OutfitPlan,
          $$OutfitPlansTableFilterComposer,
          $$OutfitPlansTableOrderingComposer,
          $$OutfitPlansTableAnnotationComposer,
          $$OutfitPlansTableCreateCompanionBuilder,
          $$OutfitPlansTableUpdateCompanionBuilder,
          (
            OutfitPlan,
            BaseReferences<_$AppDatabase, $OutfitPlansTable, OutfitPlan>,
          ),
          OutfitPlan,
          PrefetchHooks Function()
        > {
  $$OutfitPlansTableTableManager(_$AppDatabase db, $OutfitPlansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OutfitPlansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OutfitPlansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OutfitPlansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> plannedFor = const Value.absent(),
                Value<String> outfitId = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<String?> weatherLocation = const Value.absent(),
                Value<double?> minTemperature = const Value.absent(),
                Value<double?> maxTemperature = const Value.absent(),
                Value<int?> weatherCode = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OutfitPlansCompanion(
                id: id,
                createdAt: createdAt,
                plannedFor: plannedFor,
                outfitId: outfitId,
                note: note,
                weatherLocation: weatherLocation,
                minTemperature: minTemperature,
                maxTemperature: maxTemperature,
                weatherCode: weatherCode,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime plannedFor,
                required String outfitId,
                Value<String?> note = const Value.absent(),
                Value<String?> weatherLocation = const Value.absent(),
                Value<double?> minTemperature = const Value.absent(),
                Value<double?> maxTemperature = const Value.absent(),
                Value<int?> weatherCode = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OutfitPlansCompanion.insert(
                id: id,
                createdAt: createdAt,
                plannedFor: plannedFor,
                outfitId: outfitId,
                note: note,
                weatherLocation: weatherLocation,
                minTemperature: minTemperature,
                maxTemperature: maxTemperature,
                weatherCode: weatherCode,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OutfitPlansTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OutfitPlansTable,
      OutfitPlan,
      $$OutfitPlansTableFilterComposer,
      $$OutfitPlansTableOrderingComposer,
      $$OutfitPlansTableAnnotationComposer,
      $$OutfitPlansTableCreateCompanionBuilder,
      $$OutfitPlansTableUpdateCompanionBuilder,
      (
        OutfitPlan,
        BaseReferences<_$AppDatabase, $OutfitPlansTable, OutfitPlan>,
      ),
      OutfitPlan,
      PrefetchHooks Function()
    >;
typedef $$PackingListsTableCreateCompanionBuilder =
    PackingListsCompanion Function({
      required String id,
      required DateTime createdAt,
      required String name,
      required DateTime startDate,
      required DateTime endDate,
      required String climate,
      required String occasions,
      required int maxItems,
      required String itemIds,
      Value<int> rowid,
    });
typedef $$PackingListsTableUpdateCompanionBuilder =
    PackingListsCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<String> name,
      Value<DateTime> startDate,
      Value<DateTime> endDate,
      Value<String> climate,
      Value<String> occasions,
      Value<int> maxItems,
      Value<String> itemIds,
      Value<int> rowid,
    });

class $$PackingListsTableFilterComposer
    extends Composer<_$AppDatabase, $PackingListsTable> {
  $$PackingListsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get climate => $composableBuilder(
    column: $table.climate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get occasions => $composableBuilder(
    column: $table.occasions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxItems => $composableBuilder(
    column: $table.maxItems,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemIds => $composableBuilder(
    column: $table.itemIds,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PackingListsTableOrderingComposer
    extends Composer<_$AppDatabase, $PackingListsTable> {
  $$PackingListsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get climate => $composableBuilder(
    column: $table.climate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get occasions => $composableBuilder(
    column: $table.occasions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxItems => $composableBuilder(
    column: $table.maxItems,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemIds => $composableBuilder(
    column: $table.itemIds,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PackingListsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PackingListsTable> {
  $$PackingListsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get climate =>
      $composableBuilder(column: $table.climate, builder: (column) => column);

  GeneratedColumn<String> get occasions =>
      $composableBuilder(column: $table.occasions, builder: (column) => column);

  GeneratedColumn<int> get maxItems =>
      $composableBuilder(column: $table.maxItems, builder: (column) => column);

  GeneratedColumn<String> get itemIds =>
      $composableBuilder(column: $table.itemIds, builder: (column) => column);
}

class $$PackingListsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PackingListsTable,
          PackingList,
          $$PackingListsTableFilterComposer,
          $$PackingListsTableOrderingComposer,
          $$PackingListsTableAnnotationComposer,
          $$PackingListsTableCreateCompanionBuilder,
          $$PackingListsTableUpdateCompanionBuilder,
          (
            PackingList,
            BaseReferences<_$AppDatabase, $PackingListsTable, PackingList>,
          ),
          PackingList,
          PrefetchHooks Function()
        > {
  $$PackingListsTableTableManager(_$AppDatabase db, $PackingListsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PackingListsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PackingListsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PackingListsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime> endDate = const Value.absent(),
                Value<String> climate = const Value.absent(),
                Value<String> occasions = const Value.absent(),
                Value<int> maxItems = const Value.absent(),
                Value<String> itemIds = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PackingListsCompanion(
                id: id,
                createdAt: createdAt,
                name: name,
                startDate: startDate,
                endDate: endDate,
                climate: climate,
                occasions: occasions,
                maxItems: maxItems,
                itemIds: itemIds,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required String name,
                required DateTime startDate,
                required DateTime endDate,
                required String climate,
                required String occasions,
                required int maxItems,
                required String itemIds,
                Value<int> rowid = const Value.absent(),
              }) => PackingListsCompanion.insert(
                id: id,
                createdAt: createdAt,
                name: name,
                startDate: startDate,
                endDate: endDate,
                climate: climate,
                occasions: occasions,
                maxItems: maxItems,
                itemIds: itemIds,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PackingListsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PackingListsTable,
      PackingList,
      $$PackingListsTableFilterComposer,
      $$PackingListsTableOrderingComposer,
      $$PackingListsTableAnnotationComposer,
      $$PackingListsTableCreateCompanionBuilder,
      $$PackingListsTableUpdateCompanionBuilder,
      (
        PackingList,
        BaseReferences<_$AppDatabase, $PackingListsTable, PackingList>,
      ),
      PackingList,
      PrefetchHooks Function()
    >;
typedef $$AppSettingsEntriesTableCreateCompanionBuilder =
    AppSettingsEntriesCompanion Function({
      required String key,
      required String value,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$AppSettingsEntriesTableUpdateCompanionBuilder =
    AppSettingsEntriesCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$AppSettingsEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsEntriesTable> {
  $$AppSettingsEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsEntriesTable> {
  $$AppSettingsEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsEntriesTable> {
  $$AppSettingsEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AppSettingsEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsEntriesTable,
          AppSettingsEntry,
          $$AppSettingsEntriesTableFilterComposer,
          $$AppSettingsEntriesTableOrderingComposer,
          $$AppSettingsEntriesTableAnnotationComposer,
          $$AppSettingsEntriesTableCreateCompanionBuilder,
          $$AppSettingsEntriesTableUpdateCompanionBuilder,
          (
            AppSettingsEntry,
            BaseReferences<
              _$AppDatabase,
              $AppSettingsEntriesTable,
              AppSettingsEntry
            >,
          ),
          AppSettingsEntry,
          PrefetchHooks Function()
        > {
  $$AppSettingsEntriesTableTableManager(
    _$AppDatabase db,
    $AppSettingsEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsEntriesCompanion(
                key: key,
                value: value,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsEntriesCompanion.insert(
                key: key,
                value: value,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsEntriesTable,
      AppSettingsEntry,
      $$AppSettingsEntriesTableFilterComposer,
      $$AppSettingsEntriesTableOrderingComposer,
      $$AppSettingsEntriesTableAnnotationComposer,
      $$AppSettingsEntriesTableCreateCompanionBuilder,
      $$AppSettingsEntriesTableUpdateCompanionBuilder,
      (
        AppSettingsEntry,
        BaseReferences<
          _$AppDatabase,
          $AppSettingsEntriesTable,
          AppSettingsEntry
        >,
      ),
      AppSettingsEntry,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ClothingItemsTableTableManager get clothingItems =>
      $$ClothingItemsTableTableManager(_db, _db.clothingItems);
  $$OutfitsTableTableManager get outfits =>
      $$OutfitsTableTableManager(_db, _db.outfits);
  $$OutfitItemsTableTableManager get outfitItems =>
      $$OutfitItemsTableTableManager(_db, _db.outfitItems);
  $$WearEventsTableTableManager get wearEvents =>
      $$WearEventsTableTableManager(_db, _db.wearEvents);
  $$OutfitFeedbackEntriesTableTableManager get outfitFeedbackEntries =>
      $$OutfitFeedbackEntriesTableTableManager(_db, _db.outfitFeedbackEntries);
  $$OutfitPlansTableTableManager get outfitPlans =>
      $$OutfitPlansTableTableManager(_db, _db.outfitPlans);
  $$PackingListsTableTableManager get packingLists =>
      $$PackingListsTableTableManager(_db, _db.packingLists);
  $$AppSettingsEntriesTableTableManager get appSettingsEntries =>
      $$AppSettingsEntriesTableTableManager(_db, _db.appSettingsEntries);
}
