import 'dart:convert';

import 'package:uuid/uuid.dart';

import '../codex/codex_inference_client.dart';
import '../data/app_database.dart';
import '../data/wardrobe_repository.dart';
import 'response_parsing.dart';

typedef ResponseCreator =
    Future<Map<String, Object?>> Function(Map<String, Object?> body);

class OutfitSuggestion {
  const OutfitSuggestion({
    required this.title,
    required this.itemIds,
    required this.rationale,
    this.warnings = const [],
    this.canvasLayoutJson,
  });

  final String title;
  final List<String> itemIds;
  final String rationale;
  final List<String> warnings;
  final String? canvasLayoutJson;

  static OutfitSuggestion fromJson(Map<String, Object?> json) {
    return OutfitSuggestion(
      title: _normalizedString(json['title'], fallback: 'Outfit'),
      itemIds: _stringList(json['itemIds'] ?? json['item_ids']),
      rationale: _normalizedString(json['rationale']),
      warnings: _stringList(json['warnings']),
      canvasLayoutJson: _optionalString(
        json['canvasLayoutJson'] ?? json['canvas_layout_json'],
      ),
    );
  }

  static List<String> _stringList(Object? value) {
    if (value is List) {
      return value
          .whereType<String>()
          .map((item) => item.trim())
          .where((item) => item.isNotEmpty)
          .toList(growable: false);
    }
    return const [];
  }

  static String _normalizedString(Object? value, {String fallback = ''}) {
    if (value is! String || value.trim().isEmpty) {
      return fallback;
    }
    return value.trim();
  }

  static String? _optionalString(Object? value) {
    final normalized = _normalizedString(value);
    return normalized.isEmpty ? null : normalized;
  }
}

class OutfitGenerationWorkflow {
  OutfitGenerationWorkflow({
    required WardrobeRepository wardrobe,
    CodexInferenceClient? client,
    ResponseCreator? responseCreator,
    Uuid? uuid,
  }) : _wardrobe = wardrobe,
       _responseCreator =
           responseCreator ??
           client?.createResponse ??
           (throw ArgumentError('Provide a client or responseCreator.')),
       _uuid = uuid ?? const Uuid();

  final WardrobeRepository _wardrobe;
  final ResponseCreator _responseCreator;
  final Uuid _uuid;

  Future<List<OutfitSuggestion>> generate({
    required List<String> styleChips,
    required List<String> occasionChips,
    required List<String> seasonChips,
    required List<String> colorMoodChips,
    String? note,
    List<String> pinnedItemIds = const [],
  }) async {
    final summary = await _wardrobe.wardrobeSummary();
    if (summary.isEmpty) {
      return const [];
    }
    final validIds = await _wardrobe.existingItemIds();
    final requiredIds = pinnedItemIds
        .where(validIds.contains)
        .toSet()
        .toList(growable: false);
    final feedback = await _wardrobe.feedbackSummary();
    final messages = [
      {
        'role': 'developer',
        'content':
            'You build outfits from local wardrobe item IDs. Use only provided IDs. Every suggestion must contain every pinned_item_id. '
            'Prioritize the wearer’s fit notes (fit) over photo estimates (fitObservation). '
            'Use known lengths, volume and ease to choose compatible layers and proportions. '
            'Include one concrete fit-aware styling tip in the rationale when supported. '
            'Do not assume sizes or invent fit details. Return strict JSON with suggestions.',
      },
      {
        'role': 'user',
        'content': jsonEncode({
          'wardrobe': summary.map((item) => item.toJson()).toList(),
          'style': styleChips,
          'occasion': occasionChips,
          'season_weather': seasonChips,
          'color_mood': colorMoodChips,
          'note': note,
          'pinned_item_ids': requiredIds,
          'past_feedback': feedback,
        }),
      },
    ];

    List<Map<String, Object?>> input = messages;
    for (var round = 0; round <= 4; round++) {
      final response = await _responseCreator(_requestBody(input));
      final toolCalls = extractToolCalls(response);
      if (toolCalls.isEmpty) {
        final suggestions = _parseSuggestions(response);
        return suggestions
            .map(
              (suggestion) => _validatedSuggestion(
                suggestion,
                validIds,
                requiredIds: requiredIds,
              ),
            )
            .where((suggestion) => suggestion.itemIds.isNotEmpty)
            .toList(growable: false);
      }
      if (round >= 4 || toolCalls.length > 16) {
        throw StateError('Outfit generation exceeded the tool-call limit.');
      }
      final toolOutputs = await Future.wait(toolCalls.map(_resolveToolCall));
      input = [...input, ...extractOutputItems(response), ...toolOutputs];
    }
    throw const FormatException('Outfit generation exceeded four tool rounds.');
  }

  Future<void> saveSuggestion(
    OutfitSuggestion suggestion, {
    String? requestedStyle,
    String? userNote,
  }) async {
    await _wardrobe.insertOutfit(
      OutfitDraft(
        id: _uuid.v4(),
        title: suggestion.title,
        requestedStyle: requestedStyle,
        userNote: userNote,
        itemIds: suggestion.itemIds,
        rationale: suggestion.rationale,
        warnings: suggestion.warnings,
        canvasLayoutJson: suggestion.canvasLayoutJson,
      ),
    );
  }

  Map<String, Object?> _requestBody(List<Map<String, Object?>> input) {
    return {
      'model': codexDefaultModel,
      'store': false,
      'reasoning': {'effort': 'medium'},
      'include': ['reasoning.encrypted_content'],
      'input': input,
      'tools': [
        {
          'type': 'namespace',
          'name': 'wardrobe',
          'description': 'Look up local clothing details.',
          'tools': _tools,
        },
      ],
      'text': {
        'format': {
          'type': 'json_schema',
          'name': 'outfit_suggestions',
          'strict': true,
          'schema': _outfitSchema,
        },
      },
    };
  }

  Future<Map<String, Object?>> _resolveToolCall(
    Map<String, Object?> call,
  ) async {
    final name = call['name'] as String?;
    final callId = call['call_id'] as String? ?? call['id'] as String? ?? '';
    if (callId.isEmpty) {
      throw const FormatException('Tool call did not contain an ID.');
    }
    final arguments = _decodeArguments(call['arguments']);
    Object payload;
    switch (name) {
      case 'get_clothing_details':
        final ids = OutfitSuggestion._stringList(arguments['ids']);
        final details = await _wardrobe.getClothingDetails(ids);
        payload = details
            .map(
              (item) => _clothingItemDetails(item, _wardrobe.decodeListField),
            )
            .toList();
      case 'get_wardrobe_summary':
        final summary = await _wardrobe.wardrobeSummary();
        payload = summary.map((item) => item.toJson()).toList();
      default:
        payload = {'error': 'Unknown tool: $name'};
    }
    return {
      'type': 'function_call_output',
      'call_id': callId,
      'output': jsonEncode(payload),
    };
  }

  Map<String, Object?> _decodeArguments(Object? value) {
    if (value is Map<String, Object?>) {
      return value;
    }
    if (value is String && value.trim().isNotEmpty) {
      try {
        final decoded = jsonDecode(value);
        if (decoded is Map<String, Object?>) {
          return decoded;
        }
        if (decoded is Map) {
          return decoded.cast<String, Object?>();
        }
      } on FormatException {
        return const {};
      }
    }
    return const {};
  }

  List<OutfitSuggestion> _parseSuggestions(Map<String, Object?> response) {
    final outputText = extractOutputText(response).trim();
    if (outputText.isEmpty) {
      throw const FormatException(
        'Outfit response did not contain output text.',
      );
    }
    final decoded = jsonDecode(outputText);
    final list = decoded is List
        ? decoded
        : decoded is Map
        ? decoded['suggestions']
        : null;
    if (list is! List) {
      throw const FormatException(
        'Outfit response did not contain suggestions.',
      );
    }
    return list
        .whereType<Map>()
        .map((item) => OutfitSuggestion.fromJson(item.cast<String, Object?>()))
        .toList(growable: false);
  }

  OutfitSuggestion _validatedSuggestion(
    OutfitSuggestion suggestion,
    Set<String> validIds, {
    List<String> requiredIds = const [],
  }) {
    final keptIds = <String>[];
    final seenIds = <String>{};
    for (final id in suggestion.itemIds) {
      if (validIds.contains(id) && seenIds.add(id)) {
        keptIds.add(id);
      }
    }
    final removedCount = suggestion.itemIds.length - keptIds.length;
    final restoredIds = <String>[];
    for (final id in requiredIds) {
      if (validIds.contains(id) && seenIds.add(id)) {
        keptIds.add(id);
        restoredIds.add(id);
      }
    }
    return OutfitSuggestion(
      title: suggestion.title,
      itemIds: keptIds,
      rationale: suggestion.rationale,
      warnings: [
        ...suggestion.warnings,
        if (removedCount > 0)
          'Removed $removedCount invalid or duplicate item IDs.',
        if (restoredIds.isNotEmpty)
          'Kept ${restoredIds.length} pinned '
              '${restoredIds.length == 1 ? 'item' : 'items'} on the board.',
      ],
      canvasLayoutJson: suggestion.canvasLayoutJson,
    );
  }
}

Map<String, Object?> _clothingItemDetails(
  ClothingItem item,
  List<String> Function(String) decodeList,
) {
  return {
    'id': item.id,
    'name': item.name,
    'category': item.category,
    'subCategory': item.subCategory,
    'description': item.description,
    'notes': item.userNotes,
    'primaryColors': decodeList(item.primaryColors),
    'secondaryColors': decodeList(item.secondaryColors),
    'styleTags': decodeList(item.styleTags),
    'seasonTags': decodeList(item.seasonTags),
    'occasionTags': decodeList(item.occasionTags),
    'warmthLevel': item.warmthLevel,
    'formality': item.formality,
    'fit': item.fit,
    'fitObservation': item.fitObservation,
    'materials': decodeList(item.materials),
    'pattern': item.pattern,
  };
}

const _tools = [
  {
    'type': 'function',
    'name': 'get_clothing_details',
    'description':
        'Fetch full local details for likely wardrobe item candidates.',
    'parameters': {
      'type': 'object',
      'additionalProperties': false,
      'required': ['ids'],
      'properties': {
        'ids': {
          'type': 'array',
          'items': {'type': 'string'},
        },
      },
    },
  },
  {
    'type': 'function',
    'name': 'get_wardrobe_summary',
    'description': 'Fetch compact local wardrobe summaries.',
    'parameters': {
      'type': 'object',
      'additionalProperties': false,
      'required': [],
      'properties': <String, Object?>{},
    },
  },
];

const _outfitSchema = {
  'type': 'object',
  'additionalProperties': false,
  'required': ['suggestions'],
  'properties': {
    'suggestions': {
      'type': 'array',
      'items': {
        'type': 'object',
        'additionalProperties': false,
        'required': [
          'title',
          'itemIds',
          'rationale',
          'warnings',
          'canvasLayoutJson',
        ],
        'properties': {
          'title': {'type': 'string'},
          'itemIds': {
            'type': 'array',
            'items': {'type': 'string'},
          },
          'rationale': {'type': 'string'},
          'warnings': {
            'type': 'array',
            'items': {'type': 'string'},
          },
          'canvasLayoutJson': {
            'type': ['string', 'null'],
          },
        },
      },
    },
  },
};
