import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageService {
  static const _storage =
      FlutterSecureStorage();

  static const accessTokenKey =
      'access_token';

  static const refreshTokenKey =
      'refresh_token';

  Future<void> saveTokens({
    required String access,
    required String refresh,
  }) async {
    await _storage.write(
      key: accessTokenKey,
      value: access,
    );

    await _storage.write(
      key: refreshTokenKey,
      value: refresh,
    );
  }

  Future<String?> getAccessToken() async {
    return await _storage.read(
      key: accessTokenKey,
    );
  }

  Future<void> clear() async {
    await _storage.deleteAll();
  }
}