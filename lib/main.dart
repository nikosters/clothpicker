import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';

import 'src/app_providers.dart';
import 'src/auth/codex_auth_service.dart';
import 'src/data/app_database.dart';
import 'src/data/wardrobe_repository.dart';
import 'src/network/weather_service.dart';
import 'src/widgets/garment_image.dart';
import 'src/workflows/clothing_classification.dart';
import 'src/workflows/outfit_generation.dart';

part 'src/ui/theme.dart';
part 'src/ui/chatgpt_account.dart';
part 'src/ui/wardrobe_grid.dart';
part 'src/ui/fit_photo.dart';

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
      path: '/saved',
      builder: (_, _) =>
          const AppShell(title: 'Saved outfits', child: SavedOutfitsView()),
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
    final path = GoRouterState.of(context).uri.path;
    const tabs = ['/', '/outfits', '/add', '/saved', '/settings'];
    final index = tabs.indexOf(path);
    final root = index >= 0 && path != '/add' && !context.canPop();
    return Scaffold(
      appBar: AppBar(
        title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: actions,
        leading: root
            ? null
            : BackButton(
                onPressed: () {
                  if (context.canPop()) {
                    context.pop();
                  } else {
                    context.go('/');
                  }
                },
              ),
      ),
      body: SafeArea(child: child),
      bottomNavigationBar: !root
          ? null
          : DecoratedBox(
              position: DecorationPosition.foreground,
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: Theme.of(context).colorScheme.outlineVariant,
                    width: .6,
                  ),
                ),
              ),
              child: NavigationBar(
                selectedIndex: index,
                onDestinationSelected: (target) {
                  if (target == 2) {
                    context.push('/add');
                  } else if (index != target) {
                    context.go(tabs[target]);
                  }
                },
                destinations: const [
                  NavigationDestination(
                    icon: Icon(Icons.grid_view_outlined),
                    selectedIcon: Icon(Icons.grid_view_rounded),
                    label: 'Wardrobe',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.style_outlined),
                    selectedIcon: Icon(Icons.style),
                    label: 'Outfits',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.add_box_outlined, size: 31),
                    label: 'Add clothing',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.bookmark_border_rounded),
                    selectedIcon: Icon(Icons.bookmark_rounded),
                    label: 'Saved',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.settings_outlined),
                    selectedIcon: Icon(Icons.settings),
                    label: 'Settings',
                  ),
                ],
              ),
            ),
    );
  }
}

class WardrobeScreen extends ConsumerStatefulWidget {
  const WardrobeScreen({super.key});

  @override
  ConsumerState<WardrobeScreen> createState() => _WardrobeScreenState();
}

class _WardrobeScreenState extends ConsumerState<WardrobeScreen> {
  final _searchController = TextEditingController();
  bool _showSearch = false;
  String? _category;
  String? _color;
  String? _season;
  String? _availability;
  bool _includeArchived = false;
  ClothingSort _sort = ClothingSort.newest;

  @override
  void dispose() {
    _searchController.dispose();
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
      ],
      child: Column(
        children: [
          if (_showSearch)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: TextField(
                autofocus: true,
                controller: _searchController,
                decoration: const InputDecoration(
                  hintText: 'Search items, colors or fit',
                  prefixIcon: Icon(Icons.search),
                ),
                onChanged: (_) => setState(() {}),
              ),
            ),
          _CategoryStrip(
            selected: _category,
            onSelect: (value) => setState(() => _category = value),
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
                final rows = snapshot.data;
                if (rows == null) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (rows.isEmpty) {
                  final filtered =
                      _category != null ||
                      _color != null ||
                      _season != null ||
                      _availability != null ||
                      query.search.isNotEmpty;
                  return Center(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _EmptyState(
                            icon: filtered
                                ? Icons.search_off
                                : Icons.checkroom_rounded,
                            title: filtered ? 'No matches' : 'Your first piece',
                            body: filtered
                                ? 'Try a different search or category.'
                                : 'Take a photo or choose one from your gallery to start your wardrobe.',
                          ),
                          FilledButton(
                            onPressed: filtered
                                ? () => setState(() {
                                    _category = _color = _season =
                                        _availability = null;
                                    _searchController.clear();
                                  })
                                : () => context.push('/add'),
                            child: Text(
                              filtered ? 'Clear filters' : 'Add clothing',
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }
                return GridView.builder(
                  key: ValueKey((
                    _category,
                    _color,
                    _season,
                    _availability,
                    query.search,
                    _sort,
                  )),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: (MediaQuery.sizeOf(context).width ~/ 150)
                        .clamp(3, 8),
                    mainAxisSpacing: 2,
                    crossAxisSpacing: 2,
                    childAspectRatio: .75,
                  ),
                  itemCount: rows.length,
                  itemBuilder: (context, index) =>
                      _GarmentTile(item: rows[index]),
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
    if (result == null || !mounted) return;
    setState(() {
      _category = result.category;
      _color = result.color;
      _season = result.season;
      _availability = result.availability;
      _includeArchived = result.includeArchived;
      _sort = result.sort;
    });
  }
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
      child: SingleChildScrollView(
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
              isExpanded: true,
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
              isExpanded: true,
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
              isExpanded: true,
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
              isExpanded: true,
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
              isExpanded: true,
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
  String? _image;
  String? _fitPath;
  final _fit = TextEditingController();
  bool _picking = false;
  bool get _busy => _picking || _saving || _classifying;
  ClothingClassification? _classification;
  bool _classifying = false;
  bool _removeBackground = false;
  bool _saving = false;

  @override
  void dispose() {
    _fit.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppShell(
      title: 'Add clothing',
      actions: [
        if (ref.watch(codexTokensProvider).asData?.value == null)
          TextButton(
            onPressed: _busy ? null : () => context.push('/settings'),
            child: const Text('Sign in'),
          ),
      ],
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AspectRatio(
            aspectRatio: 1.35,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Material(
                color: Theme.of(context).colorScheme.surfaceContainer,
                child: InkWell(
                  onTap: _busy ? null : _pickImage,
                  child: _image == null
                      ? const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.add_photo_alternate_outlined, size: 40),
                            SizedBox(height: 10),
                            Text('Add an item photo'),
                          ],
                        )
                      : Image.file(File(_image!), fit: BoxFit.contain),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _busy
                      ? null
                      : () => _pickImage(ImageSource.gallery),
                  icon: const Icon(Icons.photo_library_outlined),
                  label: const Text('Gallery'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _busy
                      ? null
                      : () => _pickImage(ImageSource.camera),
                  icon: const Icon(Icons.camera_alt_outlined),
                  label: const Text('Camera'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _FitPhoto(
            path: _fitPath,
            onChanged: _busy
                ? null
                : (path) => setState(() {
                    _fitPath = path;
                    _classification = null;
                  }),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _fit,
            enabled: !_busy,
            maxLines: 2,
            minLines: 1,
            decoration: const InputDecoration(
              labelText: 'My fit notes',
              hintText: 'Roomy sleeves, cropped at the waist',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _noteController,
            enabled: !_busy,
            minLines: 1,
            maxLines: 4,
            decoration: const InputDecoration(labelText: 'Notes for AI'),
          ),
          SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            value: _removeBackground,
            onChanged: _busy
                ? null
                : (value) => setState(() => _removeBackground = value),
            title: const Text('Remove background'),
            subtitle: const Text(
              'Uses on-device segmentation. First use may download a model.',
            ),
          ),
          const SizedBox(height: 8),
          if (_classification != null) ...[
            _ClassificationPreview(classification: _classification!),
            if (_fitPath != null) ...[
              const SizedBox(height: 12),
              _FitResult(_classification!.fitObservation),
            ],
            const SizedBox(height: 12),
          ],
          if (_classification == null)
            FilledButton.icon(
              onPressed: _image == null || _busy ? null : _classify,
              icon: _classifying
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.auto_awesome_outlined),
              label: Text(
                _fitPath == null ? 'Classify item' : 'Classify and analyze fit',
              ),
            )
          else ...[
            OutlinedButton(
              onPressed: _busy ? null : _classify,
              child: const Text('Analyze again'),
            ),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: _busy ? null : _save,
              icon: _saving
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.add_outlined),
              label: const Text('Add to wardrobe'),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _pickImage([ImageSource? source]) async {
    setState(() => _picking = true);
    try {
      final image = await _choosePhoto(context, source: source);
      if (image == null || !mounted) return;
      setState(() {
        _image = image;
        _classification = null;
      });
    } finally {
      if (mounted) setState(() => _picking = false);
    }
  }

  Future<void> _classify() async {
    setState(() => _classifying = true);
    try {
      final workflow = ref.read(clothingClassificationWorkflowProvider);
      final result = await workflow.classifyImage(
        File(_image!),
        fitPhoto: _fitPath == null ? null : File(_fitPath!),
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
      persistedImagePath = await imageStore.importImage(File(_image!), id);
      thumbnailPath = await imageStore.createThumbnail(persistedImagePath, id);
      await imageStore.saveWithFitPhoto(
        previous: null,
        selected: _fitPath,
        save: (path) => repository.upsertClothing(
          ClothingDraft(
            fitPhotoPath: path,
            fitObservation: classification.fitObservation,
            fit: _normalizedNote(_fit.text),
            id: id,
            name: classification.name,
            category: classification.category,
            subCategory: classification.subCategory,
            description: classification.description,
            userNotes: note,
            imagePathOriginal: persistedImagePath!,
            thumbnailPath: thumbnailPath,
            primaryColors: classification.colors,
            styleTags: classification.tags,
            seasonTags: classification.season,
            materials: [
              if (classification.material != null) classification.material!,
            ],
            formality: classification.formality,
            classificationStatus: 'classified',
            backgroundRemovalStatus: removeBackground
                ? 'queued'
                : 'notRequested',
          ),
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
  bool _showOriginal = false;
  late Stream<ClothingItem?> _itemStream;

  @override
  void initState() {
    super.initState();
    _itemStream = _loadItem();
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppShell(
      title: 'Item details',
      child: StreamBuilder<ClothingItem?>(
        stream: _itemStream,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return _ErrorState(
              message: 'Could not load this item: ${snapshot.error}',
              onRetry: () => setState(() => _itemStream = _loadItem()),
            );
          }
          final item = snapshot.data;
          if (snapshot.connectionState == ConnectionState.waiting) {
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
                child: Hero(
                  tag: 'clothing-${item.id}',
                  child: GarmentImage(
                    originalPath: item.imagePathOriginal,
                    cutoutPath: _showOriginal ? null : item.imagePathCutout,
                  ),
                ),
              ),
              if (item.imagePathCutout != null)
                TextButton(
                  onPressed: () =>
                      setState(() => _showOriginal = !_showOriginal),
                  child: Text(_showOriginal ? 'Show cutout' : 'Show original'),
                ),
              const SizedBox(height: 16),
              _ItemMetadata(item: item),
              if (item.fit != null) ...[
                const SizedBox(height: 16),
                Text(
                  'My fit notes',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(item.fit!),
              ],
              if (item.fitPhotoPath != null) ...[
                const SizedBox(height: 16),
                _SavedFit(
                  photo: item.fitPhotoPath!,
                  observation: item.fitObservation,
                ),
              ],
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton.tonalIcon(
                  onPressed: _reclassifying || _savingNotes
                      ? null
                      : () => _editItem(item),
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('Edit details and fit'),
                ),
              ),
              const SizedBox(height: 12),
              if (item.backgroundRemovalStatus == 'processing' ||
                  item.backgroundRemovalStatus == 'queued')
                const ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  title: Text('Removing background…'),
                )
              else
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.content_cut_outlined),
                  title: Text(
                    item.backgroundRemovalStatus == 'failed'
                        ? 'Retry background removal'
                        : item.imagePathCutout == null
                        ? 'Remove background'
                        : 'Redo cutout',
                  ),
                  subtitle: Text(
                    item.backgroundRemovalError ??
                        (item.imagePathCutout == null
                            ? 'Uses on-device segmentation. First use may download a model.'
                            : 'Replace this cutout using the original photo.'),
                  ),
                  onTap: () async {
                    if (item.imagePathCutout != null &&
                        !await _confirm(
                          context,
                          title: 'Replace cutout?',
                          body:
                              'This replaces the current cutout with a new one made on this device. Your original photo stays unchanged.',
                        )) {
                      return;
                    }
                    if (!mounted) return;
                    setState(() => _showOriginal = false);
                    await ref
                        .read(backgroundRemovalQueueProvider)
                        .retryNow(item.id);
                  },
                ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                isExpanded: true,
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
                onChanged: _reclassifying || _savingNotes
                    ? null
                    : (value) {
                        if (value != null) _setAvailability(value);
                      },
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () => _markWorn(item),
                icon: const Icon(Icons.event_available_outlined),
                label: const Text('Mark as worn today'),
              ),
              const SizedBox(height: 12),
              TextField(
                enabled: !_reclassifying && !_savingNotes,
                controller: _noteController,
                minLines: 3,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Notes for AI',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              if (item.fitPhotoPath != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    'Reclassifying sends the item and fit photos to OpenAI.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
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

  Stream<ClothingItem?> _loadItem() {
    return ref.read(wardrobeRepositoryProvider).watchItem(widget.id);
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
  }

  Future<void> _markWorn(ClothingItem item) async {
    await ref
        .read(wardrobeRepositoryProvider)
        .recordClothingWear(id: const Uuid().v4(), clothingId: item.id);
    if (mounted) {
      ref.invalidate(wearEventsProvider);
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
    if (!mounted) return;
    ref.invalidate(clothingItemsProvider);
    setState(() {
      _loadedNotes = false;
      _itemStream = _loadItem();
    });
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
      if (mounted) {
        ref.invalidate(clothingItemsProvider);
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
        fitPhoto: item.fitPhotoPath == null ? null : File(item.fitPhotoPath!),
        note: _noteController.text,
      );
      if (!mounted) return;
      await ref
          .read(wardrobeRepositoryProvider)
          .updateClothingDetails(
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
              fitPhotoPath: item.fitPhotoPath,
              fitObservation: classification.fitObservation,
              pattern: item.pattern,
              classificationStatus: 'classified',
            ),
          );
      if (mounted) {
        ref.invalidate(clothingItemsProvider);
        setState(() {
          _loadedNotes = false;
          _itemStream = _loadItem();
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

    final imageStore = ref.read(wardrobeImageStoreProvider);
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

    for (final path in {
      item.fitPhotoPath,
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
  String? _fitPath;
  String? _observation;
  bool _analyzing = false;
  bool _attempted = false;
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
      actions: [
        TextButton(
          onPressed: _saving || _analyzing ? null : _save,
          child: const Text('Save'),
        ),
      ],
      child: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _FitPhoto(
              path: _fitPath,
              onChanged: _saving || _analyzing
                  ? null
                  : (path) {
                      setState(() {
                        _fitPath = path;
                        _observation = null;
                        _attempted = false;
                      });
                    },
            ),
            if (_fitPath != null) ...[
              if (_attempted || _observation != null) _FitResult(_observation),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: _analyzing || _saving ? null : _analyzeFit,
                icon: const Icon(Icons.auto_awesome_outlined),
                label: Text(_analyzing ? 'Analyzing…' : 'Analyze fit'),
              ),
            ],
            const SizedBox(height: 12),
            _field(_fit, 'My fit notes', maxLines: 2),
            const SizedBox(height: 20),
            _requiredField(_name, 'Name'),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              isExpanded: true,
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
              onPressed: _saving || _analyzing ? null : _save,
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
      _fitPath = item.fitPhotoPath;
      _observation = item.fitObservation;
      _pattern.text = item.pattern ?? '';
      _formality = (item.formality ?? 3).clamp(1, 5).toDouble();
      _warmth = (item.warmthLevel ?? 3).clamp(1, 5).toDouble();
    });
  }

  Future<void> _analyzeFit() async {
    setState(() => _analyzing = true);
    try {
      final result = await ref
          .read(clothingClassificationWorkflowProvider)
          .classifyImage(
            File(_item!.imagePathOriginal),
            fitPhoto: File(_fitPath!),
            note: _notes.text,
          );
      if (!mounted) return;
      setState(() {
        _observation = result.fitObservation;
        _attempted = true;
      });
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not analyze fit. $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _analyzing = false);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final item = _item!;
    try {
      final repository = ref.read(wardrobeRepositoryProvider);
      await ref
          .read(wardrobeImageStoreProvider)
          .saveWithFitPhoto(
            previous: item.fitPhotoPath,
            selected: _fitPath,
            save: (path) => repository.updateClothingDetails(
              ClothingDraft(
                fitPhotoPath: path,
                fitObservation: _observation,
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
                thumbnailPath: item.thumbnailPath,
                classificationStatus: item.classificationStatus,
                classificationError: item.classificationError,
              ),
            ),
          );
      if (mounted) {
        ref.invalidate(clothingItemsProvider);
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
            for (final warning in classification.warnings) Text(warning),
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

class _ItemMetadata extends ConsumerWidget {
  const _ItemMetadata({required this.item});
  final ClothingItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final decode = ref.watch(wardrobeRepositoryProvider).decodeListField;
    final tags = [
      item.subCategory ?? item.category,
      ...decode(item.primaryColors),
      ...decode(item.materials),
      ...decode(item.seasonTags),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(item.name, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 4),
        Text(tags.join(' · '), style: Theme.of(context).textTheme.bodySmall),
        if ((item.description ?? '').isNotEmpty) ...[
          const SizedBox(height: 10),
          Text(item.description!),
        ],
      ],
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
          title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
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
  var passphrase = "";
  final value = await showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: TextField(
        onChanged: (value) => passphrase = value,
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
          onPressed: () => Navigator.pop(context, passphrase),
          child: Text(action),
        ),
      ],
    ),
  );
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
              'poor fit',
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
      length: 4,
      child: AppShell(
        title: 'Outfits',
        child: Column(
          children: [
            const TabBar(
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              tabs: [
                Tab(text: 'Create'),
                Tab(text: 'Planner'),
                Tab(text: 'Packing'),
                Tab(text: 'Insights'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _generateView(),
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
    return Material(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Outfit preferences'),
            subtitle: Text(
              _briefLabel,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: const Icon(Icons.tune),
            onTap: _loading ? null : _showBriefEditor,
          ),
          const SizedBox(height: 12),
          if (suggestion == null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: _EmptyState(
                icon: Icons.style_outlined,
                title: _loading
                    ? 'Putting a look together'
                    : 'What are you dressing for?',
                body: _loading
                    ? 'Checking your wardrobe and fit notes.'
                    : 'Choose an occasion above or let AI pair pieces from your wardrobe.',
              ),
            )
          else
            OutfitGrid(
              items: _suggestionItems[suggestion] ?? const [],
              pinnedItemIds: _pinnedItemIds,
              onTogglePin: _loading ? null : _togglePin,
            ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _loading ? null : _generate,
            icon: _loading
                ? SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      strokeWidth: 2,
                    ),
                  )
                : const Icon(Icons.auto_awesome_outlined, size: 19),
            label: Text(
              _hasGenerated ? 'Suggest another outfit' : 'Suggest an outfit',
            ),
          ),
          if (suggestion != null) ...[
            const SizedBox(height: 10),
            if (_pinnedItemIds.isEmpty)
              Text(
                'Tap a piece to keep it in the next outfit.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              )
            else
              TextButton.icon(
                icon: const Icon(Icons.push_pin_outlined, size: 17),
                onPressed: _loading
                    ? null
                    : () => setState(_pinnedItemIds.clear),
                label: Text('Clear pins (${_pinnedItemIds.length})'),
              ),
          ],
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
              'No matching outfits. Check your preferences or add more available pieces.',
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
                          'Outfit preferences',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                      IconButton(
                        tooltip: 'Close preferences',
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Choose what matters for this outfit.',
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
                      child: const Text('Done'),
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
      if (!mounted) return;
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

class OutfitGrid extends StatelessWidget {
  const OutfitGrid({
    required this.items,
    required this.pinnedItemIds,
    this.onTogglePin,
    this.imageBuilder,
    super.key,
  });

  final List<ClothingItem> items;
  final Set<String> pinnedItemIds;
  final ValueChanged<String>? onTogglePin;
  final OutfitImageBuilder? imageBuilder;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: items.length > 4 ? 3 : 2,
        crossAxisSpacing: 3,
        mainAxisSpacing: 3,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final pinned = pinnedItemIds.contains(item.id);
        return Tooltip(
          message: '${pinned ? 'Unpin' : 'Pin'} ${item.name}',
          child: InkWell(
            onTap: onTogglePin == null ? null : () => onTogglePin!(item.id),
            child: Stack(
              fit: StackFit.expand,
              children: [
                imageBuilder?.call(
                      item.imagePathCutout ??
                          item.thumbnailPath ??
                          item.imagePathOriginal,
                    ) ??
                    _GarmentPhoto(item: item),
                Positioned(
                  top: 6,
                  right: 6,
                  child: CircleAvatar(
                    radius: 15,
                    backgroundColor: pinned ? colors.onSurface : colors.surface,
                    child: Icon(
                      pinned ? Icons.push_pin : Icons.push_pin_outlined,
                      size: 17,
                      color: pinned ? colors.surface : colors.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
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
                  onPressed: () => context.push('/outfit/${outfit.id}'),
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
              isExpanded: true,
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
              isExpanded: true,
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
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$value', style: Theme.of(context).textTheme.headlineSmall),
            Text(label),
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
                color: Theme.of(context).colorScheme.surfaceContainer,
                borderRadius: BorderRadius.circular(4),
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

enum _BackupAction { export, importClothing, restore }

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _backupBusy = false;
  late Future<int> _storage;

  @override
  void initState() {
    super.initState();
    _storage = ref.read(wardrobeImageStoreProvider).storageUsageBytes();
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeControllerProvider);
    return AppShell(
      title: 'Settings',
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Appearance', style: Theme.of(context).textTheme.titleLarge),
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
          const _ChatGptAccountSection(),
          const SizedBox(height: 28),
          Text('Your data', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Card(
            child: FutureBuilder<int>(
              future: _storage,
              builder: (context, snapshot) => ListTile(
                leading: const Icon(Icons.storage_outlined),
                title: const Text('Photo storage'),
                trailing: Text(_formatBytes(snapshot.data ?? 0)),
              ),
            ),
          ),
          const SizedBox(height: 12),
          if (_backupBusy) ...[
            const LinearProgressIndicator(),
            const SizedBox(height: 12),
          ],
          FilledButton.icon(
            onPressed: _backupBusy
                ? null
                : () => _backup(_BackupAction.importClothing),
            icon: const Icon(Icons.playlist_add),
            label: const Text('Import clothing'),
          ),
          const SizedBox(height: 6),
          Text(
            'Add new items and fill in missing cutouts. Keep your edits and outfits.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 16),
          FilledButton.tonalIcon(
            onPressed: _backupBusy ? null : () => _backup(_BackupAction.export),
            icon: const Icon(Icons.file_upload_outlined),
            label: const Text('Export encrypted backup'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: _backupBusy
                ? null
                : () => _backup(_BackupAction.restore),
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
            onPressed: _backupBusy ? null : _deleteAll,
            icon: const Icon(Icons.delete_forever_outlined),
            label: const Text('Delete all local data'),
          ),
        ],
      ),
    );
  }

  Future<void> _backup(_BackupAction action) async {
    if (action == _BackupAction.restore) {
      final confirmed = await _confirm(
        context,
        title: 'Replace wardrobe?',
        body:
            'Restoring replaces all clothing, outfits, history and settings on this device. Choose Import clothing to add items and keep your data.',
      );
      if (!confirmed || !mounted) return;
    }
    final (title, button) = switch (action) {
      _BackupAction.importClothing => ('Import clothing', 'Import'),
      _BackupAction.export => ('Export backup', 'Export'),
      _BackupAction.restore => ('Restore backup', 'Restore'),
    };
    final passphrase = await _passphraseDialog(
      context,
      title: title,
      action: button,
    );
    if (passphrase == null || !mounted) return;
    setState(() => _backupBusy = true);
    try {
      final service = ref.read(wardrobeBackupServiceProvider);
      final summary = action == _BackupAction.export
          ? await service.exportBackup(passphrase)
          : await service.importBackup(
              passphrase,
              clothingOnly: action == _BackupAction.importClothing,
            );
      if (!mounted || summary == null) return;
      if (action != _BackupAction.export) _refreshAll();
      final count = summary.clothingCount;
      final updated = summary.updatedCutouts;
      final imported = [
        if (count > 0) 'Added $count ${count == 1 ? "item" : "items"}.',
        if (updated > 0)
          'Filled in $updated missing ${updated == 1 ? "cutout" : "cutouts"}.',
      ];
      final message = switch (action) {
        _BackupAction.importClothing =>
          imported.isEmpty
              ? 'No new items or cutouts to import.'
              : imported.join(' '),
        _BackupAction.export =>
          'Backup saved with $count items and ${summary.outfitCount} outfits.',
        _BackupAction.restore =>
          'Restored $count items and ${summary.outfitCount} outfits.',
      };
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '$title failed. Check the file and passphrase. $error',
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _backupBusy = false);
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
