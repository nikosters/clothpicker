import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';

import 'src/app_providers.dart';
import 'src/data/app_database.dart';
import 'src/data/wardrobe_repository.dart';
import 'src/workflows/clothing_classification.dart';
import 'src/workflows/outfit_generation.dart';

void main() {
  runApp(const ProviderScope(child: ClothpickerApp()));
}

class ClothpickerApp extends StatelessWidget {
  const ClothpickerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Clothpicker',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F766E),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
        cardTheme: const CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(8)),
            side: BorderSide(color: Color(0xFFE2E8F0)),
          ),
        ),
        chipTheme: const ChipThemeData(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
        ),
        useMaterial3: true,
      ),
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
      path: '/outfits',
      builder: (context, state) => const OutfitBuilderScreen(),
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
      appBar: AppBar(title: Text(title), actions: actions),
      body: SafeArea(child: child),
      bottomNavigationBar: NavigationBar(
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
            label: 'Wardrobe',
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_awesome_outlined),
            label: 'Outfits',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            label: 'Settings',
          ),
        ],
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

class WardrobeScreen extends ConsumerWidget {
  const WardrobeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(clothingItemsProvider);
    return AppShell(
      title: 'Wardrobe',
      actions: [
        IconButton(
          tooltip: 'Add clothing',
          onPressed: () => context.go('/add'),
          icon: const Icon(Icons.add),
        ),
      ],
      child: items.when(
        data: (rows) {
          if (rows.isEmpty) {
            return const _EmptyState(
              icon: Icons.checkroom_outlined,
              title: 'No clothing yet',
              body: 'Add photos of clothing to build local outfit suggestions.',
            );
          }
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.74,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: rows.length,
            itemBuilder: (context, index) => ClothingCard(item: rows[index]),
          );
        },
        error: (error, stackTrace) =>
            Center(child: Text('Database error: $error')),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}

class ClothingCard extends StatelessWidget {
  const ClothingCard({required this.item, super.key});

  final ClothingItem item;

  @override
  Widget build(BuildContext context) {
    final imagePath =
        item.imagePathCutout ?? item.thumbnailPath ?? item.imagePathOriginal;
    return InkWell(
      onTap: () => context.go('/clothing/${item.id}'),
      borderRadius: BorderRadius.circular(8),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                color: const Color(0xFFEFF4F3),
                child: Image.file(
                  File(imagePath),
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      const Icon(Icons.image_not_supported_outlined),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.name, maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Text(
                    item.category,
                    style: Theme.of(context).textTheme.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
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
  bool _saving = false;

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppShell(
      title: 'Add Clothing',
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: const Color(0xFFEFF4F3),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: _image == null
                  ? const Icon(Icons.add_photo_alternate_outlined, size: 48)
                  : Image.file(File(_image!.path), fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _pickImage,
            icon: const Icon(Icons.photo_library_outlined),
            label: const Text('Choose photo'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: _image == null || _classifying ? null : _classify,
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
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _saving || _classification == null ? null : _save,
            icon: const Icon(Icons.save_outlined),
            label: const Text('Save clothing'),
          ),
        ],
      ),
    );
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(
      source: ImageSource.gallery,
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
    try {
      final classification = _classification;
      await ref
          .read(wardrobeRepositoryProvider)
          .upsertClothing(
            ClothingDraft(
              id: _uuid.v4(),
              name: classification!.name,
              category: classification.category,
              subCategory: classification.subCategory,
              description: classification.description,
              userNotes: _normalizedNote(_noteController.text),
              imagePathOriginal: _image!.path,
              primaryColors: classification.colors,
              styleTags: classification.tags,
              seasonTags: classification.season,
              materials: [
                if (classification.material != null) classification.material!,
              ],
              formality: classification.formality,
              classificationStatus: 'classified',
            ),
          );
      if (mounted) {
        context.go('/');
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
        future: ref.read(wardrobeRepositoryProvider).getClothing(widget.id),
        builder: (context, snapshot) {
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
                    color: const Color(0xFFEFF4F3),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Image.file(
                    File(
                      item.imagePathCutout ??
                          item.thumbnailPath ??
                          item.imagePathOriginal,
                    ),
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.image_not_supported_outlined),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _ItemMetadata(item: item),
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
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: _reclassifying ? null : () => _reclassify(item),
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
                onPressed: _savingNotes ? null : _saveNotes,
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
                onPressed: () async {
                  await ref
                      .read(wardrobeRepositoryProvider)
                      .deleteClothing(item.id);
                  if (context.mounted) {
                    context.go('/');
                  }
                },
                icon: const Icon(Icons.delete_outline),
                label: const Text('Delete item'),
              ),
            ],
          );
        },
      ),
    );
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
            ),
          );
      ref.invalidate(clothingItemsProvider);
      if (mounted) {
        setState(() => _loadedNotes = false);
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
  List<OutfitSuggestion> _suggestions = const [];
  bool _loading = false;

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppShell(
      title: 'Outfits',
      child: ListView(
        padding: const EdgeInsets.all(16),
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
            onChanged: (value) => _toggle(_selectedStyles, value),
          ),
          _ChipGroup(
            label: 'Occasion',
            values: const ['office', 'date', 'travel', 'weekend', 'event'],
            selected: _selectedOccasions,
            onChanged: (value) => _toggle(_selectedOccasions, value),
          ),
          _ChipGroup(
            label: 'Season',
            values: const ['hot', 'mild', 'cold', 'rain', 'winter'],
            selected: _selectedSeasons,
            onChanged: (value) => _toggle(_selectedSeasons, value),
          ),
          _ChipGroup(
            label: 'Color mood',
            values: const ['neutral', 'dark', 'light', 'contrast', 'soft'],
            selected: _selectedColorMoods,
            onChanged: (value) => _toggle(_selectedColorMoods, value),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _noteController,
            maxLength: 120,
            decoration: const InputDecoration(
              labelText: 'Note',
              border: OutlineInputBorder(),
            ),
          ),
          FilledButton.icon(
            onPressed: _loading ? null : _generate,
            icon: _loading
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.auto_awesome_outlined),
            label: const Text('Generate outfits'),
          ),
          const SizedBox(height: 16),
          for (final suggestion in _suggestions)
            OutfitSuggestionCard(suggestion: suggestion),
        ],
      ),
    );
  }

  void _toggle(Set<String> selected, String value) {
    setState(() {
      selected.contains(value) ? selected.remove(value) : selected.add(value);
    });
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
      );
      if (mounted) {
        setState(() => _suggestions = suggestions);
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

class OutfitSuggestionCard extends ConsumerWidget {
  const OutfitSuggestionCard({required this.suggestion, super.key});

  final OutfitSuggestion suggestion;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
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

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tokens = ref.watch(codexTokensProvider);
    return AppShell(
      title: 'Settings',
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          tokens.when(
            data: (value) => ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(value == null ? 'Not signed in' : 'Signed in'),
              subtitle: Text(
                value?.chatgptAccountId ??
                    'OpenAI/ChatGPT account required for Codex workflows.',
              ),
            ),
            error: (error, stackTrace) => Text('Token read failed: $error'),
            loading: () => const LinearProgressIndicator(),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () async {
              try {
                await ref.read(codexAuthServiceProvider).signIn();
                ref.invalidate(codexTokensProvider);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Signed in with OpenAI.')),
                  );
                }
              } catch (error) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Sign-in failed: $error')),
                  );
                }
              }
            },
            icon: const Icon(Icons.login_outlined),
            label: const Text('Sign in with OpenAI'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () async {
              await ref.read(codexAuthServiceProvider).signOut();
              ref.invalidate(codexTokensProvider);
            },
            icon: const Icon(Icons.logout_outlined),
            label: const Text('Sign out'),
          ),
        ],
      ),
    );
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
