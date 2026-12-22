import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Penyimpanan token. access_token untuk admin/panti, donor_token untuk riwayat donatur.
class TokenStorage {
  TokenStorage({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  static const _accessTokenKey = 'access_token';
  static const _donorTokenKey = 'donor_token';
  static const _userRoleKey = 'user_role';
  static const _userNameKey = 'user_name';

  Future<String?> readAccessToken() => _storage.read(key: _accessTokenKey);

  Future<void> saveAccessToken(String token) =>
      _storage.write(key: _accessTokenKey, value: token);

  Future<String?> readDonorToken() => _storage.read(key: _donorTokenKey);

  Future<void> saveDonorToken(String token) =>
      _storage.write(key: _donorTokenKey, value: token);

  Future<void> saveUserProfile({required String role, required String name}) async {
    await _storage.write(key: _userRoleKey, value: role);
    await _storage.write(key: _userNameKey, value: name);
  }

  Future<String?> readUserRole() => _storage.read(key: _userRoleKey);

  Future<String?> readUserName() => _storage.read(key: _userNameKey);

  /// Menghapus sesi admin/panti saja. Token donatur tetap dipertahankan.
  Future<void> clearAccessSession() async {
    await _storage.delete(key: _accessTokenKey);
    await _storage.delete(key: _userRoleKey);
    await _storage.delete(key: _userNameKey);
  }
}