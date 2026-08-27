import 'dart:convert';

String extractOutputText(Map<String, Object?> response) {
  final direct = response['output_text'];
  if (direct is String && direct.trim().isNotEmpty) {
    return direct;
  }

  final output = response['output'];
  if (output is List) {
    final buffer = StringBuffer();
    for (final item in output.whereType<Map>()) {
      final content = item['content'];
      if (content is List) {
        for (final part in content.whereType<Map>()) {
          final text = part['text'];
          if (text is String) {
            buffer.write(text);
          }
        }
      }
    }
    if (buffer.isNotEmpty) {
      return buffer.toString();
    }
  }

  return '';
}

Map<String, Object?> parseJsonObjectFromResponse(
  Map<String, Object?> response,
) {
  final text = extractOutputText(response).trim();
  if (text.isEmpty) {
    throw const FormatException('Response did not contain output text.');
  }
  final decoded = jsonDecode(_normalizeJsonObjectText(text));
  if (decoded is Map<String, Object?>) {
    return decoded;
  }
  if (decoded is Map) {
    return decoded.cast<String, Object?>();
  }
  throw const FormatException('Response JSON was not an object.');
}

String _normalizeJsonObjectText(String text) {
  final trimmed = text.trim();
  if (trimmed.startsWith('{') && trimmed.endsWith('}')) {
    return trimmed;
  }
  final fenceMatch = RegExp(
    r'```(?:json)?\s*([\s\S]*?)\s*```',
    caseSensitive: false,
  ).firstMatch(trimmed);
  final fenced = fenceMatch?.group(1)?.trim();
  if (fenced != null && fenced.startsWith('{') && fenced.endsWith('}')) {
    return fenced;
  }
  final start = trimmed.indexOf('{');
  final end = trimmed.lastIndexOf('}');
  if (start >= 0 && end > start) {
    return trimmed.substring(start, end + 1);
  }
  return trimmed;
}

List<Map<String, Object?>> extractToolCalls(Map<String, Object?> response) {
  return extractOutputItems(
    response,
  ).where((item) => item['type'] == 'function_call').toList(growable: false);
}

List<Map<String, Object?>> extractOutputItems(Map<String, Object?> response) {
  final output = response['output'];
  if (output is! List) {
    return const [];
  }
  return output
      .whereType<Map>()
      .map((item) => item.cast<String, Object?>())
      .toList(growable: false);
}
