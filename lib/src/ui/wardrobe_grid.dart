part of '../../main.dart';

const _categories = <String?, String>{
  null: 'All',
  'top': 'Tops',
  'bottom': 'Bottoms',
  'dress': 'Dresses',
  'outerwear': 'Outerwear',
  'shoes': 'Shoes',
  'accessory': 'Accessories',
};

class _CategoryStrip extends StatelessWidget {
  const _CategoryStrip({required this.selected, required this.onSelect});
  final String? selected;
  final ValueChanged<String?> onSelect;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final scale = MediaQuery.textScalerOf(context).scale(12) / 12;
    return SizedBox(
      height: 89 + 19 * scale,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(10, 6, 10, 8),
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 6),
        itemBuilder: (context, index) {
          final category = _categories.entries.elementAt(index);
          final active = category.key == selected;
          return Semantics(
            selected: active,
            button: true,
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => onSelect(category.key),
              child: Column(
                children: [
                  Container(
                    width: 68,
                    height: 68,
                    padding: const EdgeInsets.all(2.5),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: active
                          ? const LinearGradient(
                              begin: Alignment.bottomLeft,
                              end: Alignment.topRight,
                              colors: [
                                Color(0xffffad29),
                                Color(0xffee236c),
                                Color(0xff8336e9),
                              ],
                            )
                          : null,
                    ),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(width: 3, color: colors.surface),
                        color: colors.surfaceContainer,
                      ),
                      child: Center(
                        child: category.key == null
                            ? const Icon(Icons.grid_view_rounded, size: 28)
                            : CustomPaint(
                                size: const Size.square(34),
                                painter: _GarmentIcon(
                                  category.key!,
                                  colors.onSurface,
                                ),
                              ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    category.value,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: active ? FontWeight.w700 : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// Each category uses the actual garment outline so the strip is legible
// even before there are photos in the collection.
class _GarmentIcon extends CustomPainter {
  const _GarmentIcon(this.category, this.color);
  final String category;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final pen = Paint()
      ..color = color
      ..strokeWidth = 1.65
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    final path = Path();
    switch (category) {
      case 'top':
        path
          ..moveTo(12, 5)
          ..quadraticBezierTo(17, 12, 22, 5)
          ..lineTo(31, 10)
          ..lineTo(28, 17)
          ..lineTo(25, 15)
          ..lineTo(25, 29)
          ..lineTo(9, 29)
          ..lineTo(9, 15)
          ..lineTo(6, 17)
          ..lineTo(3, 10)
          ..close();
      case 'bottom':
        path
          ..moveTo(10, 4)
          ..lineTo(24, 4)
          ..lineTo(27, 30)
          ..lineTo(19, 30)
          ..lineTo(17, 14)
          ..lineTo(15, 30)
          ..lineTo(7, 30)
          ..close()
          ..moveTo(10, 8)
          ..lineTo(24, 8)
          ..moveTo(17, 8)
          ..lineTo(17, 11);
      case 'dress':
        path
          ..moveTo(12, 4)
          ..lineTo(14, 4)
          ..quadraticBezierTo(17, 11, 20, 4)
          ..lineTo(22, 4)
          ..lineTo(23, 11)
          ..lineTo(21, 15)
          ..lineTo(28, 29)
          ..quadraticBezierTo(17, 32, 6, 29)
          ..lineTo(13, 15)
          ..lineTo(11, 11)
          ..close()
          ..moveTo(13, 15)
          ..lineTo(21, 15);
      case 'outerwear':
        path
          ..moveTo(12, 5)
          ..lineTo(22, 5)
          ..lineTo(28, 9)
          ..lineTo(31, 26)
          ..lineTo(26, 27)
          ..lineTo(24, 15)
          ..lineTo(24, 30)
          ..lineTo(10, 30)
          ..lineTo(10, 15)
          ..lineTo(8, 27)
          ..lineTo(3, 26)
          ..lineTo(6, 9)
          ..close()
          ..moveTo(12, 5)
          ..lineTo(17, 15)
          ..lineTo(22, 5)
          ..moveTo(17, 15)
          ..lineTo(17, 30);
      case 'shoes':
        path
          ..moveTo(3, 23)
          ..lineTo(4, 13)
          ..quadraticBezierTo(10, 18, 14, 10)
          ..lineTo(22, 17)
          ..quadraticBezierTo(31, 18, 31, 23)
          ..lineTo(31, 25)
          ..lineTo(3, 25)
          ..close()
          ..moveTo(4, 21)
          ..lineTo(30, 21)
          ..moveTo(16, 13)
          ..lineTo(14, 15)
          ..moveTo(19, 15)
          ..lineTo(17, 17);
      case 'accessory':
        path
          ..moveTo(7, 12)
          ..lineTo(27, 12)
          ..lineTo(29, 29)
          ..lineTo(5, 29)
          ..close()
          ..moveTo(12, 15)
          ..lineTo(12, 10)
          ..cubicTo(12, 2, 22, 2, 22, 10)
          ..lineTo(22, 15);
    }
    canvas.drawPath(path, pen);
  }

  @override
  bool shouldRepaint(_GarmentIcon old) =>
      old.category != category || old.color != color;
}

class _GarmentTile extends ConsumerWidget {
  const _GarmentTile({required this.item});
  final ClothingItem item;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final failed = item.backgroundRemovalStatus == 'failed';
    final busy = const {
      'queued',
      'processing',
    }.contains(item.backgroundRemovalStatus);
    return Semantics(
      label: item.name,
      button: true,
      child: GestureDetector(
        onTap: () => context.push('/clothing/${item.id}'),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Hero(
              tag: 'clothing-${item.id}',
              child: _GarmentPhoto(item: item, thumbnail: true),
            ),
            if (busy || failed)
              Positioned(
                top: 0,
                right: 0,
                child: IconButton(
                  tooltip: failed
                      ? 'Retry background removal'
                      : 'Removing background',
                  onPressed: failed
                      ? () => ref
                            .read(backgroundRemovalQueueProvider)
                            .retryNow(item.id)
                      : null,
                  icon: CircleAvatar(
                    radius: 14,
                    backgroundColor: Theme.of(context).colorScheme.surface,
                    child: failed
                        ? Icon(
                            Icons.refresh,
                            size: 18,
                            color: Theme.of(context).colorScheme.error,
                          )
                        : const SizedBox.square(
                            dimension: 14,
                            child: CircularProgressIndicator(strokeWidth: 1.5),
                          ),
                  ),
                ),
              ),
            if (item.availability != 'available' || item.archivedAt != null)
              Positioned(
                bottom: 6,
                left: 6,
                child: Material(
                  borderRadius: BorderRadius.circular(6),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 3,
                    ),
                    child: Text(
                      item.archivedAt != null ? 'Archived' : item.availability,
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _GarmentPhoto extends StatelessWidget {
  const _GarmentPhoto({required this.item, this.thumbnail = false});
  final ClothingItem item;
  final bool thumbnail;

  @override
  Widget build(BuildContext context) {
    final cutout = item.imagePathCutout;
    final path =
        cutout ??
        (thumbnail ? item.thumbnailPath : null) ??
        item.imagePathOriginal;
    return ColoredBox(
      color: Theme.of(context).colorScheme.surfaceContainer,
      child: Image.file(
        File(path),
        cacheWidth: thumbnail ? 420 : null,
        fit: cutout != null || !thumbnail ? BoxFit.contain : BoxFit.cover,
        errorBuilder: (_, _, _) => path == item.imagePathOriginal
            ? const Icon(Icons.image_not_supported_outlined)
            : Image.file(
                File(item.imagePathOriginal),
                fit: BoxFit.contain,
                cacheWidth: thumbnail ? 420 : null,
                errorBuilder: (_, _, _) =>
                    const Icon(Icons.image_not_supported_outlined),
              ),
      ),
    );
  }
}
