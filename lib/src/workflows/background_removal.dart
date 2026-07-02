import 'dart:convert';
import 'dart:io';

import '../codex/codex_inference_client.dart';
import 'image_data_url.dart';

class BackgroundRemovalWorkflow {
  BackgroundRemovalWorkflow(this._client);

  final CodexInferenceClient _client;

  Future<List<int>?> removeBackground(File imageFile) async {
    final bytes = await imageFile.readAsBytes();
    final response = await _client.createResponse({
      'model': codexDefaultModel,
      'store': false,
      'input': [
        {
          'role': 'user',
          'content': [
            {
              'type': 'input_text',
              'text':
                  'Remove the background from this clothing photo. Preserve the garment exactly. Return a clean PNG cutout suitable for a wardrobe board.',
            },
            {
              'type': 'input_image',
              'image_url': imageDataUrl(path: imageFile.path, bytes: bytes),
              'detail': 'low',
            },
          ],
        },
      ],
      'tools': [
        {
          'type': 'image_generation',
          'background': 'transparent',
          'output_format': 'png',
        },
      ],
      'tool_choice': {'type': 'image_generation'},
    });

    final image = _extractBase64Png(response);
    if (image == null) {
      return null;
    }
    return base64Decode(image);
  }

  String? _extractBase64Png(Map<String, Object?> response) {
    final output = response['output'];
    if (output is! List) {
      return null;
    }
    for (final item in output.whereType<Map>()) {
      final result = item['result'] ?? item['image'] ?? item['b64_json'];
      if (result is String && result.isNotEmpty) {
        return result.contains(',') ? result.split(',').last : result;
      }
      final content = item['content'];
      if (content is List) {
        for (final part in content.whereType<Map>()) {
          final value = part['b64_json'] ?? part['image_base64'];
          if (value is String && value.isNotEmpty) {
            return value.contains(',') ? value.split(',').last : value;
          }
        }
      }
    }
    return null;
  }
}
