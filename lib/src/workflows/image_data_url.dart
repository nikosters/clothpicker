import 'dart:convert';

import 'package:path/path.dart' as p;

String imageDataUrl({required String path, required List<int> bytes}) {
  return 'data:${imageMimeTypeForPath(path)};base64,${base64Encode(bytes)}';
}

String imageMimeTypeForPath(String path) {
  switch (p.extension(path).toLowerCase()) {
    case '.jpg':
    case '.jpeg':
      return 'image/jpeg';
    case '.png':
      return 'image/png';
    case '.webp':
      return 'image/webp';
    case '.gif':
      return 'image/gif';
    default:
      return 'image/jpeg';
  }
}
