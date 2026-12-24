import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../donation/presentation/screens/donation_step1_screen.dart';
import '../state/dashboard_controller.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/food_catalog_section.dart';
import '../widgets/panti_info_tabs.dart';
import '../widgets/quick_menu.dart';
import '../widgets/recent_donations_section.dart';
import '../widgets/ui_helpers.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  void _openDonation(BuildContext context) {
    final controller = context.read<DashboardController>();
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const DonationStep1Screen()))
        .then((_) => controller.load());
  }

  void _soon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Segera hadir.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<DashboardController>();
    final isDesktop = MediaQuery.sizeOf(context).width >= 900;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F6),
      appBar: isDesktop ? _buildDesktopTopNav(context) : null,
      body: RefreshIndicator(
        onRefresh: controller.load,
        child: _buildBody(context, controller, isDesktop),
      ),
      bottomNavigationBar: isDesktop
          ? null
          : NavigationBar(
        selectedIndex: 0,
        backgroundColor: Colors.white,
        onDestinationSelected: (i) {
          if (i == 1) {
            _openDonation(context);
          } else if (i > 1) {
            _soon(context);
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.volunteer_activism_outlined),
            selectedIcon: Icon(Icons.volunteer_activism),
            label: 'Donasi',
          ),
          NavigationDestination(
            icon: Icon(Icons.local_shipping_outlined),
            selectedIcon: Icon(Icons.local_shipping),
            label: 'Tracking',
          ),
          NavigationDestination(
            icon: Icon(Icons.history),
            label: 'Riwayat',
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildDesktopTopNav(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return PreferredSize(
      preferredSize: const Size.fromHeight(72),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            bottom: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.6)),
          ),
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1180),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: scheme.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(Icons.eco, color: scheme.primary, size: 22),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'KasihPangan',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: scheme.primary,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const Spacer(),
                  _NavTextButton(label: 'Beranda', isActive: true, onTap: () {}),
                  _NavTextButton(
                    label: 'Donasi',
                    onTap: () => _openDonation(context),
                  ),
                  _NavTextButton(
                    label: 'Tracking',
                    onTap: () => _soon(context),
                  ),
                  _NavTextButton(
                    label: 'Riwayat',
                    onTap: () => _soon(context),
                  ),
                  const SizedBox(width: 16),
                  IconButton(
                    onPressed: () => _soon(context),
                    icon: const Icon(Icons.notifications_none_rounded),
                    tooltip: 'Notifikasi',
                  ),
                  const SizedBox(width: 8),
                  FilledButton.icon(
                    onPressed: () => _openDonation(context),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(0, 42),
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                    ),
                    icon: const Icon(Icons.volunteer_activism, size: 18),
                    label: const Text('Mulai Donasi'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBody(
      BuildContext context, DashboardController c, bool isDesktop) {
    switch (c.state) {
      case DashboardLoadState.loading:
        return const Center(child: CircularProgressIndicator());

      case DashboardLoadState.error:
        return ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 80),
            Icon(
              Icons.cloud_off_outlined,
              size: 56,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(height: 12),
            Text(
              c.errorMessage ?? 'Terjadi kesalahan.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Center(
              child: FilledButton(
                onPressed: c.load,
                style: FilledButton.styleFrom(minimumSize: const Size(160, 44)),
                child: const Text('Coba lagi'),
              ),
            ),
          ],
        );

      case DashboardLoadState.success:
        final data = c.data!;
        final horizontalPad = isDesktop ? 24.0 : 16.0;

        return SingleChildScrollView(
          padding: EdgeInsets.only(bottom: isDesktop ? 48 : 28),
          child: Column(
            children: [
              // Bagian Hero (di desktop tetap dibatasi container)
              if (isDesktop)
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1180),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                      child: DashboardHeader(
                        statistics: data.statistics,
                        onDonate: () => _openDonation(context),
                        isDesktop: true,
                      ),
                    ),
                  ),
                )
              else
                DashboardHeader(
                  statistics: data.statistics,
                  onDonate: () => _openDonation(context),
                  isDesktop: false,
                ),

              // Konten utama dengan maxWidth agar proporsional di web
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1180),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: horizontalPad),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: isDesktop ? 32 : 56),
                        QuickMenu(
                          onDonate: () => _openDonation(context),
                          isDesktop: isDesktop,
                        ),
                        SizedBox(height: isDesktop ? 40 : 28),
                        const SectionHeader(title: 'Pangan yang dibutuhkan'),
                        const SizedBox(height: 12),
                        FoodCatalogSection(
                          items: data.donationItems,
                          onDonate: () => _openDonation(context),
                        ),
                        SizedBox(height: isDesktop ? 40 : 28),
                        if (isDesktop)
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 3,
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.stretch,
                                  children: [
                                    const SectionHeader(
                                        title: 'Kabar dari panti'),
                                    const SizedBox(height: 12),
                                    PantiInfoTabs(
                                      news: data.pantiNews,
                                      messages: data.pantiMessages,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 24),
                              Expanded(
                                flex: 2,
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.stretch,
                                  children: [
                                    const SectionHeader(
                                        title: 'Riwayat donasi Anda'),
                                    const SizedBox(height: 12),
                                    RecentDonationsSection(
                                        donations: data.recentDonations),
                                  ],
                                ),
                              ),
                            ],
                          )
                        else ...[
                          const SectionHeader(title: 'Kabar dari panti'),
                          const SizedBox(height: 8),
                          PantiInfoTabs(
                            news: data.pantiNews,
                            messages: data.pantiMessages,
                          ),
                          const SizedBox(height: 28),
                          const SectionHeader(title: 'Riwayat donasi Anda'),
                          const SizedBox(height: 8),
                          RecentDonationsSection(
                              donations: data.recentDonations),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
    }
  }
}

class _NavTextButton extends StatelessWidget {
  const _NavTextButton({
    required this.label,
    required this.onTap,
    this.isActive = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        foregroundColor: isActive ? scheme.primary : scheme.onSurfaceVariant,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
    );
  }
}