/// Respons POST /donations/{id}/submit (#7).
class SubmitResult {
  const SubmitResult({
    required this.donationId,
    required this.trackingCode,
    required this.donorToken,
    required this.status,
    required this.submittedAt,
    required this.message,
  });

  final int donationId;
  final String trackingCode;
  final String donorToken;
  final String status;
  final DateTime? submittedAt;
  final String message;

  factory SubmitResult.fromJson(Map<String, dynamic> json) {
    return SubmitResult(
      donationId: (json['donation_id'] as num?)?.toInt() ?? 0,
      trackingCode: json['tracking_code'] as String? ?? '',
      donorToken: json['donor_token'] as String? ?? '',
      status: json['status'] as String? ?? '',
      submittedAt: DateTime.tryParse(json['submitted_at'] as String? ?? ''),
      message: json['message'] as String? ?? '',
    );
  }
}