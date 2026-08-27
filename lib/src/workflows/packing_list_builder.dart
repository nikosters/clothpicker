import '../data/app_database.dart';
import '../data/wardrobe_repository.dart';

class PackingListBuilder {
  PackingListBuilder(this._wardrobe);

  final WardrobeRepository _wardrobe;

  Future<List<ClothingItem>> build({
    required String climate,
    required List<String> occasions,
    required int maxItems,
  }) async {
    final available = await _wardrobe.listClothing(
      const ClothingQuery(availability: 'available'),
    );
    final climateTerms = _climateTerms(climate);
    final occasionTerms = occasions.map((value) => value.toLowerCase()).toSet();
    final ranked =
        available.map((item) {
          final seasons = _wardrobe
              .decodeListField(item.seasonTags)
              .map((value) => value.toLowerCase())
              .toSet();
          final itemOccasions = _wardrobe
              .decodeListField(item.occasionTags)
              .map((value) => value.toLowerCase())
              .toSet();
          var score = 0;
          score += seasons.intersection(climateTerms).length * 3;
          score += itemOccasions.intersection(occasionTerms).length * 2;
          return (item: item, score: score);
        }).toList()..sort((a, b) {
          final scoreOrder = b.score.compareTo(a.score);
          return scoreOrder == 0
              ? b.item.updatedAt.compareTo(a.item.updatedAt)
              : scoreOrder;
        });

    final byCategory = <String, List<ClothingItem>>{};
    for (final candidate in ranked) {
      byCategory
          .putIfAbsent(candidate.item.category, () => [])
          .add(candidate.item);
    }
    final result = <ClothingItem>[];
    while (result.length < maxItems && byCategory.isNotEmpty) {
      for (final category in byCategory.keys.toList()) {
        final items = byCategory[category]!;
        if (items.isNotEmpty && result.length < maxItems) {
          result.add(items.removeAt(0));
        }
        if (items.isEmpty) {
          byCategory.remove(category);
        }
      }
    }
    return result;
  }

  Set<String> _climateTerms(String climate) {
    return switch (climate.toLowerCase()) {
      'cold' => {'cold', 'winter', 'fall'},
      'hot' => {'hot', 'summer'},
      'rainy' => {'rain', 'rainy', 'spring', 'fall'},
      _ => {'mild', 'spring', 'fall', 'all season'},
    };
  }
}
