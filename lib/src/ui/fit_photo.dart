part of '../../main.dart';

Future<String?> _choosePhoto(
  BuildContext context, {
  ImageSource? source,
}) async {
  source ??= await showModalBottomSheet<ImageSource>(
    context: context,
    showDragHandle: true,
    builder: (context) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.photo_library_outlined),
            title: const Text('Choose from gallery'),
            onTap: () => Navigator.pop(context, ImageSource.gallery),
          ),
          ListTile(
            leading: const Icon(Icons.camera_alt_outlined),
            title: const Text('Take a photo'),
            onTap: () => Navigator.pop(context, ImageSource.camera),
          ),
        ],
      ),
    ),
  );
  if (source == null || !context.mounted) return null;
  try {
    final photo = await ImagePicker().pickImage(
      source: source,
      maxWidth: 1600,
      maxHeight: 1600,
      imageQuality: 86,
    );
    return photo?.path;
  } on PlatformException {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Could not open the photo. Check permissions or choose another image.',
          ),
        ),
      );
    }
    return null;
  }
}

class _FitPhoto extends StatelessWidget {
  const _FitPhoto({required this.path, required this.onChanged});
  final String? path;
  final ValueChanged<String?>? onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      enabled: onChanged != null,
      onTap: onChanged == null
          ? null
          : () async {
              final selection = await _choosePhoto(context);
              if (selection != null && context.mounted) onChanged!(selection);
            },
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: SizedBox(
          width: 48,
          height: 56,
          child: ColoredBox(
            color: colors.surfaceContainer,
            child: path == null
                ? const Icon(Icons.person_add_alt_1_outlined)
                : Image.file(
                    File(path!),
                    fit: BoxFit.cover,
                    cacheWidth: 160,
                    errorBuilder: (_, _, _) =>
                        const Icon(Icons.broken_image_outlined),
                  ),
          ),
        ),
      ),
      title: Text(path == null ? 'Add a fit photo' : 'Replace fit photo'),
      subtitle: Text(
        path == null
            ? 'Optional. Show how this piece sits on you. You can crop out your face.'
            : 'AI analysis sends both photos to OpenAI. Outfit suggestions use only text.',
      ),
      trailing: path == null
          ? const Icon(Icons.add)
          : IconButton(
              tooltip: 'Remove fit photo',
              onPressed: onChanged == null ? null : () => onChanged!(null),
              icon: const Icon(Icons.close),
            ),
    );
  }
}

class _FitResult extends StatelessWidget {
  const _FitResult(this.observation);
  final String? observation;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Fit estimate', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 4),
        Text(
          observation ??
              'Fit unclear. Try a photo that shows the whole garment on you.',
        ),
      ],
    );
  }
}

class _SavedFit extends StatelessWidget {
  const _SavedFit({required this.photo, required this.observation});
  final String photo;
  final String? observation;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.file(
              File(photo),
              width: 44,
              height: 56,
              cacheWidth: 160,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) =>
                  const Icon(Icons.broken_image_outlined),
            ),
          ),
          title: Text('How it fits', style: theme.textTheme.titleMedium),
          subtitle: Text('View fit photo', style: theme.textTheme.bodySmall),
          trailing: const Icon(Icons.open_in_full, size: 20),
          onTap: () => showDialog<void>(
            context: context,
            builder: (context) => Dialog.fullscreen(
              backgroundColor: Colors.black,
              child: SafeArea(
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: InteractiveViewer(
                        child: Image.file(
                          File(photo),
                          fit: BoxFit.contain,
                          errorBuilder: (_, _, _) => const Center(
                            child: Text(
                              'Photo unavailable',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                    ),
                    CloseButton(
                      color: Colors.white,
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        SelectableText(
          observation ??
              'No fit estimate yet. Edit details to analyze or replace the fit photo.',
          style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
        ),
      ],
    );
  }
}
