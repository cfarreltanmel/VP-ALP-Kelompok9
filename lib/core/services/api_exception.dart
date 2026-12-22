import 'package:dio/dio.dart';

class ApiException implements Exception {
  const ApiException({required this.message, this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() => 'ApiException($statusCode): $message';

  /// Mengubah DioException menjadi pesan yang siap ditampilkan di UI.
  /// Prioritas: pesan dari server (field "error"), lalu pesan fallback berdasarkan status.
  factory ApiException.fromDioException(DioException e) {
    final status = e.response?.statusCode;
    final data = e.response?.data;

    String? serverMessage;
    if (data is Map && data['error'] is String) {
      serverMessage = data['error'] as String;
    }

    return ApiException(
      statusCode: status,
      message: serverMessage ?? _fallbackMessage(status, e.type),
    );
  }

  static String _fallbackMessage(int? status, DioExceptionType type) {
    switch (type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Koneksi ke server terlalu lama. Coba lagi.';
      case DioExceptionType.connectionError:
        return 'Tidak dapat terhubung ke server. Periksa koneksi internet Anda.';
      default:
        break;
    }

    return switch (status) {
      400 => 'Data yang dikirim belum valid.',
      401 => 'Sesi berakhir. Silakan login kembali.',
      403 => 'Anda tidak memiliki akses.',
      404 => 'Data tidak ditemukan.',
      409 => 'Data sudah berubah. Muat ulang halaman.',
      413 => 'Ukuran file melebihi batas (maksimal 5 MB).',
      415 => 'Format file tidak didukung.',
      422 => 'Data tidak dapat diproses.',
      500 => 'Terjadi kesalahan pada server.',
      503 => 'Server sedang tidak dapat melayani. Coba lagi nanti.',
      _ => 'Terjadi kesalahan. Coba lagi.',
    };
  }
}