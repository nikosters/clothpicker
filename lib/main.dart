import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';

import 'src/app_providers.dart';
import 'src/widgets/garment_image.dart';
import 'src/auth/codex_auth_service.dart';
import 'src/data/app_database.dart';
import 'src/data/wardrobe_repository.dart';
import 'src/network/weather_service.dart';
import 'src/workflows/clothing_classification.dart';
import 'src/workflows/outfit_generation.dart';

const _turntableInk = Color(0xFF24282B);
const _turntablePaper = Color(0xFFF7F8FA);
const _turntablePaperDark = Color(0xFFEEF0F3);
const _turntableCoral = Color(0xFF597D00);
const _turntableCoralSoft = Color(0xFFF6DDDA);
const _turntableAcid = Color(0xFFBEF700);
const _turntableError = Color(0xFF9B2C1B);
const _turntableNight = Color(0xFF16191D);
const _turntableNightRaised = Color(0xFF22262C);
const _turntableNightInk = Color(0xFFF7F8FA);

void main() {
  runApp(const ProviderScope(child: ClothpickerApp()));
}

class ClothpickerApp extends ConsumerWidget {
  const ClothpickerApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(backgroundRemovalQueueProvider);
    final themeMode = ref.watch(themeModeControllerProvider);
    return MaterialApp.router(
      title: 'Clothpicker',
      debugShowCheckedModeBanner: false,
      theme: clothpickerTheme(Brightness.light),
      darkTheme: clothpickerTheme(Brightness.dark),
      themeMode: themeMode,
      routerConfig: _router,
    );
  }
}

ThemeData clothpickerTheme(Brightness brightness) {
  final isDark = brightness == Brightness.dark;
  final canvas = isDark ? _turntableNight : _turntablePaper;
  final raised = isDark ? _turntableNightRaised : _turntablePaperDark;
  final ink = isDark ? _turntableNightInk : _turntableInk;
  final outline = isDark ? const Color(0xFF3B424C) : const Color(0xFFDCE1E7);
  final muted = isDark ? const Color(0xFFADB5C0) : const Color(0xFF616B78);
  final field = isDark ? const Color(0xFF1D2126) : const Color(0xFFF1F3F5);
  final colorScheme =
      ColorScheme.fromSeed(
        seedColor: _turntableCoral,
        brightness: brightness,
      ).copyWith(
        primary: isDark ? _turntableAcid : ink,
        onPrimary: isDark ? _turntableInk : canvas,
        primaryContainer: _turntableAcid,
        onPrimaryContainer: _turntableInk,
        secondary: isDark ? _turntableAcid : _turntableCoral,
        onSecondary: isDark ? _turntableInk : Colors.white,
        secondaryContainer: raised,
        onSecondaryContainer: ink,
        tertiary: _turntableAcid,
        onTertiary: _turntableInk,
        surface: canvas,
        onSurface: ink,
        surfaceContainerLowest: canvas,
        surfaceContainerLow: field,
        surfaceContainer: raised,
        surfaceContainerHigh: raised,
        surfaceContainerHighest: raised,
        errorContainer: isDark ? const Color(0xFF442824) : _turntableCoralSoft,
        onErrorContainer: isDark ? const Color(0xFFFFB4A8) : _turntableError,
        onSurfaceVariant: muted,
        error: isDark ? const Color(0xFFFF8973) : _turntableError,
        onError: isDark ? _turntableInk : _turntablePaper,
        outline: outline,
        outlineVariant: isDark
            ? const Color(0xFF3B424C)
            : const Color(0xFFDCE1E7),
        shadow: Colors.black,
      );
  final base = ThemeData(useMaterial3: true, colorScheme: colorScheme);
  const squareShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(4)),
  );
  final displayText = base.textTheme.copyWith(
    displayLarge: base.textTheme.displayLarge?.copyWith(
      fontFamily: 'Roboto',
      fontWeight: FontWeight.w700,
      letterSpacing: -2,
    ),
    displayMedium: base.textTheme.displayMedium?.copyWith(
      fontFamily: 'Roboto',
      fontWeight: FontWeight.w700,
      letterSpacing: -1.5,
    ),
    headlineLarge: base.textTheme.headlineLarge?.copyWith(
      fontFamily: 'Roboto',
      fontWeight: FontWeight.w700,
      letterSpacing: -1,
    ),
    headlineMedium: base.textTheme.headlineMedium?.copyWith(
      fontFamily: 'Roboto',
      fontWeight: FontWeight.w700,
      letterSpacing: -.7,
    ),
    headlineSmall: base.textTheme.headlineSmall?.copyWith(
      fontFamily: 'Roboto',
      fontWeight: FontWeight.w700,
      letterSpacing: -.4,
    ),
    titleLarge: base.textTheme.titleLarge?.copyWith(
      fontFamily: 'Roboto',
      fontWeight: FontWeight.w700,
      letterSpacing: -.3,
    ),
    titleMedium: base.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w600,
    ),
    labelLarge: base.textTheme.labelLarge?.copyWith(
      fontWeight: FontWeight.w600,
      letterSpacing: .25,
    ),
  );
  return base.copyWith(
    scaffoldBackgroundColor: canvas,
    canvasColor: canvas,
    textTheme: displayText,
    appBarTheme: AppBarTheme(
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: canvas,
      foregroundColor: ink,
      surfaceTintColor: Colors.transparent,
      shape: Border(bottom: BorderSide(color: outline)),
      titleTextStyle: TextStyle(
        color: ink,
        fontFamily: 'Roboto',
        fontSize: 28,
        fontWeight: FontWeight.w700,
        letterSpacing: -1,
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      height: 76,
      elevation: 0,
      backgroundColor: canvas,
      indicatorColor: Colors.transparent,
      indicatorShape: squareShape,
      iconTheme: WidgetStateProperty.resolveWith((states) {
        return IconThemeData(color: ink);
      }),
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        return TextStyle(
          color: states.contains(WidgetState.selected) ? ink : muted,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: .5,
        );
      }),
    ),
    cardTheme: CardThemeData(
      color: canvas,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.black,
      elevation: 0,
      margin: const EdgeInsets.symmetric(vertical: 4),
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.all(Radius.circular(4)),
        side: BorderSide(color: outline),
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: canvas,
      selectedColor: _turntableAcid,
      disabledColor: raised,
      checkmarkColor: _turntableInk,
      labelStyle: WidgetStateTextStyle.resolveWith(
        (states) => TextStyle(
          color: states.contains(WidgetState.selected) ? _turntableInk : ink,
          fontWeight: FontWeight.w500,
        ),
      ),
      secondaryLabelStyle: const TextStyle(
        color: _turntableInk,
        fontWeight: FontWeight.w700,
      ),
      side: BorderSide(color: outline),
      shape: squareShape,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(48, 48),
        backgroundColor: isDark ? raised : ink,
        foregroundColor: isDark ? ink : canvas,
        disabledBackgroundColor: raised,
        disabledForegroundColor: muted,
        shape: squareShape,
        textStyle: const TextStyle(
          fontWeight: FontWeight.w600,
          letterSpacing: .35,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(48, 48),
        foregroundColor: ink,
        side: BorderSide(color: outline, width: 1.3),
        shape: squareShape,
        textStyle: const TextStyle(
          fontWeight: FontWeight.w600,
          letterSpacing: .25,
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: ink,
        shape: squareShape,
        textStyle: const TextStyle(fontWeight: FontWeight.w600),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(foregroundColor: ink, shape: squareShape),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: field,
      labelStyle: TextStyle(color: muted),
      floatingLabelStyle: TextStyle(color: ink, fontWeight: FontWeight.w600),
      border: OutlineInputBorder(
        borderRadius: const BorderRadius.all(Radius.circular(4)),
        borderSide: BorderSide(color: outline),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: const BorderRadius.all(Radius.circular(4)),
        borderSide: BorderSide(color: outline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: const BorderRadius.all(Radius.circular(4)),
        borderSide: BorderSide(color: colorScheme.primary, width: 2),
      ),
    ),
    searchBarTheme: SearchBarThemeData(
      backgroundColor: WidgetStatePropertyAll(field),
      surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
      elevation: const WidgetStatePropertyAll(0),
      shape: const WidgetStatePropertyAll(squareShape),
      side: WidgetStatePropertyAll(BorderSide(color: outline)),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: canvas,
      surfaceTintColor: Colors.transparent,
      shape: squareShape,
      titleTextStyle: TextStyle(
        color: ink,
        fontFamily: 'Roboto',
        fontSize: 24,
        fontWeight: FontWeight.w700,
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: canvas,
      surfaceTintColor: Colors.transparent,
      modalBackgroundColor: canvas,
      modalBarrierColor: Colors.black54,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
        side: BorderSide(color: outline),
      ),
    ),
    tabBarTheme: TabBarThemeData(
      labelColor: ink,
      unselectedLabelColor: muted,
      indicatorColor: isDark ? _turntableAcid : _turntableCoral,
      indicatorSize: TabBarIndicatorSize.tab,
      dividerColor: outline,
      labelStyle: const TextStyle(
        fontWeight: FontWeight.w600,
        letterSpacing: .3,
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: isDark ? raised : _turntableInk,
      contentTextStyle: TextStyle(color: _turntablePaper),
      actionTextColor: _turntableAcid,
      behavior: SnackBarBehavior.floating,
      shape: squareShape,
    ),
    dividerTheme: DividerThemeData(
      color: outline.withValues(alpha: .4),
      thickness: 1,
      space: 1,
    ),
    listTileTheme: ListTileThemeData(
      iconColor: ink,
      textColor: ink,
      shape: squareShape,
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: colorScheme.primary,
      linearTrackColor: raised,
      circularTrackColor: raised,
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.selected) ? _turntableInk : canvas;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.selected) ? _turntableAcid : raised;
      }),
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: colorScheme.primary,
      inactiveTrackColor: raised,
      thumbColor: ink,
      overlayColor: colorScheme.primary.withValues(alpha: .12),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? _turntableAcid
              : canvas;
        }),
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected) ? _turntableInk : ink;
        }),
        side: WidgetStatePropertyAll(BorderSide(color: outline)),
        shape: const WidgetStatePropertyAll(squareShape),
        textStyle: const WidgetStatePropertyAll(
          TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
    ),
  );
}

final _router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const WardrobeScreen()),
    GoRoute(
      path: '/add',
      builder: (context, state) => const AddClothingScreen(),
    ),
    GoRoute(
      path: '/clothing/:id',
      builder: (context, state) =>
          ClothingDetailScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/clothing/:id/edit',
      builder: (context, state) =>
          EditClothingScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/outfits',
      builder: (context, state) => const OutfitBuilderScreen(),
    ),
    GoRoute(
      path: '/outfit/:id',
      builder: (context, state) =>
          OutfitDetailScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsScreen(),
    ),
  ],
);

class AppShell extends StatelessWidget {
  const AppShell({
    required this.title,
    required this.child,
    this.actions,
    super.key,
  });

  final String title;
  final Widget child;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 76,
        titleSpacing: 20,
        title: Text(title),
        actions: actions,
      ),
      body: SafeArea(child: child),
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: Theme.of(context).colorScheme.outline),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _selectedIndex(context),
          onDestinationSelected: (index) {
            switch (index) {
              case 0:
                context.go('/');
              case 1:
                context.go('/outfits');
              case 2:
                context.go('/settings');
            }
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.checkroom_outlined),
              selectedIcon: _SelectedNavigationIcon(Icons.checkroom_outlined),
              label: 'Wardrobe',
            ),
            NavigationDestination(
              icon: Icon(Icons.dry_cleaning_outlined),
              selectedIcon: _SelectedNavigationIcon(
                Icons.dry_cleaning_outlined,
              ),
              label: 'Outfits',
            ),
            NavigationDestination(
              icon: Icon(Icons.settings_outlined),
              selectedIcon: _SelectedNavigationIcon(Icons.settings_outlined),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }

  int _selectedIndex(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;
    if (path.startsWith('/outfits')) {
      return 1;
    }
    if (path.startsWith('/settings')) {
      return 2;
    }
    return 0;
  }
}

class _SelectedNavigationIcon extends StatelessWidget {
  const _SelectedNavigationIcon(this.icon);
  final IconData icon;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, color: Theme.of(context).colorScheme.onSurface),
      const SizedBox(height: 5),
      Container(width: 24, height: 3, color: _turntableAcid),
    ],
  );
}

class WardrobeScreen extends ConsumerStatefulWidget {
  const WardrobeScreen({super.key});

  @override
  ConsumerState<WardrobeScreen> createState() => _WardrobeScreenState();
}

class _WardrobeScreenState extends ConsumerState<WardrobeScreen> {
  final _searchController = TextEditingController();
  PageController _pageController = PageController();
  String? _visibleItemIds;
  bool _showSearch = false;
  int _selectedIndex = 0;
  String? _category;
  String? _color;
  String? _season;
  String? _availability;
  bool _includeArchived = false;
  ClothingSort _sort = ClothingSort.newest;

  @override
  void dispose() {
    _searchController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final repository = ref.watch(wardrobeRepositoryProvider);
    final query = ClothingQuery(
      search: _searchController.text,
      category: _category,
      color: _color,
      season: _season,
      availability: _availability,
      includeArchived: _includeArchived,
      sort: _sort,
    );
    return AppShell(
      title: 'Wardrobe',
      actions: [
        IconButton(
          tooltip: _showSearch ? 'Close search' : 'Search wardrobe',
          onPressed: () => setState(() {
            _showSearch = !_showSearch;
            if (!_showSearch) _searchController.clear();
          }),
          icon: Icon(_showSearch ? Icons.close : Icons.search),
        ),
        IconButton(
          tooltip: 'Filter wardrobe',
          onPressed: _showFilters,
          icon: Badge(
            isLabelVisible:
                _category != null ||
                _color != null ||
                _season != null ||
                _availability != null ||
                _includeArchived ||
                _sort != ClothingSort.newest,
            child: const Icon(Icons.tune_outlined),
          ),
        ),
        IconButton(
          tooltip: 'Add clothing',
          onPressed: () => context.go('/add'),
          icon: const Icon(Icons.add),
        ),
      ],
      child: Column(
        children: [
          if (_showSearch)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: SearchBar(
                controller: _searchController,
                hintText: 'Search your wardrobe',
                leading: const Icon(Icons.search),
                onChanged: (_) => setState(() => _selectedIndex = 0),
              ),
            ),
          Container(
            height: 56,
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: Theme.of(context).colorScheme.outline,
                ),
              ),
            ),
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: _wardrobeCategories.length,
              itemBuilder: (context, index) {
                final choice = _wardrobeCategories[index];
                final selected = _category == choice.value;
                final colors = Theme.of(context).colorScheme;
                return Semantics(
                  selected: selected,
                  child: InkWell(
                    onTap: () => setState(() {
                      _category = choice.value;
                      _selectedIndex = 0;
                    }),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      decoration: BoxDecoration(
                        color: selected
                            ? (Theme.of(context).brightness == Brightness.dark
                                  ? colors.surfaceContainerHighest
                                  : colors.onSurface)
                            : null,
                        border: Border(
                          bottom: BorderSide(
                            color: selected
                                ? _turntableAcid
                                : Colors.transparent,
                            width: 3,
                          ),
                        ),
                      ),
                      child: Row(
                        children: [
                          if (choice.value != null) ...[
                            Icon(
                              choice.icon,
                              size: 23,
                              color: selected
                                  ? (Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? colors.onSurface
                                        : colors.surface)
                                  : colors.onSurfaceVariant,
                            ),
                            const SizedBox(width: 9),
                          ],
                          Text(
                            choice.label,
                            style: TextStyle(
                              color: selected
                                  ? (Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? colors.onSurface
                                        : colors.surface)
                                  : colors.onSurfaceVariant,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: StreamBuilder<List<ClothingItem>>(
              stream: repository.watchClothing(query),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(
                    child: Text('Database error: ${snapshot.error}'),
                  );
                }
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final rows = snapshot.data!;
                if (rows.isEmpty) {
                  return _EmptyState(
                    icon: Icons.checkroom_outlined,
                    title: query.search.isEmpty
                        ? 'No clothing here'
                        : 'No matches',
                    body: query.search.isEmpty
                        ? 'Add an item or change the current filters.'
                        : 'Try a shorter search or clear the filters.',
                  );
                }
                final selectedIndex = _selectedIndex < rows.length
                    ? _selectedIndex
                    : 0;
                final visibleItemIds = rows.map((item) => item.id).join();
                if (_visibleItemIds != visibleItemIds) {
                  _visibleItemIds = visibleItemIds;
                  final previousController = _pageController;
                  _pageController = PageController(initialPage: selectedIndex);
                  WidgetsBinding.instance.addPostFrameCallback(
                    (_) => previousController.dispose(),
                  );
                }
                final selected = rows[selectedIndex];
                return ListView(
                  padding: const EdgeInsets.only(bottom: 20),
                  children: [
                    SizedBox(
                      height: (MediaQuery.sizeOf(context).height * .39).clamp(
                        260.0,
                        520.0,
                      ),
                      child: PageView.builder(
                        key: ValueKey(rows.map((item) => item.id).join()),
                        controller: _pageController,
                        itemCount: rows.length,
                        onPageChanged: (index) =>
                            setState(() => _selectedIndex = index),
                        itemBuilder: (context, index) => _WardrobeSlide(
                          item: rows[index],
                          index: index,
                          total: rows.length,
                          onPrevious: index > 0
                              ? () => _pageController.previousPage(
                                  duration: const Duration(milliseconds: 220),
                                  curve: Curves.easeOut,
                                )
                              : null,
                          onNext: index < rows.length - 1
                              ? () => _pageController.nextPage(
                                  duration: const Duration(milliseconds: 220),
                                  curve: Curves.easeOut,
                                )
                              : null,
                          onRetry: () => ref
                              .read(backgroundRemovalQueueProvider)
                              .retryNow(rows[index].id),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    _WardrobeThumbnailRail(
                      items: rows,
                      selectedIndex: selectedIndex,
                      onSelected: (index) {
                        _pageController.animateToPage(
                          index,
                          duration: const Duration(milliseconds: 280),
                          curve: Curves.easeOutCubic,
                        );
                        setState(() => _selectedIndex = index);
                      },
                    ),
                    const SizedBox(height: 14),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: _WardrobeItemPanel(
                        key: ValueKey(selected.id),
                        item: selected,
                        repository: repository,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showFilters() async {
    final result = await showModalBottomSheet<ClothingQuery>(
      context: context,
      isScrollControlled: true,
      builder: (context) => _WardrobeFilters(
        category: _category,
        color: _color,
        season: _season,
        availability: _availability,
        includeArchived: _includeArchived,
        sort: _sort,
      ),
    );
    if (result == null) return;
    setState(() {
      _category = result.category;
      _color = result.color;
      _season = result.season;
      _availability = result.availability;
      _includeArchived = result.includeArchived;
      _sort = result.sort;
      _selectedIndex = 0;
    });
  }
}

const _wardrobeCategories = [
  _WardrobeCategory(null, 'All', Icons.checkroom_outlined),
  _WardrobeCategory('top', 'Tops', Icons.dry_cleaning_outlined),
  _WardrobeCategory('bottom', 'Bottoms', Icons.straighten_outlined),
  _WardrobeCategory('dress', 'Dresses', Icons.woman_outlined),
  _WardrobeCategory('outerwear', 'Outerwear', Icons.ac_unit_outlined),
  _WardrobeCategory('shoes', 'Shoes', Icons.hiking_outlined),
  _WardrobeCategory('accessory', 'Accessories', Icons.shopping_bag_outlined),
];

class _WardrobeCategory {
  const _WardrobeCategory(this.value, this.label, this.icon);
  final String? value;
  final String label;
  final IconData icon;
}

class _WardrobeSlide extends StatelessWidget {
  const _WardrobeSlide({
    required this.item,
    required this.index,
    required this.total,
    required this.onRetry,
    this.onPrevious,
    this.onNext,
  });
  final ClothingItem item;
  final int index;
  final int total;
  final VoidCallback onRetry;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Stack(
      fit: StackFit.expand,
      children: [
        ColoredBox(
          color: colors.surfaceContainerHighest.withValues(alpha: .45),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(48, 28, 48, 22),
          child: InkWell(
            onTap: () => context.push<void>('/clothing/${item.id}'),
            child: Hero(
              tag: 'clothing-${item.id}',
              child: GarmentImage(
                originalPath: item.imagePathOriginal,
                cutoutPath: item.imagePathCutout,
              ),
            ),
          ),
        ),
        Positioned(
          left: 20,
          top: 18,
          child: Text(
            '${(index + 1).toString().padLeft(2, '0')} / ${total.toString().padLeft(2, '0')}',
            style: TextStyle(fontSize: 11, color: colors.onSurfaceVariant),
          ),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: const EdgeInsets.only(left: 12),
            child: IconButton.outlined(
              tooltip: 'Previous item',
              onPressed: onPrevious,
              icon: const Icon(Icons.chevron_left, size: 28),
            ),
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: const EdgeInsets.only(right: 12),
            child: IconButton.outlined(
              tooltip: 'Next item',
              onPressed: onNext,
              icon: const Icon(Icons.chevron_right, size: 28),
            ),
          ),
        ),
        if (const {
          'queued',
          'processing',
          'failed',
        }.contains(item.backgroundRemovalStatus))
          Positioned(
            right: 16,
            bottom: 12,
            child: _BackgroundStatusPill(item: item, onRetry: onRetry),
          ),
      ],
    );
  }
}

class _BackgroundStatusPill extends StatelessWidget {
  const _BackgroundStatusPill({required this.item, required this.onRetry});
  final ClothingItem item;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final failed = item.backgroundRemovalStatus == 'failed';
    final processing = item.backgroundRemovalStatus == 'processing';
    return Material(
      color: failed ? colors.errorContainer : colors.surfaceContainerHighest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(3),
        side: BorderSide(color: colors.outline),
      ),
      child: InkWell(
        onTap: failed ? onRetry : null,
        borderRadius: BorderRadius.circular(3),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (processing)
                const SizedBox.square(
                  dimension: 14,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              else
                Icon(
                  failed ? Icons.refresh : Icons.schedule,
                  size: 16,
                  color: failed ? colors.onErrorContainer : colors.onSurface,
                ),
              const SizedBox(width: 7),
              Text(
                failed
                    ? 'Retry background'
                    : processing
                    ? 'Removing background'
                    : 'Waiting in queue',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: failed ? colors.onErrorContainer : colors.onSurface,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WardrobeThumbnailRail extends StatelessWidget {
  const _WardrobeThumbnailRail({
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
  });
  final List<ClothingItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      height: 74,
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: colors.outline)),
      ),
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final item = items[index];
          final selected = index == selectedIndex;
          return Semantics(
            selected: selected,
            label: item.name,
            child: Tooltip(
              message: item.name,
              child: InkWell(
                onTap: () => onSelected(index),
                child: Container(
                  width: 58,
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerHighest.withValues(alpha: .4),
                    border: Border.all(
                      color: selected ? colors.onSurface : colors.outline,
                    ),
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(5),
                        child: GarmentImage(
                          originalPath:
                              item.thumbnailPath ?? item.imagePathOriginal,
                          cutoutPath: item.imagePathCutout,
                        ),
                      ),
                      if (selected)
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: Container(height: 3, color: _turntableAcid),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _WardrobeItemPanel extends StatelessWidget {
  const _WardrobeItemPanel({
    required this.item,
    required this.repository,
    super.key,
  });

  final ClothingItem item;
  final WardrobeRepository repository;

  @override
  Widget build(BuildContext context) {
    final seasons = repository.decodeListField(item.seasonTags);
    final materials = repository.decodeListField(item.materials);
    final colors = repository.decodeListField(item.primaryColors);
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 2, 4, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(item.name, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 3),
          Text(
            [item.category, item.subCategory]
                .whereType<String>()
                .where((value) => value.isNotEmpty)
                .join('  •  '),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          if ((item.description ?? '').isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              item.description!,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          const SizedBox(height: 12),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            children: [
              if (seasons.isNotEmpty)
                _MetadataChip(Icons.eco_outlined, seasons.join(', ')),
              if (colors.isNotEmpty)
                _MetadataChip(Icons.palette_outlined, colors.join(', ')),
              if (materials.isNotEmpty)
                _MetadataChip(Icons.texture_outlined, materials.join(', ')),
              if (item.availability != 'available')
                _MetadataChip(Icons.info_outline, item.availability),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => context.push<void>('/clothing/${item.id}'),
              icon: const Icon(Icons.open_in_new_outlined),
              label: const Text('Open item'),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetadataChip extends StatelessWidget {
  const _MetadataChip(this.icon, this.label);
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Chip(
    avatar: Icon(
      icon,
      size: 18,
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    ),
    label: Text(label, style: const TextStyle(fontWeight: FontWeight.w400)),
    side: BorderSide(color: Theme.of(context).colorScheme.outline),
    backgroundColor: Theme.of(
      context,
    ).colorScheme.surfaceContainerHighest.withValues(alpha: .45),
  );
}

class _WardrobeFilters extends StatefulWidget {
  const _WardrobeFilters({
    required this.category,
    required this.color,
    required this.season,
    required this.availability,
    required this.includeArchived,
    required this.sort,
  });

  final String? category;
  final String? color;
  final String? season;
  final String? availability;
  final bool includeArchived;
  final ClothingSort sort;

  @override
  State<_WardrobeFilters> createState() => _WardrobeFiltersState();
}

class _WardrobeFiltersState extends State<_WardrobeFilters> {
  late String? _category = widget.category;
  late String? _color = widget.color;
  late String? _season = widget.season;
  late String? _availability = widget.availability;
  late bool _includeArchived = widget.includeArchived;
  late ClothingSort _sort = widget.sort;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Filter wardrobe',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String?>(
              initialValue: _category,
              decoration: const InputDecoration(
                labelText: 'Category',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: null, child: Text('All categories')),
                DropdownMenuItem(value: 'top', child: Text('Tops')),
                DropdownMenuItem(value: 'bottom', child: Text('Bottoms')),
                DropdownMenuItem(value: 'dress', child: Text('Dresses')),
                DropdownMenuItem(value: 'outerwear', child: Text('Outerwear')),
                DropdownMenuItem(value: 'shoes', child: Text('Shoes')),
                DropdownMenuItem(
                  value: 'accessory',
                  child: Text('Accessories'),
                ),
              ],
              onChanged: (value) => setState(() => _category = value),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String?>(
              initialValue: _color,
              decoration: const InputDecoration(
                labelText: 'Color',
                border: OutlineInputBorder(),
              ),
              items: [
                const DropdownMenuItem(value: null, child: Text('Any color')),
                for (final value in [
                  'black',
                  'white',
                  'gray',
                  'navy',
                  'blue',
                  'green',
                  'red',
                  'pink',
                  'brown',
                  'beige',
                  'yellow',
                  'purple',
                ])
                  DropdownMenuItem(value: value, child: Text(value)),
              ],
              onChanged: (value) => setState(() => _color = value),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String?>(
              initialValue: _season,
              decoration: const InputDecoration(
                labelText: 'Season',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: null, child: Text('Any season')),
                DropdownMenuItem(value: 'spring', child: Text('Spring')),
                DropdownMenuItem(value: 'summer', child: Text('Summer')),
                DropdownMenuItem(value: 'fall', child: Text('Fall')),
                DropdownMenuItem(value: 'winter', child: Text('Winter')),
                DropdownMenuItem(
                  value: 'all season',
                  child: Text('All season'),
                ),
              ],
              onChanged: (value) => setState(() => _season = value),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String?>(
              initialValue: _availability,
              decoration: const InputDecoration(
                labelText: 'Availability',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: null, child: Text('Any state')),
                DropdownMenuItem(
                  value: 'available',
                  child: Text('Clean and available'),
                ),
                DropdownMenuItem(value: 'laundry', child: Text('In laundry')),
                DropdownMenuItem(value: 'packed', child: Text('Packed')),
                DropdownMenuItem(value: 'loaned', child: Text('Loaned out')),
                DropdownMenuItem(value: 'repair', child: Text('Needs repair')),
                DropdownMenuItem(value: 'stored', child: Text('Stored away')),
              ],
              onChanged: (value) => setState(() => _availability = value),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<ClothingSort>(
              initialValue: _sort,
              decoration: const InputDecoration(
                labelText: 'Sort',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: ClothingSort.newest,
                  child: Text('Newest'),
                ),
                DropdownMenuItem(
                  value: ClothingSort.oldest,
                  child: Text('Oldest'),
                ),
                DropdownMenuItem(value: ClothingSort.name, child: Text('Name')),
                DropdownMenuItem(
                  value: ClothingSort.category,
                  child: Text('Category'),
                ),
                DropdownMenuItem(
                  value: ClothingSort.recentlyUpdated,
                  child: Text('Recently updated'),
                ),
              ],
              onChanged: (value) => setState(() => _sort = value!),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Include archived items'),
              value: _includeArchived,
              onChanged: (value) => setState(() => _includeArchived = value),
            ),
            Row(
              children: [
                TextButton(
                  onPressed: () =>
                      Navigator.pop(context, const ClothingQuery()),
                  child: const Text('Clear'),
                ),
                const Spacer(),
                FilledButton(
                  onPressed: () => Navigator.pop(
                    context,
                    ClothingQuery(
                      category: _category,
                      color: _color,
                      season: _season,
                      availability: _availability,
                      includeArchived: _includeArchived,
                      sort: _sort,
                    ),
                  ),
                  child: const Text('Apply'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class AddClothingScreen extends ConsumerStatefulWidget {
  const AddClothingScreen({super.key});

  @override
  ConsumerState<AddClothingScreen> createState() => _AddClothingScreenState();
}

class _AddClothingScreenState extends ConsumerState<AddClothingScreen> {
  final _noteController = TextEditingController();
  final _uuid = const Uuid();
  XFile? _image;
  ClothingClassification? _classification;
  bool _classifying = false;
  bool _removeBackground = false;
  bool _saving = false;

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppShell(
      title: 'Add clothing',
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(
                  color: Theme.of(context).colorScheme.outline,
                ),
              ),
              child: _image == null
                  ? const Icon(Icons.add_photo_alternate_outlined, size: 48)
                  : Image.file(File(_image!.path), fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: _saving || _classifying
                      ? null
                      : () => _pickImage(ImageSource.gallery),
                  icon: const Icon(Icons.photo_library_outlined),
                  label: const Text('Gallery'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _saving || _classifying
                      ? null
                      : () => _pickImage(ImageSource.camera),
                  icon: const Icon(Icons.camera_alt_outlined),
                  label: const Text('Camera'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: _image == null || _classifying || _saving
                ? null
                : _classify,
            icon: _classifying
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.auto_awesome_outlined),
            label: Text(
              _classification == null
                  ? 'Classify item'
                  : 'Reclassify with notes',
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _noteController,
            minLines: 3,
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: 'Notes for AI',
              border: OutlineInputBorder(),
            ),
          ),
          if (_classification != null) ...[
            const SizedBox(height: 12),
            _ClassificationPreview(classification: _classification!),
          ],
          const SizedBox(height: 12),
          Card(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: SwitchListTile.adaptive(
              value: _removeBackground,
              onChanged: _saving
                  ? null
                  : (value) => setState(() => _removeBackground = value),
              secondary: const Icon(Icons.content_cut_outlined),
              title: const Text('Remove photo background'),
              subtitle: const Text('Processed on your device after saving.'),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _saving || _classifying || _classification == null
                ? null
                : _save,
            icon: _saving
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.add_outlined),
            label: const Text('Add to wardrobe'),
          ),
        ],
      ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final image = await picker.pickImage(
      source: source,
      maxWidth: 1600,
      maxHeight: 1600,
      imageQuality: 82,
    );
    if (image == null || !mounted) {
      return;
    }
    setState(() {
      _image = image;
      _classification = null;
      _removeBackground = false;
    });
  }

  Future<void> _classify() async {
    setState(() => _classifying = true);
    try {
      final workflow = ref.read(clothingClassificationWorkflowProvider);
      final result = await workflow.classifyImage(
        File(_image!.path),
        note: _noteController.text,
      );
      if (!mounted) {
        return;
      }
      setState(() => _classification = result);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Classification failed: $error')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _classifying = false);
      }
    }
  }

  Future<void> _save() async {
    if (_image == null || _classification == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Choose a photo and classify it before saving.'),
        ),
      );
      return;
    }
    setState(() => _saving = true);
    final imageStore = ref.read(wardrobeImageStoreProvider);
    final repository = ref.read(wardrobeRepositoryProvider);
    final note = _normalizedNote(_noteController.text);
    final removeBackground = _removeBackground;
    String? persistedImagePath;
    String? thumbnailPath;
    try {
      final classification = _classification!;
      final id = _uuid.v4();
      persistedImagePath = await imageStore.importImage(File(_image!.path), id);
      thumbnailPath = await imageStore.createThumbnail(persistedImagePath, id);
      await repository.upsertClothing(
        ClothingDraft(
          id: id,
          name: classification.name,
          category: classification.category,
          subCategory: classification.subCategory,
          description: classification.description,
          userNotes: note,
          imagePathOriginal: persistedImagePath,
          thumbnailPath: thumbnailPath,
          primaryColors: classification.colors,
          styleTags: classification.tags,
          seasonTags: classification.season,
          materials: [
            if (classification.material != null) classification.material!,
          ],
          formality: classification.formality,
          classificationStatus: 'classified',
          backgroundRemovalStatus: removeBackground ? 'queued' : 'notRequested',
        ),
      );
      if (mounted) {
        context.go('/');
      }
    } catch (error) {
      for (final path in [persistedImagePath, thumbnailPath]) {
        try {
          await imageStore.deleteImage(path);
        } on FileSystemException {
          // Preserve the database error below if cleanup also fails.
        }
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not save clothing: $error')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }
}

class ClothingDetailScreen extends ConsumerStatefulWidget {
  const ClothingDetailScreen({required this.id, super.key});

  final String id;

  @override
  ConsumerState<ClothingDetailScreen> createState() =>
      _ClothingDetailScreenState();
}

class _ClothingDetailScreenState extends ConsumerState<ClothingDetailScreen> {
  final _noteController = TextEditingController();
  bool _loadedNotes = false;
  bool _savingNotes = false;
  bool _reclassifying = false;
  bool _removingBackground = false;
  bool _showOriginal = false;
  late Future<ClothingItem?> _itemFuture;

  @override
  void initState() {
    super.initState();
    _itemFuture = _loadItem();
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppShell(
      title: 'Clothing',
      child: FutureBuilder<ClothingItem?>(
        future: _itemFuture,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return _ErrorState(
              message: 'Could not load this item: ${snapshot.error}',
              onRetry: () => setState(() => _itemFuture = _loadItem()),
            );
          }
          final item = snapshot.data;
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (item == null) {
            return const _EmptyState(
              icon: Icons.search_off_outlined,
              title: 'Item not found',
              body: 'This clothing item is no longer in the wardrobe.',
            );
          }
          if (!_loadedNotes) {
            _noteController.text = item.userNotes ?? '';
            _loadedNotes = true;
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              AspectRatio(
                aspectRatio: 1,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: GarmentImage(
                      originalPath: item.imagePathOriginal,
                      cutoutPath: _showOriginal ? null : item.imagePathCutout,
                    ),
                  ),
                ),
              ),
              if (item.imagePathCutout != null)
                TextButton(
                  onPressed: () =>
                      setState(() => _showOriginal = !_showOriginal),
                  child: Text(_showOriginal ? 'Show cutout' : 'Show original'),
                ),
              OutlinedButton.icon(
                onPressed: _removingBackground
                    ? null
                    : () => _removeItemBackground(item),
                icon: _removingBackground
                    ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.content_cut),
                label: Text(
                  _removingBackground
                      ? 'Removing background'
                      : item.imagePathCutout == null
                      ? 'Remove background'
                      : 'Redo cutout',
                ),
              ),
              if (item.backgroundRemovalError != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    item.backgroundRemovalError!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
              const SizedBox(height: 16),
              _ItemMetadata(item: item),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton.tonalIcon(
                  onPressed: () => _editItem(item),
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('Edit details'),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: item.availability,
                decoration: const InputDecoration(
                  labelText: 'Availability',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'available',
                    child: Text('Clean and available'),
                  ),
                  DropdownMenuItem(value: 'laundry', child: Text('In laundry')),
                  DropdownMenuItem(value: 'packed', child: Text('Packed')),
                  DropdownMenuItem(value: 'loaned', child: Text('Loaned out')),
                  DropdownMenuItem(
                    value: 'repair',
                    child: Text('Needs repair'),
                  ),
                  DropdownMenuItem(value: 'stored', child: Text('Stored away')),
                ],
                onChanged: (value) {
                  if (value != null) _setAvailability(value);
                },
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () => _markWorn(item),
                icon: const Icon(Icons.event_available_outlined),
                label: const Text('Mark as worn today'),
              ),
              TextField(
                controller: _noteController,
                minLines: 3,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Notes for AI',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: _reclassifying || _savingNotes
                    ? null
                    : () => _reclassify(item),
                icon: _reclassifying
                    ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.auto_awesome_outlined),
                label: const Text('Reclassify item'),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: _savingNotes || _reclassifying ? null : _saveNotes,
                icon: _savingNotes
                    ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.notes_outlined),
                label: const Text('Save notes'),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: _reclassifying || _savingNotes
                    ? null
                    : () => _archiveItem(item),
                icon: Icon(
                  item.archivedAt == null
                      ? Icons.archive_outlined
                      : Icons.unarchive_outlined,
                ),
                label: Text(
                  item.archivedAt == null
                      ? 'Archive item'
                      : 'Restore to wardrobe',
                ),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: _reclassifying || _savingNotes
                    ? null
                    : () => _deleteItem(item),
                icon: const Icon(Icons.delete_outline),
                label: const Text('Delete item'),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _removeItemBackground(ClothingItem item) async {
    setState(() => _removingBackground = true);
    try {
      await ref.read(backgroundRemovalQueueProvider).retryNow(item.id);
    } finally {
      if (mounted) {
        setState(() {
          _removingBackground = false;
          _showOriginal = false;
        });
        _reload();
      }
    }
  }

  Future<ClothingItem?> _loadItem() {
    return ref.read(wardrobeRepositoryProvider).getClothing(widget.id);
  }

  Future<void> _editItem(ClothingItem item) async {
    final changed = await context.push<bool>('/clothing/${item.id}/edit');
    if (changed == true) {
      _reload();
    }
  }

  Future<void> _setAvailability(String value) async {
    await ref
        .read(wardrobeRepositoryProvider)
        .setClothingAvailability(widget.id, value);
    _reload();
  }

  Future<void> _markWorn(ClothingItem item) async {
    await ref
        .read(wardrobeRepositoryProvider)
        .recordClothingWear(id: const Uuid().v4(), clothingId: item.id);
    ref.invalidate(wearEventsProvider);
    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Wear recorded.')));
    }
  }

  Future<void> _archiveItem(ClothingItem item) async {
    await ref
        .read(wardrobeRepositoryProvider)
        .setClothingArchived(item.id, item.archivedAt == null);
    if (mounted) context.go('/');
  }

  void _reload() {
    ref.invalidate(clothingItemsProvider);
    if (mounted) {
      setState(() {
        _loadedNotes = false;
        _itemFuture = _loadItem();
      });
    }
  }

  Future<void> _saveNotes() async {
    setState(() => _savingNotes = true);
    try {
      await ref
          .read(wardrobeRepositoryProvider)
          .updateClothingNotes(
            widget.id,
            _normalizedNote(_noteController.text),
          );
      ref.invalidate(clothingItemsProvider);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Notes saved.')));
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Could not save notes: $error')));
      }
    } finally {
      if (mounted) {
        setState(() => _savingNotes = false);
      }
    }
  }

  Future<void> _reclassify(ClothingItem item) async {
    setState(() => _reclassifying = true);
    try {
      final workflow = ref.read(clothingClassificationWorkflowProvider);
      final classification = await workflow.classifyImage(
        File(item.imagePathOriginal),
        note: _noteController.text,
      );
      if (!mounted) return;
      await ref
          .read(wardrobeRepositoryProvider)
          .upsertClothing(
            ClothingDraft(
              id: item.id,
              createdAt: item.createdAt,
              updatedAt: DateTime.now(),
              name: classification.name,
              category: classification.category,
              subCategory: classification.subCategory,
              description: classification.description,
              userNotes: _normalizedNote(_noteController.text),
              imagePathOriginal: item.imagePathOriginal,
              imagePathCutout: item.imagePathCutout,
              thumbnailPath: item.thumbnailPath,
              primaryColors: classification.colors,
              secondaryColors: ref
                  .read(wardrobeRepositoryProvider)
                  .decodeListField(item.secondaryColors),
              styleTags: classification.tags,
              seasonTags: classification.season,
              occasionTags: ref
                  .read(wardrobeRepositoryProvider)
                  .decodeListField(item.occasionTags),
              warmthLevel: item.warmthLevel,
              materials: classification.material == null
                  ? ref
                        .read(wardrobeRepositoryProvider)
                        .decodeListField(item.materials)
                  : [classification.material!],
              formality: classification.formality,
              fit: item.fit,
              pattern: item.pattern,
              classificationStatus: 'classified',
              backgroundRemovalStatus: item.backgroundRemovalStatus,
              backgroundRemovalError: item.backgroundRemovalError,
              backgroundRemovalAttempts: item.backgroundRemovalAttempts,
              availability: item.availability,
              archivedAt: item.archivedAt,
            ),
          );
      ref.invalidate(clothingItemsProvider);
      if (mounted) {
        setState(() {
          _loadedNotes = false;
          _itemFuture = _loadItem();
        });
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Item reclassified.')));
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Reclassification failed: $error')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _reclassifying = false);
      }
    }
  }

  Future<void> _deleteItem(ClothingItem item) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete clothing?'),
        content: Text('Delete "${item.name}" from your wardrobe?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) {
      return;
    }

    try {
      await ref.read(wardrobeRepositoryProvider).deleteClothing(item.id);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not delete clothing: $error')),
        );
      }
      return;
    }

    final imageStore = ref.read(wardrobeImageStoreProvider);
    for (final path in {
      item.imagePathOriginal,
      item.imagePathCutout,
      item.thumbnailPath,
    }) {
      try {
        await imageStore.deleteImage(path);
      } on FileSystemException {
        // The database row is already gone. A stale image is harmless.
      }
    }
    if (mounted) {
      context.go('/');
    }
  }
}

class EditClothingScreen extends ConsumerStatefulWidget {
  const EditClothingScreen({required this.id, super.key});

  final String id;

  @override
  ConsumerState<EditClothingScreen> createState() => _EditClothingScreenState();
}

class _EditClothingScreenState extends ConsumerState<EditClothingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _subCategory = TextEditingController();
  final _description = TextEditingController();
  final _notes = TextEditingController();
  final _colors = TextEditingController();
  final _secondaryColors = TextEditingController();
  final _styles = TextEditingController();
  final _seasons = TextEditingController();
  final _occasions = TextEditingController();
  final _materials = TextEditingController();
  final _fit = TextEditingController();
  final _pattern = TextEditingController();
  ClothingItem? _item;
  String _category = 'top';
  double _formality = 3;
  double _warmth = 3;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    for (final controller in [
      _name,
      _subCategory,
      _description,
      _notes,
      _colors,
      _secondaryColors,
      _styles,
      _seasons,
      _occasions,
      _materials,
      _fit,
      _pattern,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_item == null) {
      return const AppShell(
        title: 'Edit clothing',
        child: Center(child: CircularProgressIndicator()),
      );
    }
    return AppShell(
      title: 'Edit clothing',
      child: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _requiredField(_name, 'Name'),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _category,
              decoration: const InputDecoration(
                labelText: 'Category',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 'top', child: Text('Top')),
                DropdownMenuItem(value: 'bottom', child: Text('Bottom')),
                DropdownMenuItem(value: 'dress', child: Text('Dress')),
                DropdownMenuItem(value: 'outerwear', child: Text('Outerwear')),
                DropdownMenuItem(value: 'shoes', child: Text('Shoes')),
                DropdownMenuItem(value: 'accessory', child: Text('Accessory')),
                DropdownMenuItem(value: 'other', child: Text('Other')),
              ],
              onChanged: (value) => setState(() => _category = value!),
            ),
            const SizedBox(height: 12),
            _field(_subCategory, 'Subcategory'),
            const SizedBox(height: 12),
            _field(_description, 'Description', maxLines: 3),
            const SizedBox(height: 12),
            _field(_notes, 'Personal notes', maxLines: 3),
            const SizedBox(height: 12),
            _field(_colors, 'Primary colors, comma separated'),
            const SizedBox(height: 12),
            _field(_secondaryColors, 'Secondary colors, comma separated'),
            const SizedBox(height: 12),
            _field(_styles, 'Style tags, comma separated'),
            const SizedBox(height: 12),
            _field(_seasons, 'Season tags, comma separated'),
            const SizedBox(height: 12),
            _field(_occasions, 'Occasions, comma separated'),
            const SizedBox(height: 12),
            _field(_materials, 'Materials, comma separated'),
            const SizedBox(height: 12),
            _field(_fit, 'Fit'),
            const SizedBox(height: 12),
            _field(_pattern, 'Pattern'),
            const SizedBox(height: 12),
            Text('Formality: ${_formality.round()} of 5'),
            Slider(
              min: 1,
              max: 5,
              divisions: 4,
              value: _formality,
              onChanged: (value) => setState(() => _formality = value),
            ),
            Text('Warmth: ${_warmth.round()} of 5'),
            Slider(
              min: 1,
              max: 5,
              divisions: 4,
              value: _warmth,
              onChanged: (value) => setState(() => _warmth = value),
            ),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: _saving ? null : _save,
              icon: _saving
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save_outlined),
              label: const Text('Save changes'),
            ),
          ],
        ),
      ),
    );
  }

  TextFormField _requiredField(TextEditingController controller, String label) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      validator: (value) =>
          value == null || value.trim().isEmpty ? '$label is required.' : null,
    );
  }

  TextField _field(
    TextEditingController controller,
    String label, {
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    );
  }

  Future<void> _load() async {
    final item = await ref
        .read(wardrobeRepositoryProvider)
        .getClothing(widget.id);
    if (item == null || !mounted) return;
    final repository = ref.read(wardrobeRepositoryProvider);
    String list(String value) => repository.decodeListField(value).join(', ');
    setState(() {
      _item = item;
      _name.text = item.name;
      _category = canonicalClothingCategory(item.category);
      _subCategory.text = item.subCategory ?? '';
      _description.text = item.description ?? '';
      _notes.text = item.userNotes ?? '';
      _colors.text = list(item.primaryColors);
      _secondaryColors.text = list(item.secondaryColors);
      _styles.text = list(item.styleTags);
      _seasons.text = list(item.seasonTags);
      _occasions.text = list(item.occasionTags);
      _materials.text = list(item.materials);
      _fit.text = item.fit ?? '';
      _pattern.text = item.pattern ?? '';
      _formality = (item.formality ?? 3).clamp(1, 5).toDouble();
      _warmth = (item.warmthLevel ?? 3).clamp(1, 5).toDouble();
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final item = _item!;
    try {
      await ref
          .read(wardrobeRepositoryProvider)
          .upsertClothing(
            ClothingDraft(
              id: item.id,
              createdAt: item.createdAt,
              updatedAt: DateTime.now(),
              name: _name.text.trim(),
              category: _category,
              subCategory: _normalizedNote(_subCategory.text),
              description: _normalizedNote(_description.text),
              userNotes: _normalizedNote(_notes.text),
              primaryColors: _parseCsv(_colors.text),
              secondaryColors: _parseCsv(_secondaryColors.text),
              styleTags: _parseCsv(_styles.text),
              seasonTags: _parseCsv(_seasons.text),
              occasionTags: _parseCsv(_occasions.text),
              materials: _parseCsv(_materials.text),
              fit: _normalizedNote(_fit.text),
              pattern: _normalizedNote(_pattern.text),
              warmthLevel: _warmth.round(),
              formality: _formality.round(),
              imagePathOriginal: item.imagePathOriginal,
              imagePathCutout: item.imagePathCutout,
              thumbnailPath: item.thumbnailPath,
              classificationStatus: item.classificationStatus,
              classificationError: item.classificationError,
              backgroundRemovalStatus: item.backgroundRemovalStatus,
              backgroundRemovalError: item.backgroundRemovalError,
              backgroundRemovalAttempts: item.backgroundRemovalAttempts,
              availability: item.availability,
              archivedAt: item.archivedAt,
            ),
          );
      ref.invalidate(clothingItemsProvider);
      if (mounted) {
        if (context.canPop()) {
          context.pop(true);
        } else {
          context.go('/clothing/${item.id}');
        }
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not save changes: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }
}

class _ClassificationPreview extends StatelessWidget {
  const _ClassificationPreview({required this.classification});

  final ClothingClassification classification;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              classification.name,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(classification.category),
            if (classification.description.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(classification.description),
            ],
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final color in classification.colors)
                  Chip(label: Text(color)),
                for (final tag in classification.tags) Chip(label: Text(tag)),
                for (final season in classification.season)
                  Chip(label: Text(season)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ItemMetadata extends StatelessWidget {
  const _ItemMetadata({required this.item});

  final ClothingItem item;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item.name, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(item.category),
            if (item.description != null && item.description!.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(item.description!),
            ],
          ],
        ),
      ),
    );
  }
}

String? _normalizedNote(String value) {
  final trimmed = value.trim();
  return trimmed.isEmpty ? null : trimmed;
}

List<String> _parseCsv(String value) {
  final seen = <String>{};
  return value
      .split(',')
      .map((part) => part.trim().toLowerCase())
      .where((part) => part.isNotEmpty && seen.add(part))
      .toList(growable: false);
}

String _dateLabel(DateTime date) =>
    '${date.day.toString().padLeft(2, '0')}/'
    '${date.month.toString().padLeft(2, '0')}/${date.year}';

String _formatBytes(int bytes) {
  if (bytes < 1024) return '$bytes B';
  final kib = bytes / 1024;
  if (kib < 1024) return '${kib.toStringAsFixed(1)} KB';
  return '${(kib / 1024).toStringAsFixed(1)} MB';
}

Future<bool> _confirm(
  BuildContext context, {
  required String title,
  required String body,
}) async {
  return await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(title),
          content: Text(body),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Continue'),
            ),
          ],
        ),
      ) ??
      false;
}

Future<String?> _passphraseDialog(
  BuildContext context, {
  required String title,
  required String action,
}) async {
  final controller = TextEditingController();
  final value = await showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: TextField(
        controller: controller,
        obscureText: true,
        autofocus: true,
        decoration: const InputDecoration(
          labelText: 'Passphrase',
          helperText: 'Use at least 8 characters. Keep it safe.',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, controller.text),
          child: Text(action),
        ),
      ],
    ),
  );
  controller.dispose();
  return value;
}

Future<List<String>?> _feedbackReasons(BuildContext context) async {
  final selected = <String>{};
  return showDialog<List<String>>(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setState) => AlertDialog(
        title: const Text('What missed the mark?'),
        content: Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final reason in const [
              'wrong style',
              'wrong weather',
              'color mismatch',
              'too formal',
              'too casual',
              'repeats too much',
            ])
              FilterChip(
                label: Text(reason),
                selected: selected.contains(reason),
                onSelected: (_) => setState(() {
                  selected.contains(reason)
                      ? selected.remove(reason)
                      : selected.add(reason);
                }),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, selected.toList()),
            child: const Text('Save feedback'),
          ),
        ],
      ),
    ),
  );
}

class OutfitBuilderScreen extends ConsumerStatefulWidget {
  const OutfitBuilderScreen({super.key});

  @override
  ConsumerState<OutfitBuilderScreen> createState() =>
      _OutfitBuilderScreenState();
}

class _OutfitBuilderScreenState extends ConsumerState<OutfitBuilderScreen> {
  final _noteController = TextEditingController();
  final _selectedStyles = <String>{};
  final _selectedOccasions = <String>{};
  final _selectedSeasons = <String>{};
  final _selectedColorMoods = <String>{};
  final _pinnedItemIds = <String>{};
  List<OutfitSuggestion> _suggestions = const [];
  Map<OutfitSuggestion, List<ClothingItem>> _suggestionItems = const {};
  int _selectedSuggestionIndex = 0;
  int _quarterTurns = 0;
  bool _loading = false;
  bool _hasGenerated = false;

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: AppShell(
        title: 'Outfits',
        child: Column(
          children: [
            const TabBar(
              isScrollable: true,
              tabs: [
                Tab(text: 'Turntable'),
                Tab(text: 'Saved'),
                Tab(text: 'Planner'),
                Tab(text: 'Packing'),
                Tab(text: 'Insights'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _generateView(),
                  const SavedOutfitsView(),
                  const OutfitPlannerView(),
                  const PackingListsView(),
                  const WardrobeInsightsView(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _generateView() {
    final suggestion = _selectedSuggestion;
    return ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        children: [
          _TurntableHeader(brief: _briefLabel, onEditBrief: _showBriefEditor),
          const SizedBox(height: 14),
          if (_loading) ...[
            LinearProgressIndicator(
              color: Theme.of(context).colorScheme.primary,
              backgroundColor: Theme.of(
                context,
              ).colorScheme.surfaceContainerHighest,
            ),
            const SizedBox(height: 10),
          ],
          if (suggestion == null)
            PaperTurntableBoard(
              items: const [],
              pinnedItemIds: _pinnedItemIds,
              quarterTurns: _quarterTurns,
              loading: _loading,
            )
          else
            PaperTurntableBoard(
              items: _suggestionItems[suggestion] ?? const [],
              pinnedItemIds: _pinnedItemIds,
              quarterTurns: _quarterTurns,
              loading: _loading,
              title: suggestion.title,
              onTogglePin: _togglePin,
            ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                    backgroundColor: _turntableAcid,
                    foregroundColor: _turntableInk,
                    disabledBackgroundColor: Theme.of(
                      context,
                    ).colorScheme.surfaceContainerHighest,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(4)),
                      side: BorderSide(color: _turntableInk, width: 1.5),
                    ),
                  ),
                  onPressed: _loading ? null : _generate,
                  icon: _loading
                      ? const SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.rotate_right),
                  label: Text(
                    _hasGenerated ? 'Turn another quarter' : 'Outfit brief',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      letterSpacing: .4,
                    ),
                  ),
                ),
              ),
              if (_pinnedItemIds.isNotEmpty) ...[
                const SizedBox(width: 8),
                IconButton.outlined(
                  tooltip: 'Clear all pins',
                  onPressed: () => setState(_pinnedItemIds.clear),
                  icon: const Icon(Icons.push_pin_outlined),
                ),
              ],
            ],
          ),
          const SizedBox(height: 10),
          Text(
            _pinnedItemIds.isEmpty
                ? 'Tap a garment to pin it before the next turn.'
                : '${_pinnedItemIds.length} ${_pinnedItemIds.length == 1 ? 'piece' : 'pieces'} pinned for the next turn.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: .72),
            ),
          ),
          if (_suggestions.length > 1) ...[
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (var index = 0; index < _suggestions.length; index++) ...[
                    ChoiceChip(
                      label: Text(_suggestions[index].title),
                      selected: index == _selectedSuggestionIndex,
                      onSelected: (_) => setState(() {
                        _selectedSuggestionIndex = index;
                      }),
                    ),
                    if (index < _suggestions.length - 1)
                      const SizedBox(width: 8),
                  ],
                ],
              ),
            ),
          ],
          if (_hasGenerated && _suggestions.isEmpty) ...[
            const SizedBox(height: 20),
            const Text(
              'No look matched this brief and the clothing currently available.',
              textAlign: TextAlign.center,
            ),
          ],
          if (suggestion != null) ...[
            const SizedBox(height: 18),
            OutfitSuggestionCard(
              key: ValueKey(suggestion),
              suggestion: suggestion,
              requestedStyle: _selectedStyles.join(', '),
              userNote: _normalizedNote(_noteController.text),
              showBoard: false,
            ),
          ],
        ],
      ),
    );
  }

  OutfitSuggestion? get _selectedSuggestion {
    if (_suggestions.isEmpty) return null;
    final index = _selectedSuggestionIndex.clamp(0, _suggestions.length - 1);
    return _suggestions[index];
  }

  String get _briefLabel {
    final parts = [
      ..._selectedStyles,
      ..._selectedOccasions,
      ..._selectedSeasons,
      ..._selectedColorMoods,
    ];
    final note = _noteController.text.trim();
    if (note.isNotEmpty) parts.add(note);
    return parts.isEmpty ? 'Anything goes' : parts.join(' · ');
  }

  void _toggle(Set<String> selected, String value) {
    setState(() {
      selected.contains(value) ? selected.remove(value) : selected.add(value);
    });
  }

  void _togglePin(String itemId) {
    setState(() {
      _pinnedItemIds.contains(itemId)
          ? _pinnedItemIds.remove(itemId)
          : _pinnedItemIds.add(itemId);
    });
  }

  Future<void> _showBriefEditor() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) {
          void toggle(Set<String> selected, String value) {
            _toggle(selected, value);
            setSheetState(() {});
          }

          return FractionallySizedBox(
            heightFactor: .9,
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                12,
                20,
                20 + MediaQuery.viewInsetsOf(context).bottom,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 42,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.outlineVariant,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Set the brief',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                      IconButton(
                        tooltip: 'Close brief',
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Pick as much or as little as you want.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 18),
                  Expanded(
                    child: ListView(
                      children: [
                        _ChipGroup(
                          label: 'Style',
                          values: const [
                            'minimal',
                            'workwear',
                            'formal',
                            'casual',
                            'quiet luxury',
                          ],
                          selected: _selectedStyles,
                          onChanged: (value) => toggle(_selectedStyles, value),
                        ),
                        _ChipGroup(
                          label: 'Occasion',
                          values: const [
                            'office',
                            'date',
                            'travel',
                            'weekend',
                            'event',
                          ],
                          selected: _selectedOccasions,
                          onChanged: (value) =>
                              toggle(_selectedOccasions, value),
                        ),
                        _ChipGroup(
                          label: 'Season',
                          values: const [
                            'hot',
                            'mild',
                            'cold',
                            'rain',
                            'winter',
                          ],
                          selected: _selectedSeasons,
                          onChanged: (value) => toggle(_selectedSeasons, value),
                        ),
                        _ChipGroup(
                          label: 'Color mood',
                          values: const [
                            'neutral',
                            'dark',
                            'light',
                            'contrast',
                            'soft',
                          ],
                          selected: _selectedColorMoods,
                          onChanged: (value) =>
                              toggle(_selectedColorMoods, value),
                        ),
                        TextField(
                          controller: _noteController,
                          maxLength: 120,
                          maxLines: 3,
                          decoration: const InputDecoration(
                            labelText: 'One more thought',
                            hintText: 'Office, but a little strange',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Use this brief'),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
    if (mounted) setState(() {});
  }

  Future<void> _generate() async {
    setState(() => _loading = true);
    try {
      final workflow = ref.read(outfitGenerationWorkflowProvider);
      final suggestions = await workflow.generate(
        styleChips: _selectedStyles.toList(),
        occasionChips: _selectedOccasions.toList(),
        seasonChips: _selectedSeasons.toList(),
        colorMoodChips: _selectedColorMoods.toList(),
        note: _noteController.text.trim(),
        pinnedItemIds: _pinnedItemIds.toList(),
      );
      final repository = ref.read(wardrobeRepositoryProvider);
      final itemLists = await Future.wait(
        suggestions.map(
          (suggestion) => repository.getClothingDetails(suggestion.itemIds),
        ),
      );
      if (mounted) {
        setState(() {
          _suggestions = suggestions;
          _suggestionItems = Map.fromIterables(suggestions, itemLists);
          _selectedSuggestionIndex = 0;
          _quarterTurns++;
          _hasGenerated = true;
        });
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Outfit generation failed: $error')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }
}

class _TurntableHeader extends StatelessWidget {
  const _TurntableHeader({required this.brief, required this.onEditBrief});

  final String brief;
  final VoidCallback onEditBrief;

  @override
  Widget build(BuildContext context) {
    final outline = Theme.of(context).colorScheme.outline;
    final ink = Theme.of(context).colorScheme.onSurface;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: outline),
          bottom: BorderSide(color: outline),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Outfit brief',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: ink,
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.w700,
                      letterSpacing: -1,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    brief,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: ink,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ),
            TextButton.icon(
              onPressed: onEditBrief,
              icon: const Icon(Icons.tune, size: 18),
              label: const Text('Edit brief'),
              style: TextButton.styleFrom(foregroundColor: ink),
            ),
          ],
        ),
      ),
    );
  }
}

class PaperTurntableBoard extends StatelessWidget {
  const PaperTurntableBoard({
    required this.items,
    required this.pinnedItemIds,
    this.onTogglePin,
    this.imageBuilder,
    this.quarterTurns = 0,
    this.loading = false,
    this.title,
    super.key,
  });

  final List<ClothingItem> items;
  final Set<String> pinnedItemIds;
  final ValueChanged<String>? onTogglePin;
  final Widget Function(String imagePath)? imageBuilder;
  final int quarterTurns;
  final bool loading;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    if (items.isNotEmpty && textScale > 1.3) {
      return _linearBoard(context);
    }
    return Semantics(
      container: true,
      label: 'Outfit board',
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          border: Border.all(color: Theme.of(context).colorScheme.outline),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Column(
          children: [
            AspectRatio(
              aspectRatio: .94,
              child: LayoutBuilder(
                builder: (context, constraints) => _dial(
                  context,
                  Size(constraints.maxWidth, constraints.maxHeight),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dial(BuildContext context, Size size) {
    final shownItems = items.take(6).toList(growable: false);
    final count = shownItems.isEmpty ? 4 : shownItems.length;
    final cardWidth = (size.width * (count > 4 ? .22 : .25)).clamp(70, 92);
    final cardHeight = cardWidth * 1.22;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) * .34;
    final turnAngle = quarterTurns * math.pi / 2;
    const placeholders = [
      ('Layer', Icons.checkroom_outlined),
      ('Top', Icons.dry_cleaning_outlined),
      ('Bottom', Icons.view_agenda_outlined),
      ('Shoes', Icons.ice_skating_outlined),
    ];

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned.fill(
          child: AnimatedRotation(
            turns: quarterTurns * .25,
            duration: const Duration(milliseconds: 650),
            curve: Curves.easeOutBack,
            child: CustomPaint(
              painter: _PaperTurntableDialPainter(
                Theme.of(context).colorScheme.outline,
              ),
            ),
          ),
        ),
        Positioned(
          left: center.dx - 49,
          top: center.dy - 49,
          width: 98,
          height: 98,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              shape: BoxShape.circle,
              border: Border.all(color: Theme.of(context).colorScheme.outline),
              boxShadow: const [
                BoxShadow(color: Color(0x33231B15), offset: Offset(3, 4)),
              ],
            ),
            child: Center(
              child: Icon(
                Icons.checkroom_outlined,
                color: Theme.of(context).colorScheme.onSurface,
                size: 30,
              ),
            ),
          ),
        ),
        for (var index = 0; index < count; index++)
          _positionedCard(
            context,
            index: index,
            count: count,
            center: center,
            radius: radius,
            turnAngle: turnAngle,
            cardWidth: cardWidth.toDouble(),
            cardHeight: cardHeight.toDouble(),
            item: shownItems.isEmpty ? null : shownItems[index],
            placeholder: placeholders[index % placeholders.length],
          ),
        if (loading)
          Positioned.fill(
            child: IgnorePointer(
              child: ColoredBox(
                color: Theme.of(
                  context,
                ).colorScheme.surfaceContainerHighest.withValues(alpha: .34),
                child: Center(
                  child: CircularProgressIndicator(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
            ),
          ),
        if (title != null && title!.isNotEmpty)
          Positioned(
            left: 12,
            right: 12,
            bottom: 4,
            child: Text(
              title!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurface,
                fontFamily: 'Roboto',
                fontSize: 13,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
      ],
    );
  }

  Widget _positionedCard(
    BuildContext context, {
    required int index,
    required int count,
    required Offset center,
    required double radius,
    required double turnAngle,
    required double cardWidth,
    required double cardHeight,
    required ClothingItem? item,
    required (String, IconData) placeholder,
  }) {
    final angle = -math.pi / 2 + (2 * math.pi * index / count) + turnAngle;
    final rawLeft = center.dx + math.cos(angle) * radius - cardWidth / 2;
    final rawTop = center.dy + math.sin(angle) * radius * .78 - cardHeight / 2;
    final left = rawLeft.clamp(4, center.dx * 2 - cardWidth - 4);
    final top = rawTop.clamp(4, center.dy * 2 - cardHeight - 24);

    return AnimatedPositioned(
      key: ValueKey(item?.id ?? 'placeholder-$index'),
      duration: const Duration(milliseconds: 650),
      curve: Curves.easeOutBack,
      left: left.toDouble(),
      top: top.toDouble(),
      width: cardWidth,
      height: cardHeight,
      child: Transform.rotate(
        angle: 0,
        child: item == null
            ? _TurntablePlaceholderCard(
                label: placeholder.$1,
                icon: placeholder.$2,
              )
            : _TurntableGarmentCard(
                item: item,
                pinned: pinnedItemIds.contains(item.id),
                onTogglePin: onTogglePin,
                imageBuilder: imageBuilder,
              ),
      ),
    );
  }

  Widget _linearBoard(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        border: Border.all(color: Theme.of(context).colorScheme.outline),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title ?? 'Turntable outfit',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            for (final item in items)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(item.name),
                subtitle: Text(item.category),
                trailing: IconButton(
                  tooltip: pinnedItemIds.contains(item.id)
                      ? 'Unpin ${item.name}'
                      : 'Pin ${item.name}',
                  onPressed: onTogglePin == null
                      ? null
                      : () => onTogglePin!(item.id),
                  icon: Icon(
                    pinnedItemIds.contains(item.id)
                        ? Icons.push_pin
                        : Icons.push_pin_outlined,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _PaperTurntableDialPainter extends CustomPainter {
  const _PaperTurntableDialPainter(this.ink);
  final Color ink;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) * .43;
    final paint = Paint()
      ..color = ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3;
    canvas.drawCircle(center, radius, paint);
    paint
      ..strokeWidth = 1
      ..color = ink.withValues(alpha: .55);
    canvas.drawCircle(center, radius * .7, paint);
    paint.color = ink.withValues(alpha: .28);
    canvas.drawCircle(center, radius * .39, paint);
    for (var index = 0; index < 16; index++) {
      final angle = index * math.pi / 8;
      final outer = center + Offset(math.cos(angle), math.sin(angle)) * radius;
      final inner =
          center + Offset(math.cos(angle), math.sin(angle)) * (radius - 7);
      canvas.drawLine(inner, outer, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _PaperTurntableDialPainter oldDelegate) =>
      oldDelegate.ink != ink;
}

class _TurntablePlaceholderCard extends StatelessWidget {
  const _TurntablePlaceholderCard({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border.all(color: Theme.of(context).colorScheme.onSurface),
        boxShadow: const [
          BoxShadow(color: Color(0x33231B15), offset: Offset(4, 5)),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(7),
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Icon(
                  icon,
                  size: 31,
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: .38),
                ),
              ),
            ),
            Text(
              label,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurface,
                fontSize: 8,
                fontWeight: FontWeight.w600,
                letterSpacing: .8,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TurntableGarmentCard extends StatelessWidget {
  const _TurntableGarmentCard({
    required this.item,
    required this.pinned,
    required this.onTogglePin,
    this.imageBuilder,
  });

  final ClothingItem item;
  final bool pinned;
  final ValueChanged<String>? onTogglePin;
  final Widget Function(String imagePath)? imageBuilder;

  @override
  Widget build(BuildContext context) {
    final imagePath =
        item.imagePathCutout ?? item.thumbnailPath ?? item.imagePathOriginal;
    final action = pinned ? 'Unpin ${item.name}' : 'Pin ${item.name}';
    return Semantics(
      button: onTogglePin != null,
      label: action,
      child: Tooltip(
        message: action,
        child: Material(
          color: Theme.of(context).colorScheme.surface,
          shape: RoundedRectangleBorder(
            side: BorderSide(color: Theme.of(context).colorScheme.onSurface),
          ),
          elevation: 5,
          shadowColor: const Color(0x66231B15),
          child: InkWell(
            onTap: onTogglePin == null ? null : () => onTogglePin!(item.id),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(6, 10, 6, 5),
                  child: Column(
                    children: [
                      Expanded(
                        child: SizedBox.expand(
                          child:
                              imageBuilder?.call(imagePath) ??
                              Image.file(
                                File(imagePath),
                                fit: BoxFit.contain,
                                errorBuilder: (_, __, ___) => Icon(
                                  Icons.checkroom_outlined,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurface,
                                ),
                              ),
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        item.name.toUpperCase(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface,
                          fontSize: 7,
                          fontWeight: FontWeight.w600,
                          letterSpacing: .35,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: -7,
                  child: Center(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: pinned
                            ? _turntableAcid
                            : Theme.of(
                                context,
                              ).colorScheme.surfaceContainerHighest,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      child: SizedBox.square(
                        dimension: 15,
                        child: Icon(
                          pinned ? Icons.push_pin : Icons.add,
                          size: 9,
                          color: pinned
                              ? _turntableInk
                              : Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class OutfitSuggestionCard extends ConsumerStatefulWidget {
  const OutfitSuggestionCard({
    required this.suggestion,
    this.requestedStyle,
    this.userNote,
    this.showBoard = true,
    super.key,
  });

  final OutfitSuggestion suggestion;
  final String? requestedStyle;
  final String? userNote;
  final bool showBoard;

  @override
  ConsumerState<OutfitSuggestionCard> createState() =>
      _OutfitSuggestionCardState();
}

class _OutfitSuggestionCardState extends ConsumerState<OutfitSuggestionCard> {
  bool _saved = false;
  int? _rating;

  @override
  Widget build(BuildContext context) {
    final suggestion = widget.suggestion;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              suggestion.title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 6),
            Text(suggestion.rationale),
            if (suggestion.warnings.isNotEmpty) ...[
              const SizedBox(height: 8),
              for (final warning in suggestion.warnings)
                Text(
                  warning,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.error,
                  ),
                ),
            ],
            if (widget.showBoard) ...[
              const SizedBox(height: 10),
              FutureBuilder<List<ClothingItem>>(
                future: ref
                    .read(wardrobeRepositoryProvider)
                    .getClothingDetails(suggestion.itemIds),
                builder: (context, snapshot) {
                  final items = snapshot.data ?? const [];
                  return OutfitBoard(items: items);
                },
              ),
            ],
            const SizedBox(height: 8),
            Row(
              children: [
                FilledButton.tonalIcon(
                  onPressed: _saved ? null : _save,
                  icon: Icon(
                    _saved ? Icons.check : Icons.bookmark_add_outlined,
                  ),
                  label: Text(_saved ? 'Saved' : 'Save outfit'),
                ),
                const Spacer(),
                IconButton(
                  tooltip: 'Good suggestion',
                  onPressed: _rating == 1 ? null : () => _feedback(1),
                  icon: Icon(
                    _rating == 1 ? Icons.thumb_up : Icons.thumb_up_outlined,
                  ),
                ),
                IconButton(
                  tooltip: 'Poor suggestion',
                  onPressed: _rating == -1 ? null : () => _feedback(-1),
                  icon: Icon(
                    _rating == -1
                        ? Icons.thumb_down
                        : Icons.thumb_down_outlined,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _save() async {
    try {
      await ref
          .read(outfitGenerationWorkflowProvider)
          .saveSuggestion(
            widget.suggestion,
            requestedStyle: widget.requestedStyle,
            userNote: widget.userNote,
          );
      ref.invalidate(outfitsProvider);
      if (mounted) setState(() => _saved = true);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not save outfit: $error')),
        );
      }
    }
  }

  Future<void> _feedback(int rating) async {
    final reasons = rating < 0 && mounted
        ? await _feedbackReasons(context)
        : const <String>[];
    if (reasons == null) return;
    await ref
        .read(wardrobeRepositoryProvider)
        .insertFeedback(
          OutfitFeedbackDraft(
            id: const Uuid().v4(),
            rating: rating,
            itemIds: widget.suggestion.itemIds,
            reasons: reasons,
          ),
        );
    if (mounted) setState(() => _rating = rating);
  }
}

class SavedOutfitsView extends ConsumerWidget {
  const SavedOutfitsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final outfits = ref.watch(outfitsProvider);
    return outfits.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) =>
          Center(child: Text('Could not load outfits: $error')),
      data: (rows) {
        if (rows.isEmpty) {
          return const _EmptyState(
            icon: Icons.bookmarks_outlined,
            title: 'No saved outfits',
            body: 'Save a generated suggestion to use it again.',
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: rows.length,
          itemBuilder: (context, index) =>
              _SavedOutfitCard(outfit: rows[index]),
        );
      },
    );
  }
}

class OutfitDetailScreen extends ConsumerWidget {
  const OutfitDetailScreen({required this.id, super.key});
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppShell(
      title: 'Saved outfit',
      child: FutureBuilder<Outfit?>(
        future: ref.read(wardrobeRepositoryProvider).getOutfit(id),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text('Could not load outfit: ${snapshot.error}'),
            );
          }
          if (!snapshot.hasData) {
            return snapshot.connectionState == ConnectionState.done
                ? const _EmptyState(
                    icon: Icons.search_off_outlined,
                    title: 'Outfit not found',
                    body: 'This saved outfit no longer exists.',
                  )
                : const Center(child: CircularProgressIndicator());
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [_SavedOutfitCard(outfit: snapshot.data!)],
          );
        },
      ),
    );
  }
}

class _SavedOutfitCard extends ConsumerWidget {
  const _SavedOutfitCard({required this.outfit});

  final Outfit outfit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repository = ref.read(wardrobeRepositoryProvider);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(outfit.title, style: Theme.of(context).textTheme.titleMedium),
            Text(outfit.rationale),
            const SizedBox(height: 10),
            FutureBuilder<List<ClothingItem>>(
              future: repository.getOutfitClothing(outfit.id),
              builder: (context, snapshot) =>
                  OutfitBoard(items: snapshot.data ?? const []),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton.icon(
                  onPressed: () => context.go('/outfit/${outfit.id}'),
                  icon: const Icon(Icons.open_in_new_outlined),
                  label: const Text('Open'),
                ),
                OutlinedButton.icon(
                  onPressed: () => _rename(context, repository),
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('Rename'),
                ),
                OutlinedButton.icon(
                  onPressed: () => _duplicate(context, repository),
                  icon: const Icon(Icons.copy_outlined),
                  label: const Text('Duplicate'),
                ),
                OutlinedButton.icon(
                  onPressed: () async {
                    await repository.recordOutfitWear(
                      id: const Uuid().v4(),
                      outfitId: outfit.id,
                    );
                    ref.invalidate(wearEventsProvider);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Wear recorded.')),
                      );
                    }
                  },
                  icon: const Icon(Icons.event_available_outlined),
                  label: const Text('Wore today'),
                ),
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Theme.of(context).colorScheme.error,
                    side: BorderSide(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                  onPressed: () => _delete(context, repository),
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Delete'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _rename(
    BuildContext context,
    WardrobeRepository repository,
  ) async {
    final controller = TextEditingController(text: outfit.title);
    final title = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rename outfit'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (title != null && title.isNotEmpty) {
      await repository.updateOutfit(id: outfit.id, title: title);
    }
  }

  Future<void> _delete(
    BuildContext context,
    WardrobeRepository repository,
  ) async {
    final confirmed = await _confirm(
      context,
      title: 'Delete outfit?',
      body: 'This also removes the outfit from the planner.',
    );
    if (confirmed) await repository.deleteOutfit(outfit.id);
  }

  Future<void> _duplicate(
    BuildContext context,
    WardrobeRepository repository,
  ) async {
    final ids = await repository.outfitItemIds(outfit.id);
    await repository.insertOutfit(
      OutfitDraft(
        id: const Uuid().v4(),
        title: '${outfit.title} copy',
        requestedStyle: outfit.requestedStyle,
        userNote: outfit.userNote,
        itemIds: ids,
        rationale: outfit.rationale,
        warnings: repository.decodeListField(outfit.warnings),
        canvasLayoutJson: outfit.canvasLayoutJson,
      ),
    );
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Outfit duplicated.')));
    }
  }
}

class OutfitPlannerView extends ConsumerWidget {
  const OutfitPlannerView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plans = ref.watch(outfitPlansProvider);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => _addPlan(context, ref),
              icon: const Icon(Icons.add),
              label: const Text('Plan an outfit'),
            ),
          ),
        ),
        Expanded(
          child: plans.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, _) =>
                Center(child: Text('Could not load plans: $error')),
            data: (rows) {
              if (rows.isEmpty) {
                return const _EmptyState(
                  icon: Icons.calendar_month_outlined,
                  title: 'No planned outfits',
                  body: 'Assign a saved outfit to a date.',
                );
              }
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: rows.length,
                itemBuilder: (context, index) => _PlanCard(plan: rows[index]),
              );
            },
          ),
        ),
      ],
    );
  }

  Future<void> _addPlan(BuildContext context, WidgetRef ref) async {
    final outfits = await ref.read(wardrobeRepositoryProvider).listOutfits();
    if (!context.mounted) return;
    if (outfits.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Save an outfit before planning it.')),
      );
      return;
    }
    final result = await showDialog<_PlanInput>(
      context: context,
      builder: (context) => _PlanDialog(outfits: outfits),
    );
    if (result == null) return;
    WeatherForecast? weather;
    if (result.location.trim().isNotEmpty) {
      try {
        weather = await ref
            .read(weatherServiceProvider)
            .forecastFor(location: result.location, date: result.date);
      } catch (_) {
        weather = null;
      }
    }
    await ref
        .read(wardrobeRepositoryProvider)
        .insertPlan(
          OutfitPlanDraft(
            id: const Uuid().v4(),
            plannedFor: result.date,
            outfitId: result.outfitId,
            note: _normalizedNote(result.note),
            weatherLocation:
                weather?.location ?? _normalizedNote(result.location),
            minTemperature: weather?.minimumTemperature,
            maxTemperature: weather?.maximumTemperature,
            weatherCode: weather?.weatherCode,
          ),
        );
  }
}

class _PlanCard extends ConsumerWidget {
  const _PlanCard({required this.plan});

  final OutfitPlan plan;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repository = ref.read(wardrobeRepositoryProvider);
    return FutureBuilder<({Outfit? outfit, List<ClothingItem> items})>(
      future: _details(repository),
      builder: (context, snapshot) {
        final details = snapshot.data;
        final warning = details == null
            ? null
            : _weatherWarning(plan, details.items, repository);
        return Card(
          child: ListTile(
            title: Text(
              '${_dateLabel(plan.plannedFor)} · ${details?.outfit?.title ?? 'Outfit'}',
            ),
            subtitle: Text(
              [
                if (plan.weatherLocation != null) plan.weatherLocation!,
                if (plan.minTemperature != null && plan.maxTemperature != null)
                  '${plan.minTemperature!.round()}–${plan.maxTemperature!.round()} °C',
                if (plan.note != null) plan.note!,
                if (warning != null) warning,
              ].join('\n'),
              style: warning == null
                  ? null
                  : TextStyle(color: Theme.of(context).colorScheme.error),
            ),
            trailing: IconButton(
              tooltip: 'Delete plan',
              onPressed: () => repository.deletePlan(plan.id),
              icon: const Icon(Icons.delete_outline),
            ),
          ),
        );
      },
    );
  }

  Future<({Outfit? outfit, List<ClothingItem> items})> _details(
    WardrobeRepository repository,
  ) async {
    return (
      outfit: await repository.getOutfit(plan.outfitId),
      items: await repository.getOutfitClothing(plan.outfitId),
    );
  }

  String? _weatherWarning(
    OutfitPlan plan,
    List<ClothingItem> items,
    WardrobeRepository repository,
  ) {
    final maximum = plan.maxTemperature;
    if (maximum == null || items.isEmpty) return null;
    final seasons = items
        .expand((item) => repository.decodeListField(item.seasonTags))
        .map((value) => value.toLowerCase())
        .toSet();
    if (maximum <= 8 &&
        !seasons.any((value) => value == 'winter' || value == 'cold')) {
      return 'Weather check: this outfit may be too light.';
    }
    if (maximum >= 25 && items.any((item) => (item.warmthLevel ?? 0) >= 4)) {
      return 'Weather check: this outfit may be too warm.';
    }
    final code = plan.weatherCode ?? 0;
    final rainy = (code >= 51 && code <= 67) || (code >= 80 && code <= 99);
    if (rainy && !seasons.any((value) => value.contains('rain'))) {
      return 'Weather check: rain is forecast and this outfit is not tagged for it.';
    }
    return null;
  }
}

class _PlanInput {
  const _PlanInput(this.date, this.outfitId, this.location, this.note);
  final DateTime date;
  final String outfitId;
  final String location;
  final String note;
}

class _PlanDialog extends StatefulWidget {
  const _PlanDialog({required this.outfits});
  final List<Outfit> outfits;

  @override
  State<_PlanDialog> createState() => _PlanDialogState();
}

class _PlanDialogState extends State<_PlanDialog> {
  late String _outfitId = widget.outfits.first.id;
  DateTime _date = DateTime.now();
  final _location = TextEditingController();
  final _note = TextEditingController();

  @override
  void dispose() {
    _location.dispose();
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Plan an outfit'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(
              initialValue: _outfitId,
              decoration: const InputDecoration(labelText: 'Outfit'),
              items: [
                for (final outfit in widget.outfits)
                  DropdownMenuItem(value: outfit.id, child: Text(outfit.title)),
              ],
              onChanged: (value) => setState(() => _outfitId = value!),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Date'),
              subtitle: Text(_dateLabel(_date)),
              trailing: const Icon(Icons.calendar_month_outlined),
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  firstDate: DateTime.now().subtract(const Duration(days: 1)),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                  initialDate: _date,
                );
                if (picked != null) setState(() => _date = picked);
              },
            ),
            TextField(
              controller: _location,
              decoration: const InputDecoration(
                labelText: 'City for weather, optional',
              ),
            ),
            TextField(
              controller: _note,
              decoration: const InputDecoration(labelText: 'Note, optional'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(
            context,
            _PlanInput(_date, _outfitId, _location.text, _note.text),
          ),
          child: const Text('Add'),
        ),
      ],
    );
  }
}

class PackingListsView extends ConsumerWidget {
  const PackingListsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lists = ref.watch(packingListsProvider);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => _create(context, ref),
              icon: const Icon(Icons.luggage_outlined),
              label: const Text('Build packing list'),
            ),
          ),
        ),
        Expanded(
          child: lists.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, _) =>
                Center(child: Text('Could not load packing lists: $error')),
            data: (rows) {
              if (rows.isEmpty) {
                return const _EmptyState(
                  icon: Icons.luggage_outlined,
                  title: 'No packing lists',
                  body: 'Build a compact capsule from available clothing.',
                );
              }
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: rows.length,
                itemBuilder: (context, index) =>
                    _PackingCard(list: rows[index]),
              );
            },
          ),
        ),
      ],
    );
  }

  Future<void> _create(BuildContext context, WidgetRef ref) async {
    final input = await showDialog<_PackingInput>(
      context: context,
      builder: (context) => const _PackingDialog(),
    );
    if (input == null) return;
    final items = await ref
        .read(packingListBuilderProvider)
        .build(
          climate: input.climate,
          occasions: input.occasions,
          maxItems: input.maxItems,
        );
    if (!context.mounted) return;
    if (items.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No available clothing can be packed.')),
      );
      return;
    }
    await ref
        .read(wardrobeRepositoryProvider)
        .insertPackingList(
          PackingListDraft(
            id: const Uuid().v4(),
            name: input.name,
            startDate: input.startDate,
            endDate: input.endDate,
            climate: input.climate,
            occasions: input.occasions,
            maxItems: input.maxItems,
            itemIds: items.map((item) => item.id).toList(growable: false),
          ),
        );
  }
}

class _PackingCard extends ConsumerWidget {
  const _PackingCard({required this.list});
  final PackingList list;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repository = ref.read(wardrobeRepositoryProvider);
    final ids = repository.decodeListField(list.itemIds);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    list.name,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                IconButton(
                  tooltip: 'Delete packing list',
                  onPressed: () => repository.deletePackingList(list.id),
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
            Text(
              '${_dateLabel(list.startDate)} to ${_dateLabel(list.endDate)} · '
              '${list.climate} · ${ids.length} items',
            ),
            const SizedBox(height: 10),
            FutureBuilder<List<ClothingItem>>(
              future: repository.getClothingDetails(ids),
              builder: (context, snapshot) =>
                  OutfitBoard(items: snapshot.data ?? const []),
            ),
          ],
        ),
      ),
    );
  }
}

class _PackingInput {
  const _PackingInput({
    required this.name,
    required this.startDate,
    required this.endDate,
    required this.climate,
    required this.occasions,
    required this.maxItems,
  });
  final String name;
  final DateTime startDate;
  final DateTime endDate;
  final String climate;
  final List<String> occasions;
  final int maxItems;
}

class _PackingDialog extends StatefulWidget {
  const _PackingDialog();

  @override
  State<_PackingDialog> createState() => _PackingDialogState();
}

class _PackingDialogState extends State<_PackingDialog> {
  final _name = TextEditingController(text: 'Trip capsule');
  DateTime _start = DateTime.now();
  DateTime _end = DateTime.now().add(const Duration(days: 4));
  String _climate = 'mild';
  final _occasions = <String>{'casual'};
  double _maxItems = 12;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Build packing list'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Dates'),
              subtitle: Text('${_dateLabel(_start)} to ${_dateLabel(_end)}'),
              onTap: _pickDates,
            ),
            DropdownButtonFormField<String>(
              initialValue: _climate,
              decoration: const InputDecoration(labelText: 'Climate'),
              items: const [
                DropdownMenuItem(value: 'hot', child: Text('Hot')),
                DropdownMenuItem(value: 'mild', child: Text('Mild')),
                DropdownMenuItem(value: 'cold', child: Text('Cold')),
                DropdownMenuItem(value: 'rainy', child: Text('Rainy')),
              ],
              onChanged: (value) => setState(() => _climate = value!),
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: Wrap(
                spacing: 6,
                children: [
                  for (final value in const [
                    'casual',
                    'office',
                    'formal',
                    'active',
                  ])
                    FilterChip(
                      label: Text(value),
                      selected: _occasions.contains(value),
                      onSelected: (_) => setState(() {
                        _occasions.contains(value)
                            ? _occasions.remove(value)
                            : _occasions.add(value);
                      }),
                    ),
                ],
              ),
            ),
            Text('Maximum items: ${_maxItems.round()}'),
            Slider(
              min: 6,
              max: 24,
              divisions: 18,
              value: _maxItems,
              onChanged: (value) => setState(() => _maxItems = value),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _name.text.trim().isEmpty
              ? null
              : () => Navigator.pop(
                  context,
                  _PackingInput(
                    name: _name.text.trim(),
                    startDate: _start,
                    endDate: _end,
                    climate: _climate,
                    occasions: _occasions.toList(),
                    maxItems: _maxItems.round(),
                  ),
                ),
          child: const Text('Build'),
        ),
      ],
    );
  }

  Future<void> _pickDates() async {
    final range = await showDateRangePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 730)),
      initialDateRange: DateTimeRange(start: _start, end: _end),
    );
    if (range != null) {
      setState(() {
        _start = range.start;
        _end = range.end;
      });
    }
  }
}

class WardrobeInsightsView extends ConsumerStatefulWidget {
  const WardrobeInsightsView({super.key});

  @override
  ConsumerState<WardrobeInsightsView> createState() =>
      _WardrobeInsightsViewState();
}

class _WardrobeInsightsViewState extends ConsumerState<WardrobeInsightsView> {
  late Future<WardrobeInsights> _future = _load();

  Future<WardrobeInsights> _load() =>
      ref.read(wardrobeRepositoryProvider).insights();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<WardrobeInsights>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Text('Could not load insights: ${snapshot.error}'),
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final data = snapshot.data!;
        return RefreshIndicator(
          onRefresh: () async => setState(() => _future = _load()),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                children: [
                  _MetricCard(label: 'Items', value: data.totalItems),
                  _MetricCard(
                    label: 'Unavailable',
                    value: data.unavailableItems,
                  ),
                  _MetricCard(
                    label: 'Wear records',
                    value: data.totalWearEvents,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _CountSection(title: 'Categories', values: data.categoryCounts),
              _CountSection(title: 'Colors', values: data.colorCounts),
              if (data.mostWorn.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text(
                  'Most worn',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                for (final entry in data.mostWorn)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(entry.key.name),
                    trailing: Text('${entry.value} wears'),
                  ),
              ],
              if (data.neverWorn.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text(
                  'Never worn',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(
                  data.neverWorn.take(12).map((item) => item.name).join(', '),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.label, required this.value});
  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$value',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            Text(
              label,
              style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
            ),
          ],
        ),
      ),
    );
  }
}

class _CountSection extends StatelessWidget {
  const _CountSection({required this.title, required this.values});
  final String title;
  final Map<String, int> values;

  @override
  Widget build(BuildContext context) {
    final rows = values.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    if (rows.isEmpty) return const SizedBox.shrink();
    return Card(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            for (final row in rows.take(8))
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  children: [
                    Expanded(child: Text(row.key)),
                    Text('${row.value}'),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

typedef OutfitImageBuilder = Widget Function(String imagePath);

class OutfitBoard extends StatelessWidget {
  const OutfitBoard({required this.items, this.imageBuilder, super.key});

  final List<ClothingItem> items;
  final OutfitImageBuilder? imageBuilder;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 128,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final item = items[index];
          final imagePath =
              item.imagePathCutout ??
              item.thumbnailPath ??
              item.imagePathOriginal;
          return AspectRatio(
            aspectRatio: 0.8,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(
                  color: Theme.of(context).colorScheme.outline,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(3),
                child:
                    imageBuilder?.call(imagePath) ??
                    Image.file(
                      File(imagePath),
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          const Icon(Icons.image_not_supported_outlined),
                    ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  late Future<int> _storage;
  bool _signingIn = false;

  @override
  void initState() {
    super.initState();
    _storage = ref.read(wardrobeImageStoreProvider).storageUsageBytes();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = ref.watch(codexTokensProvider);
    final themeMode = ref.watch(themeModeControllerProvider);
    return AppShell(
      title: 'Settings',
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _PaperSectionLabel(title: 'Appearance'),
          const SizedBox(height: 8),
          Card(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Color theme',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    themeMode == ThemeMode.system
                        ? 'Following your device appearance.'
                        : 'Using ${themeMode.name} appearance on this device.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<ThemeMode>(
                      expandedInsets: EdgeInsets.zero,
                      segments: const [
                        ButtonSegment(
                          value: ThemeMode.system,
                          icon: Icon(Icons.brightness_auto_outlined),
                          label: Text('System'),
                        ),
                        ButtonSegment(
                          value: ThemeMode.light,
                          icon: Icon(Icons.light_mode_outlined),
                          label: Text('Light'),
                        ),
                        ButtonSegment(
                          value: ThemeMode.dark,
                          icon: Icon(Icons.dark_mode_outlined),
                          label: Text('Dark'),
                        ),
                      ],
                      selected: {themeMode},
                      showSelectedIcon: false,
                      onSelectionChanged: (selection) async {
                        try {
                          await ref
                              .read(themeModeControllerProvider.notifier)
                              .setMode(selection.single);
                        } catch (error) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Could not save appearance: $error',
                                ),
                              ),
                            );
                          }
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 28),
          const _PaperSectionLabel(title: 'Account'),
          const SizedBox(height: 8),
          Card(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: tokens.when(
              data: (value) => ListTile(
                leading: Icon(
                  value == null
                      ? Icons.lock_outline
                      : Icons.verified_user_outlined,
                ),
                title: Text(value == null ? 'Not signed in' : 'Signed in'),
                subtitle: Text(
                  value?.chatgptAccountId ??
                      'Sign in to classify clothing and turn new outfits.',
                ),
              ),
              error: (error, stackTrace) => Padding(
                padding: const EdgeInsets.all(16),
                child: Text('Token read failed: $error'),
              ),
              loading: () => const Padding(
                padding: EdgeInsets.all(16),
                child: LinearProgressIndicator(),
              ),
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _signingIn ? null : _signIn,
            icon: _signingIn
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.login_outlined),
            label: const Text('Sign in with OpenAI'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () async {
              try {
                await ref.read(codexAuthServiceProvider).signOut();
                ref.invalidate(codexTokensProvider);
              } catch (error) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Sign-out failed: $error')),
                  );
                }
              }
            },
            icon: const Icon(Icons.logout_outlined),
            label: const Text('Sign out'),
          ),
          const SizedBox(height: 28),
          const _PaperSectionLabel(title: 'Your data'),
          const SizedBox(height: 8),
          Card(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: FutureBuilder<int>(
              future: _storage,
              builder: (context, snapshot) => ListTileTheme(
                data: ListTileThemeData(
                  iconColor: Theme.of(context).colorScheme.onSurface,
                  textColor: Theme.of(context).colorScheme.onSurface,
                ),
                child: ListTile(
                  leading: const Icon(Icons.storage_outlined),
                  title: const Text('Wardrobe image storage'),
                  trailing: Text(
                    _formatBytes(snapshot.data ?? 0),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ),
              ),
            ),
          ),
          FilledButton.tonalIcon(
            onPressed: () => _backup(export: true),
            icon: const Icon(Icons.file_upload_outlined),
            label: const Text('Export encrypted backup'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () => _backup(export: false),
            icon: const Icon(Icons.file_download_outlined),
            label: const Text('Restore encrypted backup'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
              side: BorderSide(
                color: Theme.of(context).colorScheme.error,
                width: 1.3,
              ),
            ),
            onPressed: _deleteAll,
            icon: const Icon(Icons.delete_forever_outlined),
            label: const Text('Delete all local data'),
          ),
        ],
      ),
    );
  }

  Future<void> _signIn() async {
    setState(() => _signingIn = true);
    try {
      String? result;
      do {
        final session = await ref
            .read(codexAuthServiceProvider)
            .startDeviceSignIn();
        if (!mounted) {
          session.cancel();
          return;
        }
        result = await showDialog<String>(
          context: context,
          barrierDismissible: false,
          builder: (context) => _DeviceCodeDialog(session: session),
        );
        session.cancel();
      } while (mounted && result == 'restart');
      if (result == 'complete') {
        ref.invalidate(codexTokensProvider);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Signed in with OpenAI.')),
          );
        }
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(authErrorMessage(error)),
            action: SnackBarAction(label: 'Retry', onPressed: _signIn),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _signingIn = false);
      }
    }
  }

  Future<void> _backup({required bool export}) async {
    final passphrase = await _passphraseDialog(
      context,
      title: export ? 'Export backup' : 'Restore backup',
      action: export ? 'Export' : 'Restore',
    );
    if (passphrase == null) return;
    try {
      final service = ref.read(wardrobeBackupServiceProvider);
      final summary = export
          ? await service.exportBackup(passphrase)
          : await service.importBackup(passphrase);
      if (!mounted || summary == null) return;
      if (!export) _refreshAll();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            export
                ? 'Backup saved with ${summary.clothingCount} items and ${summary.outfitCount} outfits.'
                : 'Backup restored with ${summary.clothingCount} items and ${summary.outfitCount} outfits.',
          ),
        ),
      );
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${export ? 'Backup' : 'Restore'} failed: $error'),
          ),
        );
      }
    }
  }

  Future<void> _deleteAll() async {
    final confirmed = await _confirm(
      context,
      title: 'Delete all local data?',
      body:
          'This removes clothing, images, outfits, plans, feedback, and settings from this device.',
    );
    if (!confirmed) return;
    await ref.read(wardrobeBackupServiceProvider).deleteAllData();
    _refreshAll();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('All local data was deleted.')),
      );
    }
  }

  void _refreshAll() {
    ref.invalidate(themeModeControllerProvider);
    ref.invalidate(clothingItemsProvider);
    ref.invalidate(outfitsProvider);
    ref.invalidate(wearEventsProvider);
    ref.invalidate(outfitPlansProvider);
    ref.invalidate(packingListsProvider);
    if (mounted) {
      setState(() {
        _storage = ref.read(wardrobeImageStoreProvider).storageUsageBytes();
      });
    }
  }
}

class _PaperSectionLabel extends StatelessWidget {
  const _PaperSectionLabel({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 8),
      child: Text(title, style: Theme.of(context).textTheme.titleMedium),
    );
  }
}

class _DeviceCodeDialog extends StatefulWidget {
  const _DeviceCodeDialog({required this.session});

  final CodexDeviceAuthSession session;

  @override
  State<_DeviceCodeDialog> createState() => _DeviceCodeDialogState();
}

class _DeviceCodeDialogState extends State<_DeviceCodeDialog> {
  String? _error;
  String? _browserError;
  bool _openingBrowser = false;

  @override
  void initState() {
    super.initState();
    _waitForSignIn();
  }

  @override
  void dispose() {
    widget.session.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: AlertDialog(
        title: const Text('Sign in with a device code'),
        scrollable: true,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Copy this one-time code, open OpenAI, and enter the code after signing in.',
            ),
            const SizedBox(height: 16),
            SelectableText(
              widget.session.userCode,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                letterSpacing: 2,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            if (_error == null)
              StreamBuilder<String>(
                stream: widget.session.statusChanges,
                initialData: widget.session.status,
                builder: (context, snapshot) => Row(
                  children: [
                    const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(snapshot.data ?? widget.session.status),
                    ),
                  ],
                ),
              )
            else
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            if (_browserError != null) ...[
              const SizedBox(height: 8),
              Text(_browserError!),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              widget.session.cancel();
              Navigator.pop(context, 'cancel');
            },
            child: const Text('Cancel'),
          ),
          if (_error != null)
            FilledButton(
              onPressed: () => Navigator.pop(context, 'restart'),
              child: const Text('New code'),
            )
          else
            FilledButton.icon(
              onPressed: _openingBrowser ? null : _copyAndOpen,
              icon: _openingBrowser
                  ? const SizedBox.square(
                      dimension: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.open_in_browser_outlined),
              label: const Text('Copy code and open'),
            ),
        ],
      ),
    );
  }

  Future<void> _copyAndOpen() async {
    setState(() {
      _openingBrowser = true;
      _browserError = null;
    });
    try {
      await Clipboard.setData(ClipboardData(text: widget.session.userCode));
      await widget.session.openBrowser();
    } catch (error) {
      if (mounted) {
        setState(
          () => _browserError =
              'Open auth.openai.com/codex/device in your browser and enter this code.',
        );
      }
    } finally {
      if (mounted) {
        setState(() => _openingBrowser = false);
      }
    }
  }

  Future<void> _waitForSignIn() async {
    try {
      await widget.session.complete();
      if (mounted) {
        Navigator.pop(context, 'complete');
      }
    } on CodexDeviceAuthCancelled {
      // The cancel button closes the dialog.
    } catch (error) {
      if (mounted) {
        setState(() => _error = authErrorMessage(error));
      }
    }
  }
}

class _ChipGroup extends StatelessWidget {
  const _ChipGroup({
    required this.label,
    required this.values,
    required this.selected,
    required this.onChanged,
  });

  final String label;
  final List<String> values;
  final Set<String> selected;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final value in values)
                FilterChip(
                  label: Text(value),
                  selected: selected.contains(value),
                  onSelected: (_) => onChanged(value),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 42),
            const SizedBox(height: 12),
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 6),
            Text(body, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            OutlinedButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }
}
