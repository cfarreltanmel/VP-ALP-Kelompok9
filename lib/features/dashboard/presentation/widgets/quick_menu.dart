import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class QuickMenu extends StatelessWidget {
  const QuickMenu({
    super.key,
    required this.onDonate,
    this.isDesktop = false,
  });

  final VoidCallback onDonate;
  final bool isDesktop;

  void _soon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Segera hadir.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = [
      (
      'Kirim Donasi',
      'Pilih bahan pangan',
      Icons.volunteer_activism_outlined,
      onDonate
      ),
      (
      'Lacak Bantuan',
      'Pantau kurir real-time',
      Icons.local_shipping_outlined,
          () => _soon(context)
      ),
      (
      'Daftar Panti',
      'Lihat kebutuhan mendesak',
      Icons.home_work_outlined,
          () => _soon(context)
      ),
      (
      'Laporan',
      'Bukti penyaluran resmi',
      Icons.receipt_long_outlined,
          () => _soon(context)
      ),
    ];

    return Container(
      padding: EdgeInsets.symmetric(vertical: isDesktop ? 16 : 12),
      decoration: const BoxDecoration(
        border: Border.symmetric(
          horizontal: BorderSide(color: AppTheme.hairline),
        ),
      ),
      child: Row(
        children: [
          for (int i = 0; i < items.length; i++) ...[
            Expanded(
              child: _InteractiveMenuItem(
                title: items[i].$1,
                subtitle: items[i].$2,
                icon: items[i].$3,
                onTap: items[i].$4,
                isDesktop: isDesktop,
              ),
            ),
            if (isDesktop && i < items.length - 1) const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }
}

class _InteractiveMenuItem extends StatefulWidget {
  const _InteractiveMenuItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
    required this.isDesktop,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;
  final bool isDesktop;

  @override
  State<_InteractiveMenuItem> createState() => _InteractiveMenuItemState();
}

class _InteractiveMenuItemState extends State<_InteractiveMenuItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: EdgeInsets.symmetric(
            horizontal: widget.isDesktop ? 16 : 8,
            vertical: widget.isDesktop ? 14 : 10,
          ),
          decoration: BoxDecoration(
            color: _hovered
                ? AppTheme.mutedSage.withValues(alpha: 0.10)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            crossAxisAlignment: widget.isDesktop
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: widget.isDesktop
                    ? MainAxisAlignment.spaceBetween
                    : MainAxisAlignment.center,
                children: [
                  Icon(
                    widget.icon,
                    color: _hovered
                        ? AppTheme.forestGreen
                        : AppTheme.mutedSage,
                    size: 26,
                  ),
                  if (widget.isDesktop)
                    AnimatedOpacity(
                      duration: const Duration(milliseconds: 160),
                      opacity: _hovered ? 1.0 : 0.35,
                      child: const Icon(
                        Icons.arrow_forward_rounded,
                        size: 16,
                        color: AppTheme.forestGreen,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                widget.title,
                textAlign: widget.isDesktop ? TextAlign.start : TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: AppTheme.inkDark,
                ),
              ),
              if (widget.isDesktop) ...[
                const SizedBox(height: 2),
                Text(
                  widget.subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.inkMuted,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}