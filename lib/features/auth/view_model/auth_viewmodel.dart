

import 'package:flutter/material.dart';
import 'package:platzi_app/core/services/storage_services.dart';
import 'package:platzi_app/features/auth/model/login_request_model.dart';
import 'package:platzi_app/features/auth/model/user_model.dart';
import 'package:platzi_app/features/auth/repo/auth_repo.dart';

class AuthViewModel extends ChangeNotifier {

  final AuthRepository _repository =
      AuthRepository();

  final StorageService _storage =
      StorageService();

  bool isLoading = false;

  UserModel? user;

  Future<bool> login({
    required String email,
    required String password,
  }) async {

    try {

      isLoading = true;

      notifyListeners();

      final tokenResponse =
          await _repository.login(
        request: LoginRequestModel(
          email: email,
          password: password,
        ),
      );

      await _storage.saveTokens(
        access:
            tokenResponse.accessToken,

        refresh:
            tokenResponse.refreshToken,
      );

      user =
          await _repository.getProfile(
        token:
            tokenResponse.accessToken,
      );

      return true;

    } catch (e) {

      rethrow;

    } finally {

      isLoading = false;

      notifyListeners();
    }
  }

  Future<bool> checkLogin() async {

    try {

      final token =
          await _storage.getAccessToken();

      if (token == null) {
        return false;
      }

      user =
          await _repository.getProfile(
        token: token,
      );

      notifyListeners();

      return true;

    } catch (e) {

      return false;
    }
  }

  Future<void> logout() async {

    await _storage.clear();

    user = null;

    notifyListeners();
  }
}