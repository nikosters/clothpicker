import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:image/image.dart' as image;

import '../codex/codex_inference_client.dart';
import 'image_data_url.dart';

class BackgroundRemovalWorkflow {
  BackgroundRemovalWorkflow(this._client);

  final CodexInferenceClient _client;

  Future<List<int>?> removeBackground(File imageFile) async {
    final bytes = await imageFile.readAsBytes();
    final response = await _client.createResponse(
      buildBackgroundRemovalRequest(
        imageDataUrl(path: imageFile.path, bytes: bytes),
      ),
    );

    final generatedBytes = _extractImageBytes(response);
    if (generatedBytes == null) {
      return null;
    }
    return Isolate.run(() => makeEdgeBackgroundTransparent(generatedBytes));
  }

  Uint8List? _extractImageBytes(Map<String, Object?> response) {
    final encoded = extractBackgroundRemovalImage(response);
    return encoded == null ? null : base64Decode(encoded);
  }
}

Map<String, Object?> buildBackgroundRemovalRequest(String imageUrl) {
  return {
    'model': codexDefaultModel,
    'store': false,
    'input': [
      {
        'role': 'user',
        'content': [
          {
            'type': 'input_text',
            'text':
                'Isolate the main garment from this clothing photo. Preserve its exact shape, colors, texture, labels, and details. Center it with empty space around every edge. Replace everything else with a flat pure white #FFFFFF background with no floor, shadow, gradient, or surrounding objects.',
          },
          {'type': 'input_image', 'image_url': imageUrl, 'detail': 'low'},
        ],
      },
    ],
    'tools': [
      {'type': 'image_generation', 'output_format': 'png'},
    ],
    'tool_choice': {'type': 'image_generation'},
  };
}

String? extractBackgroundRemovalImage(Map<String, Object?> response) {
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

Uint8List makeEdgeBackgroundTransparent(Uint8List sourceBytes) {
  image.Image? decoded;
  try {
    decoded = image.decodeImage(sourceBytes);
  } on Object {
    throw const FormatException('The generated cutout is not a valid image.');
  }
  if (decoded == null) {
    throw const FormatException('The generated cutout is not a valid image.');
  }

  var containsTransparency = false;
  for (final pixel in decoded) {
    if (pixel.a < 250) {
      containsTransparency = true;
      break;
    }
  }
  if (containsTransparency) {
    return image.encodePng(decoded);
  }

  final rgba = decoded.convert(numChannels: 4);
  final background = _averageCornerColor(rgba);
  final width = rgba.width;
  final height = rgba.height;
  final visited = Uint8List(width * height);
  final queue = <int>[];
  var cursor = 0;

  void add(int x, int y) {
    final offset = y * width + x;
    if (visited[offset] != 0) {
      return;
    }
    final pixel = rgba.getPixel(x, y);
    if (_colorDistance(pixel, background) > 105) {
      return;
    }
    visited[offset] = 1;
    queue.add(offset);
  }

  for (var x = 0; x < width; x++) {
    add(x, 0);
    if (height > 1) add(x, height - 1);
  }
  for (var y = 1; y < height - 1; y++) {
    add(0, y);
    if (width > 1) add(width - 1, y);
  }

  while (cursor < queue.length) {
    final offset = queue[cursor++];
    final x = offset % width;
    final y = offset ~/ width;
    final pixel = rgba.getPixel(x, y);
    final distance = _colorDistance(pixel, background);
    final alpha = (((distance - 18) / 62) * 255).round().clamp(0, 255);
    rgba.setPixelRgba(x, y, pixel.r, pixel.g, pixel.b, alpha);

    if (x > 0) add(x - 1, y);
    if (x + 1 < width) add(x + 1, y);
    if (y > 0) add(x, y - 1);
    if (y + 1 < height) add(x, y + 1);
  }

  return image.encodePng(rgba);
}

_RgbColor _averageCornerColor(image.Image source) {
  final sampleSize = math.max(
    1,
    math.min(12, math.min(source.width, source.height) ~/ 8),
  );
  var red = 0.0;
  var green = 0.0;
  var blue = 0.0;
  var count = 0;

  void sampleCorner(int startX, int startY) {
    for (var y = startY; y < startY + sampleSize; y++) {
      for (var x = startX; x < startX + sampleSize; x++) {
        final pixel = source.getPixel(x, y);
        red += pixel.r;
        green += pixel.g;
        blue += pixel.b;
        count++;
      }
    }
  }

  sampleCorner(0, 0);
  sampleCorner(source.width - sampleSize, 0);
  sampleCorner(0, source.height - sampleSize);
  sampleCorner(source.width - sampleSize, source.height - sampleSize);
  return _RgbColor(red / count, green / count, blue / count);
}

double _colorDistance(image.Pixel pixel, _RgbColor color) {
  final red = pixel.r - color.red;
  final green = pixel.g - color.green;
  final blue = pixel.b - color.blue;
  return math.sqrt(red * red + green * green + blue * blue);
}

class _RgbColor {
  const _RgbColor(this.red, this.green, this.blue);

  final double red;
  final double green;
  final double blue;
}
