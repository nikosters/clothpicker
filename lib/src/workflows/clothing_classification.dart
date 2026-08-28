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
  }) async {
    final bytes = await imageFile.readAsBytes();
    final imageUrl = imageDataUrl(path: imageFile.path, bytes: bytes);
    Map<String, Object?> response;
    try {
      response = await _client.createResponse(
        buildClothingClassificationRequest(imageUrl: imageUrl, note: note),
      );
    } on CodexBackendException catch (error) {
      if (!_isUnsupportedStructuredOutput(error)) {
        rethrow;
      }
      response = await _client.createResponse(
        buildClothingClassificationRequest(
          imageUrl: imageUrl,
          note: note,
          structured: false,
        ),
      );
    }
    return ClothingClassification.fromJson(
      parseJsonObjectFromResponse(response),
    );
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
  String? note,
  bool structured = true,
}) {
  final prompt = _classificationPromptWithNote(note);
  return {
    'model': codexDefaultModel,
    'store': false,
    'tool_choice': 'none',
    'reasoning': {'effort': codexDefaultReasoningEffort},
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
          {'type': 'input_image', 'image_url': imageUrl, 'detail': 'low'},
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

const _classificationPrompt = '''
Classify only the main visible clothing item. Ignore hangers, bodies, furniture, mirrors, and background objects.
Return compact JSON metadata suitable for a local wardrobe app.
''';

String _classificationPromptWithNote(String? note) {
  final trimmed = note?.trim();
  if (trimmed == null || trimmed.isEmpty) {
    return _classificationPrompt;
  }
  return '$_classificationPrompt\nUser note for classification: $trimmed';
}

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
    'confidence': {'type': 'number', 'minimum': 0, 'maximum': 1},
    'warnings': {
      'type': 'array',
      'items': {'type': 'string'},
    },
  },
};
