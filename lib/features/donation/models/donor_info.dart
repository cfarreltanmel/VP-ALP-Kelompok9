/// Respons PATCH /donations/{id}/donor-info (#6).
class DonorInfo {
  const DonorInfo({
    required this.displayName,
    required this.isAnonymous,
    required this.address,
    required this.deliveryMethod,
    required this.donationCenterAddress,
    this.courierTrackingUrl,
  });

  final String displayName;
  final bool isAnonymous;
  final String address;
  final String deliveryMethod;
  final String? courierTrackingUrl;

  /// Alamat dari server, read-only untuk donatur.
  final String donationCenterAddress;

  factory DonorInfo.fromJson(Map<String, dynamic> json) {
    final donor = json['donor'] as Map<String, dynamic>? ?? {};
    final delivery = json['delivery'] as Map<String, dynamic>? ?? {};
    return DonorInfo(
      displayName: donor['display_name'] as String? ?? '',
      isAnonymous: donor['is_anonymous'] as bool? ?? false,
      address: donor['address'] as String? ?? '',
      deliveryMethod: delivery['method'] as String? ?? '',
      courierTrackingUrl: delivery['courier_tracking_url'] as String?,
      donationCenterAddress: delivery['donation_center_address'] as String? ?? '',
    );
  }
}

/// Body request PATCH /donations/{id}/donor-info (#6).
class DonorInfoRequest {
  const DonorInfoRequest({
    required this.isAnonymous,
    required this.donorAddress,
    required this.deliveryMethod,
    this.donorName,
    this.courierTrackingUrl,
  });

  final bool isAnonymous;
  final String donorAddress;
  final String deliveryMethod; // SELF_DELIVERY atau ONLINE_COURIER
  final String? donorName;     // wajib jika is_anonymous == false
  final String? courierTrackingUrl; // wajib jika ONLINE_COURIER

  Map<String, dynamic> toJson() => {
    'is_anonymous': isAnonymous,
    'donor_address': donorAddress,
    'delivery_method': deliveryMethod,
    if (donorName != null) 'donor_name': donorName,
    if (courierTrackingUrl != null) 'courier_tracking_url': courierTrackingUrl,
  };
}