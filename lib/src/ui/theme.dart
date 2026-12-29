part of '../../main.dart';

ThemeData clothpickerTheme(Brightness brightness) {
  final dark = brightness == Brightness.dark;
  final surface = dark ? Colors.black : Colors.white;
  final ink = dark ? Colors.white : Colors.black;
  final panel = dark ? const Color(0xff1c1c1e) : const Color(0xfff3f4f6);
  final line = dark ? const Color(0xff323235) : const Color(0xffe3e4e8);
  final accent = dark ? const Color(0xff99b3ff) : const Color(0xff3454df);
  final muted = dark ? const Color(0xffb0b1b7) : const Color(0xff63656e);
  final scheme = ColorScheme.fromSeed(seedColor: accent, brightness: brightness)
      .copyWith(
        primary: ink,
        onPrimary: surface,
        secondary: accent,
        secondaryContainer: panel,
        onSecondaryContainer: ink,
        surface: surface,
        onSurface: ink,
        surfaceTint: Colors.transparent,
        onSurfaceVariant: muted,
        outline: muted,
        outlineVariant: line,
        surfaceContainerLowest: surface,
        surfaceContainerLow: panel,
        surfaceContainer: panel,
        surfaceContainerHigh: panel,
        surfaceContainerHighest: panel,
      );
  final base = ThemeData(useMaterial3: true, colorScheme: scheme);
  final type = base.textTheme.apply(bodyColor: ink, displayColor: ink);
  final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(12));
  final field = OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: BorderSide.none,
  );
  return base.copyWith(
    scaffoldBackgroundColor: surface,
    textTheme: type.copyWith(
      headlineSmall: type.headlineSmall!.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -.7,
      ),
      titleLarge: type.titleLarge!.copyWith(
        fontSize: 21,
        fontWeight: FontWeight.w700,
        letterSpacing: -.5,
      ),
      titleMedium: type.titleMedium!.copyWith(
        fontWeight: FontWeight.w600,
        letterSpacing: -.2,
      ),
      bodySmall: type.bodySmall!.copyWith(color: muted, fontSize: 13),
    ),
    appBarTheme: AppBarTheme(
      centerTitle: false,
      backgroundColor: surface,
      foregroundColor: ink,
      elevation: 0,
      scrolledUnderElevation: 0,
      actionsPadding: const EdgeInsets.only(right: 6),
      titleTextStyle: type.titleLarge!.copyWith(
        fontSize: 25,
        fontWeight: FontWeight.w800,
        letterSpacing: -.9,
      ),
    ),
    cardTheme: CardThemeData(elevation: 0, color: panel, shape: shape),
    dividerTheme: DividerThemeData(color: line, thickness: .7, space: 1),
    tabBarTheme: TabBarThemeData(
      labelColor: ink,
      unselectedLabelColor: muted,
      labelStyle: type.labelLarge!.copyWith(fontWeight: FontWeight.w600),
      indicatorSize: TabBarIndicatorSize.tab,
      indicatorColor: ink,
      dividerColor: line,
    ),
    navigationBarTheme: NavigationBarThemeData(
      height: 55,
      elevation: 0,
      backgroundColor: surface,
      indicatorColor: Colors.transparent,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
      iconTheme: WidgetStatePropertyAll(IconThemeData(color: ink, size: 27)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: panel,
      border: field,
      enabledBorder: field,
      focusedBorder: field.copyWith(
        borderSide: BorderSide(color: ink, width: 1.3),
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 14),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: panel,
      selectedColor: ink,
      side: BorderSide.none,
      shape: const StadiumBorder(),
      showCheckmark: false,
      labelStyle: WidgetStateTextStyle.resolveWith(
        (states) => TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: states.contains(WidgetState.selected) ? surface : ink,
        ),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: ink,
        foregroundColor: surface,
        minimumSize: const Size(48, 46),
        shape: shape,
        textStyle: type.titleSmall,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(48, 46),
        shape: shape,
        side: BorderSide(color: line),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: accent),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: dark ? panel : ink,
      contentTextStyle: type.bodyMedium!.copyWith(color: Colors.white),
      behavior: SnackBarBehavior.floating,
      shape: shape,
    ),
  );
}
