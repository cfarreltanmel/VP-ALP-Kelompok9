import 'package:flutter/material.dart';

import 'package:alp_mobile_app/core/models/food_item.dart';

class FoodCatalogSection extends StatelessWidget {
  const FoodCatalogSection({super.key, required this.items});

  final List<FoodItem> items;

  static const _categoryNames = {
    'SEMBAKO': 'Sembako',
    'MAKANAN_BAHAN_KEMASAN': 'Makanan/Bahan Kemasan',
  };

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Text('Belum ada pangan yang dapat didonasikan.'),
      );
    }

    final grouped = <String, List<FoodItem>>{};
    for (final item in items) {
      grouped.putIfAbsent(item.category, () => []).add(item);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final entry in grouped.entries) ...[
          Padding(
            padding: const EdgeInsets.only(top: 12, bottom: 4),
            child: Text(
              _categoryNames[entry.key] ?? entry.key,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          for (final item in entry.value)
            ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              title: Text(item.name),
              trailing: Text(item.unit),
            ),
        ],
      ],
    );
  }
}