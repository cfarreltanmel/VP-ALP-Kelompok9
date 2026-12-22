import 'package:flutter/foundation.dart';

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
}