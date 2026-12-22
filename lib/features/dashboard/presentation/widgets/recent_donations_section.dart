import 'package:flutter/material.dart';

import '../../models/dashboard_data.dart';

class RecentDonationsSection extends StatelessWidget {
  const RecentDonationsSection({super.key, required this.donations});

  final List<RecentDonation> donations;

  @override
  Widget build(BuildContext context) {
    if (donations.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Text('Belum ada riwayat donasi di perangkat ini.'),
      );
    }

    return Column(
      children: [
        for (final d in donations)
          Card(
            child: ListTile(
              title: Text(d.trackingCode),
              subtitle: Text(d.summary),
              // Ganti dengan DonationStatusBadge dari core saat sudah tersedia.
              trailing: Chip(label: Text(d.status)),
            ),
          ),
      ],
    );
  }
}