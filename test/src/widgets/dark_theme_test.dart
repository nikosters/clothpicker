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
        body: OutfitGrid(items: [], pinnedItemIds: {}),
      ),
    );
    await tester.pumpWidget(board(Brightness.light));
    final finder = find.byType(OutfitGrid);
    Color surface() => Theme.of(tester.element(finder)).colorScheme.surface;
    expect(surface().computeLuminance(), greaterThan(.8));
    await tester.pumpWidget(board(Brightness.dark));
    await tester.pumpAndSettle();
    expect(surface().computeLuminance(), lessThan(.2));
    expect(tester.takeException(), isNull);
  });

  test('dark buttons, snackbars, and selected chip labels stay legible', () {
    final theme = clothpickerTheme(Brightness.dark);
    final button = theme.filledButtonTheme.style!;
    final background = button.backgroundColor!.resolve({})!;
    final foreground = button.foregroundColor!.resolve({})!;
    expect(background.computeLuminance(), greaterThan(.8));
    expect(
      (background.computeLuminance() + .05) /
          (foreground.computeLuminance() + .05),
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
