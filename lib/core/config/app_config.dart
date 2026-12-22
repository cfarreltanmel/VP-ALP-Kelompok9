class AppConfig {
  AppConfig._();

  /// Base URL server. Ganti `<domain-kasihpangan>` dengan domain server asli,
  /// atau override saat run: --dart-define=BASE_URL=https://domain.id/api/v1
  static const String baseUrl = String.fromEnvironment(
    'BASE_URL',
    defaultValue: 'https://<domain-kasihpangan>/api/v1',
  );

  /// Mock mode: data dari contoh API Spec v1.0 (tanpa backend).
  /// Matikan dengan: --dart-define=USE_MOCK_API=false
  static const bool useMockApi =
  bool.fromEnvironment('USE_MOCK_API', defaultValue: true);

  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 30);

  /// Batas foto donasi sesuai rekomendasi spesifikasi (5 MB).
  static const int maxPhotoBytes = 5 * 1024 * 1024;
  static const List<String> allowedPhotoExtensions = [
    'jpg',
    'jpeg',
    'png',
    'webp',
  ];
}