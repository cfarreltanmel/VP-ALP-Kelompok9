import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:alp_mobile_app/core/di/service_locator.dart';
import 'package:alp_mobile_app/core/services/api_client.dart';
import 'package:alp_mobile_app/core/services/catalog_service.dart';
import '../../models/donor_info.dart';
import '../state/donation_form_controller.dart';
import 'donation_step4_screen.dart';

class DonationStep3Screen extends StatefulWidget {
  const DonationStep3Screen({super.key});

  @override
  State<DonationStep3Screen> createState() => _DonationStep3ScreenState();
}

class _DonationStep3ScreenState extends State<DonationStep3Screen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _courierCtrl = TextEditingController();
  late final Future<String> _centerAddressFuture;

  bool _isAnonymous = false;
  String _deliveryMethod = 'SELF_DELIVERY';

  @override
  void initState() {
    super.initState();
    _centerAddressFuture =
        CatalogService(sl<ApiClient>()).getDonationCenterAddress();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _addressCtrl.dispose();
    _courierCtrl.dispose();
    super.dispose();
  }

  String? _validateCourierUrl(String? value) {
    if (_deliveryMethod != 'ONLINE_COURIER') return null;
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Tautan kurir wajib diisi.';
    final uri = Uri.tryParse(text);
    final isValid = uri != null &&
        (uri.scheme == 'http' || uri.scheme == 'https') &&
        uri.host.isNotEmpty;
    return isValid ? null : 'Masukkan tautan yang valid (http/https).';
  }

  Future<void> _next() async {
    if (!_formKey.currentState!.validate()) return;

    final form = context.read<DonationFormController>();
    final request = DonorInfoRequest(
      isAnonymous: _isAnonymous,
      donorName: _isAnonymous ? null : _nameCtrl.text.trim(),
      donorAddress: _addressCtrl.text.trim(),
      deliveryMethod: _deliveryMethod,
      courierTrackingUrl: _deliveryMethod == 'ONLINE_COURIER'
          ? _courierCtrl.text.trim()
          : null,
    );

    final ok = await form.saveDonorInfo(request);
    if (!ok || !mounted) return;

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ChangeNotifierProvider.value(
          value: form,
          child: const DonationStep4Screen(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final form = context.watch<DonationFormController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Info Donatur (3/4)')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Donasi sebagai anonim'),
              value: _isAnonymous,
              onChanged: (v) => setState(() => _isAnonymous = v),
            ),
            if (!_isAnonymous) ...[
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Nama donatur',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'Nama wajib diisi.' : null,
              ),
              const SizedBox(height: 16),
            ],
            TextFormField(
              controller: _addressCtrl,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Alamat donatur',
                border: OutlineInputBorder(),
              ),
              validator: (v) =>
              (v == null || v.trim().isEmpty) ? 'Alamat wajib diisi.' : null,
            ),
            const SizedBox(height: 24),
            Text('Cara pengiriman',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'SELF_DELIVERY', label: Text('Antar Sendiri')),
                ButtonSegment(value: 'ONLINE_COURIER', label: Text('Ojek Online')),
              ],
              selected: {_deliveryMethod},
              onSelectionChanged: (s) =>
                  setState(() => _deliveryMethod = s.first),
            ),
            if (_deliveryMethod == 'ONLINE_COURIER') ...[
              const SizedBox(height: 16),
              TextFormField(
                controller: _courierCtrl,
                keyboardType: TextInputType.url,
                decoration: const InputDecoration(
                  labelText: 'Tautan pengiriman/kurir',
                  border: OutlineInputBorder(),
                ),
                validator: _validateCourierUrl,
              ),
            ],
            const SizedBox(height: 24),
            FutureBuilder<String>(
              future: _centerAddressFuture,
              builder: (context, snap) => InputDecorator(
                decoration: const InputDecoration(
                  labelText: 'Alamat penerimaan KasihPangan',
                  border: OutlineInputBorder(),
                ),
                child: Text(
                  snap.connectionState == ConnectionState.done
                      ? (snap.data ?? '-')
                      : 'Memuat alamat...',
                ),
              ),
            ),
            if (form.errorMessage != null) ...[
              const SizedBox(height: 16),
              Text(
                form.errorMessage!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: form.submitting ? null : _next,
            child: form.submitting
                ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
                : const Text('Lanjut'),
          ),
        ),
      ),
    );
  }
}