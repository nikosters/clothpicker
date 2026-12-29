import 'dart:io';

import '../codex/codex_inference_client.dart';
import 'image_data_url.dart';
import 'response_parsing.dart';

class ClothingClassification {
  const ClothingClassification({
    required this.name,
    required this.category,
    required this.colors,
    required this.tags,
    required this.description,
    required this.confidence,
    this.subCategory,
    this.material,
    this.fitObservation,
    this.formality,
    this.season = const [],
    this.warnings = const [],
  });

  final String name;
  final String category;
  final String? subCategory;
  final List<String> colors;
  final List<String> tags;
  final String? material;
  final String? fitObservation;
  final int? formality;
  final List<String> season;
  final String description;
  final double confidence;
  final List<String> warnings;

  static ClothingClassification fromJson(Map<String, Object?> json) {
    return ClothingClassification(
      name: _string(json['name'], fallback: 'Untitled item'),
      category: _string(json['category'], fallback: 'other'),
      subCategory: _optionalString(json['subCategory'] ?? json['sub_category']),
      colors: _stringList(json['colors']),
      tags: _stringList(json['tags']),
      fitObservation: _optionalString(json['fitObservation']),
      material: _optionalString(json['material']),
      formality: json['formality'] is num
          ? (json['formality']! as num).round().clamp(1, 5)
          : null,
      season: _stringList(json['season']),
      description: _string(json['description']),
      confidence: json['confidence'] is num
          ? (json['confidence']! as num).toDouble().clamp(0, 1)
          : 0,
      warnings: _stringList(json['warnings']),
    );
  }

  static String _string(Object? value, {String fallback = ''}) {
    return value is String && value.trim().isNotEmpty ? value.trim() : fallback;
  }

  static String? _optionalString(Object? value) {
    final normalized = _string(value);
    return normalized.isEmpty ? null : normalized;
  }

  static List<String> _stringList(Object? value) {
    if (value is List) {
      return value
          .whereType<String>()
          .map((item) => item.trim())
          .where((item) => item.isNotEmpty)
          .toList();
    }
    return const [];
  }
}

class ClothingClassificationWorkflow {
  ClothingClassificationWorkflow(this._client);

  final CodexInferenceClient _client;

  Future<ClothingClassification> classifyImage(
    File imageFile, {
    String? note,
    File? fitPhoto,
  }) async {
    Future<String> encode(File file) async =>
        imageDataUrl(path: file.path, bytes: await file.readAsBytes());

    final imageUrl = await encode(imageFile);
    final fitUrl = fitPhoto == null ? null : await encode(fitPhoto);
    Future<Map<String, Object?>> request(bool structured) =>
        _client.createResponse(
          buildClothingClassificationRequest(
            imageUrl: imageUrl,
            fitImageUrl: fitUrl,
            note: note,
            structured: structured,
          ),
        );

    Map<String, Object?> response;
    try {
      response = await request(true);
    } on CodexBackendException catch (error) {
      if (!_isUnsupportedStructuredOutput(error)) rethrow;
      response = await request(false);
    }
    final json = parseJsonObjectFromResponse(response);
    return ClothingClassification.fromJson({
      ...json,
      if (fitPhoto == null) 'fitObservation': null,
    });
  }
}

bool _isUnsupportedStructuredOutput(CodexBackendException error) {
  if (error.statusCode != 400) {
    return false;
  }
  final message = error.message.toLowerCase();
  return message.contains('json_schema') ||
      message.contains('structured output') ||
      message.contains('response_format') ||
      message.contains('text.format');
}

Map<String, Object?> buildClothingClassificationRequest({
  required String imageUrl,
  String? fitImageUrl,
  String? note,
  bool structured = true,
}) {
  final prompt = [
    _classificationPrompt,
    if (fitImageUrl != null)
      _fitPrompt
    else
      'There is no fit reference. Set fitObservation to null.',
    if ((note ?? '').trim().isNotEmpty)
      'User note for classification: ${note!.trim()}',
  ].join('\n');
  return {
    'model': codexDefaultModel,
    'store': false,
    'tool_choice': 'none',
    'reasoning': {
      'effort': fitImageUrl == null ? codexDefaultReasoningEffort : 'medium',
    },
    'input': [
      {
        'role': 'user',
        'content': [
          {
            'type': 'input_text',
            'text': structured
                ? prompt
                : '$prompt\nReturn only one valid JSON object. Do not include markdown.',
          },
          {'type': 'input_image', 'image_url': imageUrl, 'detail': 'high'},
          if (fitImageUrl != null)
            {'type': 'input_image', 'image_url': fitImageUrl, 'detail': 'high'},
        ],
      },
    ],
    if (structured)
      'text': {
        'format': {
          'type': 'json_schema',
          'name': 'clothing_classification',
          'strict': true,
          'schema': _classificationSchema,
        },
      },
  };
}

const _fitPrompt = '''
Image 2 shows the wearer. Match the garment from image 1 using details such as cut, color, print and closures. If it is different, obscured or impossible to identify, set fitObservation to null and explain in warnings.

For fitObservation, write two plain-text paragraphs addressed to the wearer.
First, describe the silhouette and how this specific garment sits in 3 to 5 concrete sentences. Anchor each observation in visible seams, folds, gaps and hem position. Use only relevant, visible details.
- Tops and jackets: shoulder seam position, ease through chest and waist, sleeve width and endpoint, hem relative to waistband, and how the fabric hangs or gathers.
- Bottoms: waistband placement, visible room at hip and thigh, taper or flare below the knee, and hem break, stacking or ankle exposure.
- Dresses: bodice and waist placement, skirt volume, drape and hem length. For other items, describe only the fit cues you can see.
Account for raised arms, stance, camera angle, hidden areas and layers if they affect the reading. Never infer comfort, exact size, measurements or body shape. Do not treat every fold as tightness.
Finish with a separate paragraph containing one actionable styling or layering suggestion tied to a specific observation. Do not invent other items the wearer owns. Aim for 60 to 100 words in total when supported. Use fewer when evidence is limited.
''';

const _classificationPrompt = '''
Classify only the main garment in image 1. Ignore people, hangers and the surroundings.
Use category top, bottom, dress, outerwear, shoes, accessory or other.
Never guess size, measurements, comfort or body characteristics. Only describe fit in fitObservation.
Return compact JSON with name, category, subCategory, colors, tags, material, formality (1-5), season, description, fitObservation, confidence (0-1), warnings. Use string arrays for colors, tags, season and warnings.
''';

const _classificationSchema = {
  'type': 'object',
  'additionalProperties': false,
  'required': [
    'name',
    'category',
    'subCategory',
    'colors',
    'tags',
    'material',
    'formality',
    'season',
    'description',
    'fitObservation',
    'confidence',
    'warnings',
  ],
  'properties': {
    'name': {'type': 'string'},
    'category': {'type': 'string'},
    'subCategory': {
      'type': ['string', 'null'],
    },
    'colors': {
      'type': 'array',
      'items': {'type': 'string'},
    },
    'tags': {
      'type': 'array',
      'items': {'type': 'string'},
    },
    'material': {
      'type': ['string', 'null'],
    },
    'formality': {'type': 'integer', 'minimum': 1, 'maximum': 5},
    'season': {
      'type': 'array',
      'items': {'type': 'string'},
    },
    'description': {'type': 'string'},
    'fitObservation': {
      'type': ['string', 'null'],
    },
    'confidence': {'type': 'number', 'minimum': 0, 'maximum': 1},
    'warnings': {
      'type': 'array',
      'items': {'type': 'string'},
    },
  },
};
