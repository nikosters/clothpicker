import 'dart:io';
import 'dart:isolate';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:image/image.dart' as image;

/// Uses a foreground mask on the original photograph, never generated pixels
/// or a color key that could erase pale garments.
class BackgroundRemovalWorkflow {
  const BackgroundRemovalWorkflow({
    MethodChannel channel = const MethodChannel(
      'clothpicker/subject_segmentation',
    ),
  }) : _channel = channel;

  final MethodChannel _channel;

  Future<List<int>> removeBackground(File imageFile) async {
    final source = await imageFile.readAsBytes();
    final prepared = await Isolate.run(() => prepareSegmentationImage(source));
    try {
      final cutout = await _channel.invokeMethod<Uint8List>(
        'removeBackground',
        prepared,
      );
      if (cutout == null || cutout.isEmpty) {
        throw const FormatException(
          'No garment was found. Try a clearer photo.',
        );
      }
      return await Isolate.run(() => trimTransparentMargins(cutout));
    } on PlatformException catch (error) {
      throw BackgroundRemovalException(
        error.message ?? 'Background removal failed. Try again.',
      );
    } on MissingPluginException {
      throw const BackgroundRemovalException(
        'Background removal requires the updated Android app.',
      );
    }
  }
}

class BackgroundRemovalException implements Exception {
  const BackgroundRemovalException(this.message);
  final String message;
  @override
  String toString() => message;
}

Uint8List prepareSegmentationImage(Uint8List bytes) {
  final decoded = _decodeImage(bytes);
  var oriented = image.bakeOrientation(decoded);
  final longest = math.max(oriented.width, oriented.height);
  if (longest > 2048) {
    oriented = image.copyResize(
      oriented,
      width: (oriented.width * 2048 / longest).round(),
      height: (oriented.height * 2048 / longest).round(),
      interpolation: image.Interpolation.average,
    );
  }
  return image.encodePng(oriented);
}

/// Crop only empty margins. Color and alpha inside the garment stay intact.
Uint8List trimTransparentMargins(Uint8List bytes) {
  final decoded = _decodeImage(bytes);
  var left = decoded.width;
  var top = decoded.height;
  var right = -1;
  var bottom = -1;
  for (final pixel in decoded) {
    if (pixel.a > 8) {
      left = math.min(left, pixel.x);
      top = math.min(top, pixel.y);
      right = math.max(right, pixel.x);
      bottom = math.max(bottom, pixel.y);
    }
  }
  if (right < left) {
    throw const FormatException('No garment was found. Try a clearer photo.');
  }
  final padding = (math.max(right - left + 1, bottom - top + 1) * .025).ceil();
  left = math.max(0, left - padding);
  top = math.max(0, top - padding);
  right = math.min(decoded.width - 1, right + padding);
  bottom = math.min(decoded.height - 1, bottom + padding);
  return image.encodePng(
    image.copyCrop(
      decoded,
      x: left,
      y: top,
      width: right - left + 1,
      height: bottom - top + 1,
    ),
  );
}

image.Image _decodeImage(Uint8List bytes) {
  try {
    final decoded = image.decodeImage(bytes);
    if (decoded != null) return decoded;
  } on Object {
    // Some decoders throw RangeError on truncated input.
  }
  throw const FormatException('This image could not be read.');
}
