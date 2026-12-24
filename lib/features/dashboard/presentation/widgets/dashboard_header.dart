import 'package:flutter/material.dart';
import '../../models/dashboard_data.dart';
import '../../../../core/theme/app_theme.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({
    super.key,
    required this.statistics,
    required this.onDonate,
    this.isDesktop = false,
  });

  final Statistics statistics;
  final VoidCallback onDonate;
  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    final textContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'DONASI PANGAN LANGSUNG',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.4,
            color: AppTheme.terracotta,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'Setiap hidangan\nberawal dari kepedulian.',
          style: TextStyle(
            fontSize: isDesktop ? 46 : 32,
            height: 1.12,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.8,
            color: AppTheme.forestGreen,
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Pilih kebutuhan pangan spesifik dari panti asuhan mitra, pantau pengirimannya, dan lihat langsung dampaknya.',
          style: TextStyle(
            fontSize: 16,
            height: 1.6,
            color: AppTheme.inkMuted,
          ),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton(
              onPressed: onDonate,
              style: FilledButton.styleFrom(
                minimumSize: const Size(0, 52),
                padding: const EdgeInsets.symmetric(horizontal: 28),
              ),
              child: const Text('Mulai Berdonasi'),
            ),
            TextButton.icon(
              onPressed: () {},
              style: TextButton.styleFrom(
                foregroundColor: AppTheme.forestGreen,
                minimumSize: const Size(0, 52),
                padding: const EdgeInsets.symmetric(horizontal: 16),
              ),
              icon: const Icon(Icons.play_circle_outline),
              label: const Text(
                'Lihat cara kerja',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        const SizedBox(height: 36),
        // Statistik minimalis tanpa kotak (editorial inline)
        Row(
          children: [
            _MinimalStat(
              value: '${statistics.donationsDistributed}+',
              label: 'Paket tersalurkan',
            ),
            const SizedBox(width: 32),
            _MinimalStat(
              value: '${statistics.peopleHelped}+',
              label: 'Penerima manfaat',
            ),
          ],
        ),
      ],
    );

    final photoVisual = AspectRatio(
      aspectRatio: isDesktop ? 4 / 3 : 16 / 10,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              // Ganti dengan foto asli aktivitas penyaluran pangan
              'assets/images/hero_donation.jpg',
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                color: const Color(0xFFE6E1D6),
                child: const Center(
                  child: Icon(
                    Icons.photo_camera_outlined,
                    size: 40,
                    color: AppTheme.mutedSage,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.92),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                children: [
                  Icon(Icons.verified_outlined,
                      size: 18, color: AppTheme.forestGreen),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Penyaluran terakhir: Panti Asuhan Harapan • 2 hari lalu',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.inkDark,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );

    if (isDesktop) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 28),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(flex: 5, child: textContent),
            const SizedBox(width: 48),
            Expanded(flex: 5, child: photoVisual),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          textContent,
          const SizedBox(height: 28),
          photoVisual,
        ],
      ),
    );
  }
}

class _MinimalStat extends StatelessWidget {
  const _MinimalStat({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w800,
            color: AppTheme.forestGreen,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(fontSize: 13, color: AppTheme.inkMuted),
        ),
      ],
    );
  }
}