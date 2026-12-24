import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../models/submit_result.dart';

class DonationSuccessScreen extends StatelessWidget {
  const DonationSuccessScreen({super.key, required this.result});

  final SubmitResult result;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Donasi Terkirim')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 600),
              curve: Curves.elasticOut,
              builder: (context, value, child) =>
                  Transform.scale(scale: value, child: child),
              child: CircleAvatar(
                radius: 44,
                backgroundColor: Colors.green.shade100,
                child: Icon(
                  Icons.check_rounded,
                  size: 56,
                  color: Colors.green.shade700,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              result.message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 24),
            const Text('Nomor tracking'),
            const SizedBox(height: 4),
            SelectableText(
              result.trackingCode,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: result.trackingCode));
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Nomor tracking disalin.')),
                );
              },
              icon: const Icon(Icons.copy),
              label: const Text('Salin nomor tracking'),
            ),
            const SizedBox(height: 32),
            FilledButton(
              onPressed: () {
                // Sementara: ganti dengan route ke Tracking setelah routing siap.
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Halaman tracking belum tersambung.')),
                );
              },
              child: const Text('Lihat Tracking'),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => Navigator.of(context).popUntil((r) => r.isFirst),
              child: const Text('Kembali ke Beranda'),
            ),
          ],
        ),
      ),
    );
  }
}