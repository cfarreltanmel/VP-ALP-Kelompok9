import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../state/donation_form_controller.dart';
import 'donation_step3_screen.dart';

class DonationStep2Screen extends StatefulWidget {
  const DonationStep2Screen({super.key});

  @override
  State<DonationStep2Screen> createState() => _DonationStep2ScreenState();
}

class _DonationStep2ScreenState extends State<DonationStep2Screen> {
  final _picker = ImagePicker();
  final _descController = TextEditingController();

  @override
  void dispose() {
    _descController.dispose();
    super.dispose();
  }

  Future<void> _pick(ImageSource source) async {
    final picked = await _picker.pickImage(
      source: source,
      imageQuality: 85, // kompresi agar foto kamera tidak melebihi 5 MB
      maxWidth: 1920,
    );
    if (picked == null || !mounted) return;

    final error = context.read<DonationFormController>().setPhoto(File(picked.path));
    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
    }
  }

  Future<void> _next() async {
    final form = context.read<DonationFormController>();
    form.setPhotoDescription(_descController.text);

    final ok = await form.uploadPhoto();
    if (!ok || !mounted) return;
    _goToStep3();
  }

  void _goToStep3() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ChangeNotifierProvider.value(
          value: context.read<DonationFormController>(),
          child: const DonationStep3Screen(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final form = context.watch<DonationFormController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Foto Barang (2/4)')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (form.photo != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(form.photo!, height: 240, fit: BoxFit.cover),
            ),
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: form.clearPhoto,
              icon: const Icon(Icons.delete_outline),
              label: const Text('Hapus foto'),
            ),
          ] else
            Container(
              height: 240,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Theme.of(context).dividerColor),
              ),
              child: const Text('Belum ada foto (opsional)'),
            ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _pick(ImageSource.camera),
                  icon: const Icon(Icons.photo_camera),
                  label: const Text('Kamera'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _pick(ImageSource.gallery),
                  icon: const Icon(Icons.photo_library),
                  label: const Text('Galeri'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _descController,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Keterangan (opsional)',
              hintText: 'Contoh: Kemasan beras masih utuh',
              border: OutlineInputBorder(),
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
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: form.submitting ? null : _goToStep3,
                  child: const Text('Lewati'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: form.submitting ? null : _next,
                  child: form.submitting
                      ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                      : const Text('Unggah & Lanjut'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}