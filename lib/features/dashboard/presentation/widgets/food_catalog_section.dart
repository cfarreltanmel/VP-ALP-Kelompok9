import 'package:flutter/material.dart';

import 'package:alp_mobile_app/core/models/food_item.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../donation/presentation/widgets/food_visual.dart';

String _humanCategory(String raw) {
  switch (raw.toUpperCase()) {
    case 'SEMBAKO':
      return 'Bahan Pokok';
    case 'MAKANAN_BAHAN_KEMASAN':
      return 'Makanan Kemasan';
    default:
      final cleaned = raw.replaceAll('_', ' ').toLowerCase();
      return cleaned.isEmpty
          ? 'Pangan'
          : '${cleaned[0].toUpperCase()}${cleaned.substring(1)}';
  }
}

String _assetPathFor(String itemName) {
  final lower = itemName.toLowerCase();
  if (lower.contains('beras')) return 'assets/images/beras.jpg';
  if (lower.contains('minyak')) return 'assets/images/minyak.jpg';
  if (lower.contains('gula')) return 'assets/images/gula.jpg';
  if (lower.contains('garam')) return 'assets/images/garam.jpg';
  if (lower.contains('mi')) return 'assets/images/mie.jpg';
  if (lower.contains('kaleng')) return 'assets/images/kaleng.jpg';
  return 'assets/images/hero_donation.jpg';
}

class _PantiNeedMeta {
  const _PantiNeedMeta({
    required this.pantiName,
    required this.collected,
    required this.target,
  });

  final String pantiName;
  final int collected;
  final int target;

  int get remaining => (target - collected).clamp(0, target);
  double get progress => target == 0 ? 0 : (collected / target).clamp(0.0, 1.0);
  // Aturan konsisten: Mendesak jika pemenuhan masih di bawah 45%.
  bool get isUrgent => progress < 0.45;
}

class FoodCatalogSection extends StatelessWidget {
  const FoodCatalogSection({
    super.key,
    required this.items,
    required this.onDonate,
  });

  final List<FoodItem> items;
  final VoidCallback onDonate;

  static const _mockNeeds = [
    _PantiNeedMeta(pantiName: 'Panti Asuhan Harapan', collected: 18, target: 50),
    _PantiNeedMeta(pantiName: 'Panti Cahaya Kasih', collected: 21, target: 30),
    _PantiNeedMeta(pantiName: 'Rumah Singgah Mulia', collected: 10, target: 40),
    _PantiNeedMeta(pantiName: 'Panti Nurul Iman', collected: 16, target: 20),
    _PantiNeedMeta(pantiName: 'Panti Asuhan Sejahtera', collected: 42, target: 100),
    _PantiNeedMeta(pantiName: 'Yayasan Bintang Kecil', collected: 28, target: 48),
  ];

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 24),
        child: Text(
          'Belum ada kebutuhan pangan yang terbuka saat ini.',
          style: TextStyle(color: AppTheme.inkMuted),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = width >= 960 ? 3 : (width >= 600 ? 2 : 1);

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: items.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            mainAxisExtent: 332,
          ),
          itemBuilder: (context, i) => _PantiNeedCard(
            item: items[i],
            meta: _mockNeeds[i % _mockNeeds.length],
            onDonate: onDonate,
          ),
        );
      },
    );
  }
}

class _PantiNeedCard extends StatelessWidget {
  const _PantiNeedCard({
    required this.item,
    required this.meta,
    required this.onDonate,
  });

  final FoodItem item;
  final _PantiNeedMeta meta;
  final VoidCallback onDonate;

  @override
  Widget build(BuildContext context) {
    final categoryLabel = _humanCategory(item.category);
    final percent = (meta.progress * 100).round();

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppTheme.warmSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.hairline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 136,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  _assetPathFor(item.name),
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Container(
                    color: const Color(0xFFF2EFE7),
                    child: Center(
                      child: Container(
                        width: 56,
                        height: 56,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          foodIconFor(item.name),
                          size: 28,
                          color: AppTheme.forestGreen,
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.94),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      categoryLabel,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.forestGreen,
                      ),
                    ),
                  ),
                ),
                if (meta.isUrgent)
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.terracotta,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: const Text(
                        'Mendesak',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 14,
                        color: AppTheme.mutedSage,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          meta.pantiName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.mutedSage,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.inkDark,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: meta.progress,
                      minHeight: 7,
                      backgroundColor: const Color(0xFFEBE7DD),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        meta.isUrgent
                            ? AppTheme.terracotta
                            : AppTheme.forestGreen,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Terkumpul ${meta.collected}/${meta.target} ${item.unit}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.inkDark,
                        ),
                      ),
                      Text(
                        'Kurang ${meta.remaining} ${item.unit}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: meta.isUrgent
                              ? AppTheme.terracotta
                              : AppTheme.inkMuted,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '$percent% terpenuhi',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppTheme.inkMuted,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      FilledButton(
                        onPressed: onDonate,
                        style: FilledButton.styleFrom(
                          backgroundColor: AppTheme.forestGreen,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(0, 38),
                          padding: const EdgeInsets.symmetric(horizontal: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                        child: const Text(
                          'Bantu Sekarang',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}