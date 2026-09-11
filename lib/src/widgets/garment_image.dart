import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../workflows/background_removal.dart';

/// Cutouts are fitted to their visible bounds, including older padded files.
/// The original is shown only when no cutout exists or loading fails.
/// Never substitute it while a cutout is still loading.
class GarmentImage extends StatefulWidget {
  const GarmentImage({required this.originalPath, this.cutoutPath, super.key});
  final String originalPath;
  final String? cutoutPath;

  @override
  State<GarmentImage> createState() => _GarmentImageState();
}

class _GarmentImageState extends State<GarmentImage> {
  Future<Uint8List>? _cutout;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(GarmentImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.cutoutPath != widget.cutoutPath) _load();
  }

  void _load() {
    final path = widget.cutoutPath;
    _cutout = path == null
        ? null
        : Isolate.run(
            () => trimTransparentMargins(File(path).readAsBytesSync()),
          );
  }

  Widget _original() => Image.file(
    File(widget.originalPath),
    fit: BoxFit.contain,
    errorBuilder: (_, __, ___) =>
        const Icon(Icons.image_not_supported_outlined),
  );

  @override
  Widget build(BuildContext context) {
    if (_cutout == null) return _original();
    return FutureBuilder<Uint8List>(
      key: ValueKey(widget.cutoutPath),
      future: _cutout,
      builder: (context, snapshot) => snapshot.hasData
          ? Image.memory(
              snapshot.data!,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => _original(),
            )
          : snapshot.hasError
          ? _original()
          : const SizedBox.expand(),
    );
  }
}
