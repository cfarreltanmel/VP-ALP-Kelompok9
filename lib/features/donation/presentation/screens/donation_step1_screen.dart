import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:alp_mobile_app/core/models/food_item.dart';
import 'package:alp_mobile_app/core/services/api_client.dart';
import 'package:alp_mobile_app/core/services/catalog_service.dart';
import 'package:alp_mobile_app/core/di/service_locator.dart';
import '../../data/donation_repository.dart';
import '../state/donation_form_controller.dart';
import 'package:alp_mobile_app/features/donation/presentation/screens/donation_step2_screen.dart';

class DonationStep1Screen extends StatefulWidget {
  const DonationStep1Screen({super.key});

  @override
  State<DonationStep1Screen> createState() => _DonationStep1ScreenState();
}

class _DonationStep1ScreenState extends State<DonationStep1Screen> {
  late final Future<List<FoodItem>> _catalogFuture;

  @override
  void initState() {
    super.initState();
    _catalogFuture = CatalogService(sl<ApiClient>()).getItems();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<FoodItem>>(
      future: _catalogFuture,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        if (snap.hasError || snap.data == null) {
          return const Scaffold(
            body: Center(child: Text('Gagal memuat katalog pangan.')),
          );
        }
        return ChangeNotifierProvider(
          create: (_) => DonationFormController(
            DonationRepository(sl<ApiClient>()),
            snap.data!,
          ),
          child: const _Step1Body(),
        );
      },
    );
  }
}

class _Step1Body extends StatelessWidget {
  const _Step1Body();

  @override
  Widget build(BuildContext context) {
    final form = context.watch<DonationFormController>();
    final grouped = <String, List<FoodItem>>{};
    for (final item in form.catalog) {
      grouped.putIfAbsent(item.category, () => []).add(item);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Pilih Donasi (1/4)')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final entry in grouped.entries) ...[
            Padding(
              padding: const EdgeInsets.only(top: 12, bottom: 4),
              child: Text(entry.key, style: Theme.of(context).textTheme.titleMedium),
            ),
            for (final item in entry.value)
              _QuantityRow(
                key: ValueKey(item.itemId),
                item: item,
                quantity: form.quantityOf(item.itemId),
                onChanged: (q) => form.setQuantity(item.itemId, q),
              ),
          ],
          if (form.errorMessage != null) ...[
            const SizedBox(height: 16),
            Text(
              form.errorMessage!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: form.submitting ? null : () => _onNext(context, form),
            child: form.submitting
                ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
                : Text('Lanjut (${form.selectedCount} jenis dipilih)'),
          ),
        ),
      ),
    );
  }

  Future<void> _onNext(BuildContext context, DonationFormController form) async {
    if (form.selectedCount == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pilih minimal satu barang dengan jumlah lebih dari 0.')),
      );
      return;
    }

    final ok = await form.saveDraft();
    if (!ok || !context.mounted) return;

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ChangeNotifierProvider.value(
          value: form,
          child: const DonationStep2Screen(),
        ),
      ),
    );
  }
}

class _QuantityRow extends StatelessWidget {
  const _QuantityRow({
    super.key,
    required this.item,
    required this.quantity,
    required this.onChanged,
  });

  final FoodItem item;
  final double quantity;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(item.name),
      subtitle: Text('Satuan: ${item.unit}'),
      trailing: SizedBox(
        width: 96,
        child: TextFormField(
          initialValue: quantity > 0 ? quantity.toString() : '',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            hintText: '0',
            suffixText: item.unit,
            isDense: true,
          ),
          onChanged: (value) {
            final parsed = double.tryParse(value.replaceAll(',', '.')) ?? 0;
            onChanged(parsed);
          },
        ),
      ),
    );
  }
}