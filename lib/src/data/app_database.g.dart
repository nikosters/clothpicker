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
    imagePathCutout,
    thumbnailPath,
    classificationStatus,
    classificationError,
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
  final String? imagePathCutout;
  final String? thumbnailPath;
  final String classificationStatus;
  final String? classificationError;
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
    this.imagePathCutout,
    this.thumbnailPath,
    required this.classificationStatus,
    this.classificationError,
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
      imagePathCutout: serializer.fromJson<String?>(json['imagePathCutout']),
      thumbnailPath: serializer.fromJson<String?>(json['thumbnailPath']),
      classificationStatus: serializer.fromJson<String>(
        json['classificationStatus'],
      ),
      classificationError: serializer.fromJson<String?>(
        json['classificationError'],
      ),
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
      'imagePathCutout': serializer.toJson<String?>(imagePathCutout),
      'thumbnailPath': serializer.toJson<String?>(thumbnailPath),
      'classificationStatus': serializer.toJson<String>(classificationStatus),
      'classificationError': serializer.toJson<String?>(classificationError),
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
    Value<String?> imagePathCutout = const Value.absent(),
    Value<String?> thumbnailPath = const Value.absent(),
    String? classificationStatus,
    Value<String?> classificationError = const Value.absent(),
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
          ..write('imagePathCutout: $imagePathCutout, ')
          ..write('thumbnailPath: $thumbnailPath, ')
          ..write('classificationStatus: $classificationStatus, ')
          ..write('classificationError: $classificationError')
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
    imagePathCutout,
    thumbnailPath,
    classificationStatus,
    classificationError,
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
          other.imagePathCutout == this.imagePathCutout &&
          other.thumbnailPath == this.thumbnailPath &&
          other.classificationStatus == this.classificationStatus &&
          other.classificationError == this.classificationError);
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
  final Value<String?> imagePathCutout;
  final Value<String?> thumbnailPath;
  final Value<String> classificationStatus;
  final Value<String?> classificationError;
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
    this.imagePathCutout = const Value.absent(),
    this.thumbnailPath = const Value.absent(),
    this.classificationStatus = const Value.absent(),
    this.classificationError = const Value.absent(),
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
    this.imagePathCutout = const Value.absent(),
    this.thumbnailPath = const Value.absent(),
    required String classificationStatus,
    this.classificationError = const Value.absent(),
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
    Expression<String>? imagePathCutout,
    Expression<String>? thumbnailPath,
    Expression<String>? classificationStatus,
    Expression<String>? classificationError,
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
      if (imagePathCutout != null) 'image_path_cutout': imagePathCutout,
      if (thumbnailPath != null) 'thumbnail_path': thumbnailPath,
      if (classificationStatus != null)
        'classification_status': classificationStatus,
      if (classificationError != null)
        'classification_error': classificationError,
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
    Value<String?>? imagePathCutout,
    Value<String?>? thumbnailPath,
    Value<String>? classificationStatus,
    Value<String?>? classificationError,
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
      imagePathCutout: imagePathCutout ?? this.imagePathCutout,
      thumbnailPath: thumbnailPath ?? this.thumbnailPath,
      classificationStatus: classificationStatus ?? this.classificationStatus,
      classificationError: classificationError ?? this.classificationError,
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
          ..write('imagePathCutout: $imagePathCutout, ')
          ..write('thumbnailPath: $thumbnailPath, ')
          ..write('classificationStatus: $classificationStatus, ')
          ..write('classificationError: $classificationError, ')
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
          ..write('canvasLayoutJson: $canvasLayoutJson')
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
          other.canvasLayoutJson == this.canvasLayoutJson);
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
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [clothingItems, outfits];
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
      Value<String?> imagePathCutout,
      Value<String?> thumbnailPath,
      required String classificationStatus,
      Value<String?> classificationError,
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
      Value<String?> imagePathCutout,
      Value<String?> thumbnailPath,
      Value<String> classificationStatus,
      Value<String?> classificationError,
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
                Value<String?> imagePathCutout = const Value.absent(),
                Value<String?> thumbnailPath = const Value.absent(),
                Value<String> classificationStatus = const Value.absent(),
                Value<String?> classificationError = const Value.absent(),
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
                imagePathCutout: imagePathCutout,
                thumbnailPath: thumbnailPath,
                classificationStatus: classificationStatus,
                classificationError: classificationError,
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
                Value<String?> imagePathCutout = const Value.absent(),
                Value<String?> thumbnailPath = const Value.absent(),
                required String classificationStatus,
                Value<String?> classificationError = const Value.absent(),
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
                imagePathCutout: imagePathCutout,
                thumbnailPath: thumbnailPath,
                classificationStatus: classificationStatus,
                classificationError: classificationError,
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

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ClothingItemsTableTableManager get clothingItems =>
      $$ClothingItemsTableTableManager(_db, _db.clothingItems);
  $$OutfitsTableTableManager get outfits =>
      $$OutfitsTableTableManager(_db, _db.outfits);
}
