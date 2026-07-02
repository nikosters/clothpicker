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
      title: json['title'] is String ? json['title']! as String : 'Outfit',
      itemIds: _stringList(json['itemIds'] ?? json['item_ids']),
      rationale: json['rationale'] is String
          ? json['rationale']! as String
          : '',
      warnings: _stringList(json['warnings']),
      canvasLayoutJson: json['canvasLayoutJson'] is String
          ? json['canvasLayoutJson']! as String
          : json['canvas_layout_json'] is String
          ? json['canvas_layout_json']! as String
          : null,
    );
  }

  static List<String> _stringList(Object? value) {
    if (value is List) {
      return value.whereType<String>().toList(growable: false);
    }
    return const [];
  }
}

class OutfitGenerationWorkflow {
  OutfitGenerationWorkflow({
    required WardrobeRepository wardrobe,
    CodexInferenceClient? client,
    ResponseCreator? responseCreator,
    Uuid? uuid,
  }) : _wardrobe = wardrobe,
       _responseCreator = responseCreator ?? client!.createResponse,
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
  }) async {
    final summary = await _wardrobe.wardrobeSummary();
    final messages = [
      {
        'role': 'system',
        'content':
            'You build outfits from local wardrobe item IDs. Use only provided IDs. Return strict JSON with suggestions.',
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
        }),
      },
    ];

    var response = await _responseCreator(_requestBody(messages));
    final toolCalls = extractToolCalls(response);
    if (toolCalls.isNotEmpty) {
      final toolOutputs = await Future.wait(toolCalls.map(_resolveToolCall));
      response = await _responseCreator(
        _requestBody([...messages, ...toolOutputs]),
      );
    }

    final suggestions = _parseSuggestions(response);
    final validIds = await _wardrobe.existingItemIds();
    return suggestions
        .map((suggestion) => _validatedSuggestion(suggestion, validIds))
        .where((suggestion) => suggestion.itemIds.isNotEmpty)
        .toList(growable: false);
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
      'input': input,
      'tools': _tools,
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
    final arguments = _decodeArguments(call['arguments']);
    Object payload;
    switch (name) {
      case 'get_clothing_details':
        final ids = OutfitSuggestion._stringList(arguments['ids']);
        final details = await _wardrobe.getClothingDetails(ids);
        payload = details.map(_clothingItemDetails).toList();
      case 'get_wardrobe_summary':
        final filters = arguments['filters'] is Map
            ? (arguments['filters']! as Map).cast<String, Object?>()
            : null;
        final summary = await _wardrobe.wardrobeSummary(filters: filters);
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
      final decoded = jsonDecode(value);
      if (decoded is Map<String, Object?>) {
        return decoded;
      }
      if (decoded is Map) {
        return decoded.cast<String, Object?>();
      }
    }
    return const {};
  }

  List<OutfitSuggestion> _parseSuggestions(Map<String, Object?> response) {
    final decoded = jsonDecode(extractOutputText(response));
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
    Set<String> validIds,
  ) {
    final keptIds = suggestion.itemIds
        .where(validIds.contains)
        .toList(growable: false);
    final removedCount = suggestion.itemIds.length - keptIds.length;
    return OutfitSuggestion(
      title: suggestion.title,
      itemIds: keptIds,
      rationale: suggestion.rationale,
      warnings: [
        ...suggestion.warnings,
        if (removedCount > 0) 'Removed $removedCount unavailable item IDs.',
      ],
      canvasLayoutJson: suggestion.canvasLayoutJson,
    );
  }
}

Map<String, Object?> _clothingItemDetails(ClothingItem item) {
  return {
    'id': item.id,
    'name': item.name,
    'category': item.category,
    'subCategory': item.subCategory,
    'description': item.description,
    'notes': item.userNotes,
    'primaryColors': jsonDecode(item.primaryColors),
    'secondaryColors': jsonDecode(item.secondaryColors),
    'styleTags': jsonDecode(item.styleTags),
    'seasonTags': jsonDecode(item.seasonTags),
    'occasionTags': jsonDecode(item.occasionTags),
    'warmthLevel': item.warmthLevel,
    'formality': item.formality,
    'fit': item.fit,
    'materials': jsonDecode(item.materials),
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
    'description':
        'Fetch compact local wardrobe summaries, optionally filtered.',
    'parameters': {
      'type': 'object',
      'additionalProperties': false,
      'properties': {
        'filters': {'type': 'object'},
      },
    },
  },
];

const _outfitSchema = {
  'type': 'array',
  'items': {
    'type': 'object',
    'additionalProperties': false,
    'required': ['title', 'itemIds', 'rationale', 'warnings'],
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
      'canvasLayoutJson': {'type': 'string'},
    },
  },
};
