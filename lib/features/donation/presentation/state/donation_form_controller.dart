import 'package:flutter/foundation.dart';
import 'dart:io';

import '../../models/donor_info.dart';
import 'package:alp_mobile_app/core/config/app_config.dart';
import 'package:alp_mobile_app/core/models/food_item.dart';
import 'package:alp_mobile_app/core/services/api_exception.dart';
import '../../data/donation_repository.dart';
import '../../models/donation_draft.dart';

class DonationFormController extends ChangeNotifier {
  DonationFormController(this._repository, this.catalog);

  final DonationRepository _repository;
  final List<FoodItem> catalog;

  final Map<int, double> _quantities = {};

  int? donationId;
  bool submitting = false;
  String? errorMessage;

  double quantityOf(int itemId) => _quantities[itemId] ?? 0;

  int get selectedCount => _quantities.length;

  File? photo;
  String? photoDescription;

  DonorInfo? donorInfo;


  /// Validasi dan simpan foto. Mengembalikan pesan error, atau null jika berhasil.
  String? setPhoto(File file) {
    final ext = file.path.split('.').last.toLowerCase();
    if (!AppConfig.allowedPhotoExtensions.contains(ext)) {
      return 'Format foto harus JPG, JPEG, PNG, atau WEBP.';
    }
    if (file.lengthSync() > AppConfig.maxPhotoBytes) {
      return 'Ukuran foto melebihi 5 MB. Ambil ulang atau pilih foto lain.';
    }
    photo = file;
    notifyListeners();
    return null;
  }

  void clearPhoto() {
    photo = null;
    notifyListeners();
  }

  void setPhotoDescription(String value) {
    final trimmed = value.trim();
    photoDescription = trimmed.isEmpty ? null : trimmed;
  }

  /// Dipanggil saat tombol "Unggah & Lanjut" ditekan. Foto opsional:
  /// jika tidak ada foto, langsung mengembalikan true.
  Future<bool> uploadPhoto() async {
    if (photo == null) return true;
    if (donationId == null) {
      errorMessage = 'Draft donasi belum dibuat.';
      notifyListeners();
      return false;
    }

    submitting = true;
    errorMessage = null;
    notifyListeners();

    try {
      await _repository.uploadPhoto(
        donationId!,
        photo!,
        description: photoDescription,
      );
      return true;
    } on ApiException catch (e) {
      errorMessage = e.message;
      return false;
    } catch (_) {
      errorMessage = 'Gagal mengunggah foto.';
      return false;
    } finally {
      submitting = false;
      notifyListeners();
    }
  }

  void setQuantity(int itemId, double qty) {
    if (qty <= 0) {
      _quantities.remove(itemId);
    } else {
      _quantities[itemId] = qty;
    }
    notifyListeners();
  }

  /// Dipanggil saat tombol "Lanjut" ditekan. Mengembalikan true jika draft berhasil dibuat.
  Future<bool> saveDraft() async {
    submitting = true;
    errorMessage = null;
    notifyListeners();

    try {
      final items = _quantities.entries
          .map((e) => DraftItemRequest(itemId: e.key, quantity: e.value))
          .toList();
      final draft = await _repository.createDraft(items);
      donationId = draft.donationId;
      return true;
    } on ApiException catch (e) {
      errorMessage = e.message;
      return false;
    } catch (_) {
      errorMessage = 'Gagal menyimpan draft.';
      return false;
    } finally {
      submitting = false;
      notifyListeners();
    }
  }

  /// Dipanggil saat tombol "Lanjut" di tahap 3 ditekan.
  Future<bool> saveDonorInfo(DonorInfoRequest request) async {
    if (donationId == null) {
      errorMessage = 'Draft donasi belum dibuat.';
      notifyListeners();
      return false;
    }

    submitting = true;
    errorMessage = null;
    notifyListeners();

    try {
      donorInfo = await _repository.updateDonorInfo(donationId!, request);
      return true;
    } on ApiException catch (e) {
      errorMessage = e.message;
      return false;
    } catch (_) {
      errorMessage = 'Gagal menyimpan info donatur.';
      return false;
    } finally {
      submitting = false;
      notifyListeners();
    }
  }
}