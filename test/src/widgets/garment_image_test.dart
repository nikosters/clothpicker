import 'dart:io';

import 'package:clothpicker/src/widgets/garment_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as image;

void main() {
  testWidgets('never shows the original while a cutout loads or changes', (
    tester,
  ) async {
    final directory = Directory.systemTemp.createTempSync('garment-image-test');
    addTearDown(() => directory.deleteSync(recursive: true));
    final cutout = File('${directory.path}/cutout.png');
    final source = image.Image(width: 8, height: 8, numChannels: 4);
    source.setPixelRgba(4, 4, 255, 255, 255, 255);
    cutout.writeAsBytesSync(image.encodePng(source));
    final second = cutout.copySync('${directory.path}/second.png');

    Widget build(String path) => MaterialApp(
      home: SizedBox.square(
        dimension: 100,
        child: GarmentImage(
          originalPath: '${directory.path}/original.png',
          cutoutPath: path,
        ),
      ),
    );
    bool showsOriginal() => tester
        .widgetList<Image>(find.byType(Image))
        .any((widget) => widget.image is FileImage);

    await tester.pumpWidget(build(cutout.path));
    expect(showsOriginal(), isFalse);
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 200)),
    );
    await tester.pump();
    expect(find.byType(Image), findsOneWidget);
    expect(tester.widget<Image>(find.byType(Image)).image, isA<MemoryImage>());

    await tester.pumpWidget(build(second.path));
    expect(showsOriginal(), isFalse);
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 200)),
    );
    await tester.pump();
    expect(showsOriginal(), isFalse);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('falls back to original only after cutout loading fails', (
    tester,
  ) async {
    final directory = Directory.systemTemp.createTempSync(
      'garment-image-fallback',
    );
    addTearDown(() => directory.deleteSync(recursive: true));
    await tester.pumpWidget(
      MaterialApp(
        home: GarmentImage(
          originalPath: '${directory.path}/original.png',
          cutoutPath: '${directory.path}/missing-cutout.png',
        ),
      ),
    );
    expect(find.byType(Image), findsNothing);
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 200)),
    );
    await tester.pump();
    expect(tester.widget<Image>(find.byType(Image)).image, isA<FileImage>());
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
