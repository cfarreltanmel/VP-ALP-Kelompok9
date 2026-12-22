/// Item draft dari POST /donations/drafts (#4).
class DraftItem {
  const DraftItem({
    required this.itemId,
    required this.name,
    required this.quantity,
    required this.unit,
  });

  final int itemId;
  final String name;
  final double quantity;
  final String unit;

  factory DraftItem.fromJson(Map<String, dynamic> json) {
    return DraftItem(
      itemId: (json['item_id'] as num?)?.toInt() ?? 0,
      name: json['name'] as String? ?? '',
      quantity: (json['quantity'] as num?)?.toDouble() ?? 0,
      unit: json['unit'] as String? ?? '',
    );
  }
}

/// Respons POST /donations/drafts (#4).
class DonationDraft {
  const DonationDraft({
    required this.donationId,
    required this.draftStatus,
    required this.items,
    required this.totalItemTypes,
    required this.nextStep,
  });

  final int donationId;
  final String draftStatus;
  final List<DraftItem> items;
  final int totalItemTypes;
  final String nextStep;

  factory DonationDraft.fromJson(Map<String, dynamic> json) {
    return DonationDraft(
      donationId: (json['donation_id'] as num?)?.toInt() ?? 0,
      draftStatus: json['draft_status'] as String? ?? '',
      items: (json['items'] as List? ?? [])
          .map((e) => DraftItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalItemTypes: (json['total_item_types'] as num?)?.toInt() ?? 0,
      nextStep: json['next_step'] as String? ?? '',
    );
  }
}

/// Body request POST /donations/drafts (#4). Hanya item_id dan quantity.
/// Tidak ada recipient_panti_id: donatur tidak memilih panti.
class DraftItemRequest {
  const DraftItemRequest({required this.itemId, required this.quantity});

  final int itemId;
  final double quantity;

  Map<String, dynamic> toJson() => {
    'item_id': itemId,
    'quantity': quantity,
  };
}