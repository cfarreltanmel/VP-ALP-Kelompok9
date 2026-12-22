/// Item pangan dari GET /donation-options (#3) dan GET /dashboard (#2).
class FoodItem {
  const FoodItem({
    required this.itemId,
    required this.name,
    required this.category,
    required this.unit,
  });

  final int itemId;
  final String name;
  final String category;
  final String unit;

  /// Parser defensif: field yang hilang diberi nilai aman, tidak melempar error.
  factory FoodItem.fromJson(Map<String, dynamic> json) {
    return FoodItem(
      itemId: (json['item_id'] as num?)?.toInt() ?? 0,
      name: json['name'] as String? ?? '',
      category: json['category'] as String? ?? '',
      unit: json['unit'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'item_id': itemId,
    'name': name,
    'category': category,
    'unit': unit,
  };
}