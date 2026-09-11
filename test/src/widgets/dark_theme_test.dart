import 'package:clothpicker/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('outfit surfaces update when switching to dark mode', (
    tester,
  ) async {
    Widget board(Brightness brightness) => MaterialApp(
      theme: clothpickerTheme(brightness),
      home: const Scaffold(
        body: SizedBox(
          width: 390,
          child: PaperTurntableBoard(
            items: [],
            pinnedItemIds: {},
            loading: true,
          ),
        ),
      ),
    );
    await tester.pumpWidget(board(Brightness.light));
    final ringFinder = find.descendant(
      of: find.byType(AnimatedRotation),
      matching: find.byType(CustomPaint),
    );
    final lightRings = tester.widget<CustomPaint>(ringFinder).painter!;
    await tester.pumpWidget(board(Brightness.dark));
    await tester.pump(const Duration(milliseconds: 300));
    final surfaces = tester
        .widgetList<DecoratedBox>(
          find.descendant(
            of: find.byType(PaperTurntableBoard),
            matching: find.byType(DecoratedBox),
          ),
        )
        .map((box) => box.decoration)
        .whereType<BoxDecoration>()
        .map((decoration) => decoration.color)
        .whereType<Color>();
    final circles = tester
        .widgetList<DecoratedBox>(
          find.descendant(
            of: find.byType(PaperTurntableBoard),
            matching: find.byType(DecoratedBox),
          ),
        )
        .map((box) => box.decoration)
        .whereType<BoxDecoration>()
        .where((decoration) => decoration.shape == BoxShape.circle);
    expect(circles, hasLength(1));
    expect(
      circles.single.color,
      clothpickerTheme(Brightness.dark).colorScheme.surface,
    );
    final darkRings = tester.widget<CustomPaint>(ringFinder).painter!;
    expect(darkRings.shouldRepaint(lightRings), isTrue);
    final overlay = tester.widgetList<ColoredBox>(
      find.descendant(
        of: find.byType(IgnorePointer),
        matching: find.byType(ColoredBox),
      ),
    );
    expect(overlay, isNotEmpty);
    for (final box in overlay) {
      expect(box.color.computeLuminance(), lessThan(.2));
    }
    expect(surfaces, isNotEmpty);
    for (final color in surfaces) {
      expect(color.computeLuminance(), lessThan(.2));
    }
    expect(tester.takeException(), isNull);
  });

  test('dark buttons, snackbars, and selected chip labels stay legible', () {
    final theme = clothpickerTheme(Brightness.dark);
    final button = theme.filledButtonTheme.style!;
    final background = button.backgroundColor!.resolve({})!;
    final foreground = button.foregroundColor!.resolve({})!;
    expect(background.computeLuminance(), lessThan(.2));
    expect(
      (foreground.computeLuminance() + .05) /
          (background.computeLuminance() + .05),
      greaterThanOrEqualTo(4.5),
    );
    expect(
      theme.snackBarTheme.backgroundColor!.computeLuminance(),
      lessThan(.2),
    );
    final label = WidgetStateProperty.resolveAs<TextStyle>(
      theme.chipTheme.labelStyle!,
      {WidgetState.selected},
    );
    expect(label.color!.computeLuminance(), lessThan(.2));
    expect(
      theme.colorScheme.secondaryContainer.computeLuminance(),
      lessThan(.2),
    );
  });
}
