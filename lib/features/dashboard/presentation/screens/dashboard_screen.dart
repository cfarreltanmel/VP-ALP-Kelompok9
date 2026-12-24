import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../widgets/hero_banner.dart';
import '../state/dashboard_controller.dart';
import '../widgets/food_catalog_section.dart';
import '../widgets/panti_info_tabs.dart';
import '../widgets/recent_donations_section.dart';
import '../widgets/statistics_row.dart';
import '../../../donation/presentation/screens/donation_step1_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<DashboardController>();

    return Scaffold(
      appBar: AppBar(title: const Text('KasihPangan')),
      body: RefreshIndicator(
        onRefresh: controller.load,
        child: _buildBody(context, controller),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openDonation(context),
        icon: const Icon(Icons.volunteer_activism),
        label: const Text('Donasi Sekarang'),
      ),
    );
  }

  Widget _buildBody(BuildContext context, DashboardController c) {
    switch (c.state) {
      case DashboardLoadState.loading:
        return const Center(child: CircularProgressIndicator());

      case DashboardLoadState.error:
      // ListView agar pull-to-refresh tetap berfungsi.
        return ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 80),
            Text(
              c.errorMessage ?? 'Terjadi kesalahan.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Center(
              child: FilledButton(
                onPressed: c.load,
                child: const Text('Coba lagi'),
              ),
            ),
          ],
        );

      case DashboardLoadState.success:
        final data = c.data!;
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            HeroBanner(onDonate: () => _openDonation(context)),
            const SizedBox(height: 20),
            StatisticsRow(statistics: data.statistics),
            const SizedBox(height: 24),
            Text('Pangan yang dapat didonasikan',
                style: Theme.of(context).textTheme.titleLarge),
            FoodCatalogSection(items: data.donationItems),
            const SizedBox(height: 24),
            PantiInfoTabs(
              news: data.pantiNews,
              messages: data.pantiMessages,
            ),
            const SizedBox(height: 24),
            Text('Riwayat Donasi',
                style: Theme.of(context).textTheme.titleLarge),
            RecentDonationsSection(donations: data.recentDonations),
            const SizedBox(height: 80), // ruang untuk FAB
          ],
        );
    }
  }

  void _openDonation(BuildContext context) {
    final controller = context.read<DashboardController>();
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const DonationStep1Screen()))
        .then((_) => controller.load());
  }
}