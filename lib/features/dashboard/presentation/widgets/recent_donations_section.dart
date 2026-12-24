import 'package:flutter/material.dart';

import '../../models/dashboard_data.dart';
import 'ui_helpers.dart';

const _stageLabels = ['Dikonfirmasi', 'Diverifikasi', 'Disalurkan', 'Diterima'];

/// Mengubah status API menjadi tahap 0 sampai 3. Mengembalikan -1 jika ditolak.
int _stageOf(String status) => switch (status) {
  'CONFIRMED' => 0,
  'UNDER_VERIFICATION' || 'VERIFIED' || 'ALLOCATED' => 1,
  'DISTRIBUTED' => 2,
  'RECEIVED' => 3,
  _ => -1,
};

class RecentDonationsSection extends StatelessWidget {
  const RecentDonationsSection({super.key, required this.donations});

  final List<RecentDonation> donations;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    if (donations.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: cardDecoration(scheme),
        child: Column(
          children: [
            Icon(Icons.history, size: 40, color: scheme.outline),
            const SizedBox(height: 8),
            Text('Belum ada riwayat donasi', style: theme.textTheme.titleSmall),
            const SizedBox(height: 4),
            Text(
              'Donasi pertama Anda akan muncul di sini.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        for (final d in donations)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _DonationCard(donation: d),
          ),
      ],
    );
  }
}

class _DonationCard extends StatelessWidget {
  const _DonationCard({required this.donation});

  final RecentDonation donation;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final stage = _stageOf(donation.status);
    final rejected = stage < 0;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: cardDecoration(scheme),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  donation.trackingCode,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                rejected ? 'Ditolak' : _stageLabels[stage],
                style: theme.textTheme.labelMedium?.copyWith(
                  color: rejected ? scheme.error : scheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            donation.summary,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall,
          ),
          if (!rejected) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                for (var i = 0; i < _stageLabels.length; i++)
                  Expanded(
                    child: Container(
                      height: 6,
                      margin: EdgeInsets.only(
                        right: i == _stageLabels.length - 1 ? 0 : 4,
                      ),
                      decoration: BoxDecoration(
                        color: i <= stage ? scheme.primary : scheme.outlineVariant,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}