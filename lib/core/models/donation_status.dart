/// Delapan status donasi dari API Spec v1.0.
enum DonationStatus {
  draft('DRAFT', 'Draft'),
  confirmed('CONFIRMED', 'Donasi Dikonfirmasi'),
  underVerification('UNDER_VERIFICATION', 'Sedang Diverifikasi'),
  verified('VERIFIED', 'Terverifikasi'),
  allocated('ALLOCATED', 'Dialokasikan ke Panti'),
  distributed('DISTRIBUTED', 'Disalurkan ke Panti'),
  received('RECEIVED', 'Donasi Diterima'),
  rejected('REJECTED', 'Ditolak');

  const DonationStatus(this.code, this.label);

  /// Nilai string dari API, misalnya "UNDER_VERIFICATION".
  final String code;

  /// Label yang ditampilkan di UI.
  final String label;

  /// Mengubah string dari API ke enum. Mengembalikan null jika tidak dikenal,
  /// sehingga parser tidak crash bila backend menambah status baru.
  static DonationStatus? fromCode(String? code) {
    for (final status in values) {
      if (status.code == code) return status;
    }
    return null;
  }
}