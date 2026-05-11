import '../model/login_request_model.dart';
import '../model/token_model.dart';
import '../model/user_model.dart';

import '../services/auth_service.dart';

class AuthRepository {

  final AuthService _service =
      AuthService();

  Future<TokenModel> login({
    required LoginRequestModel request,
  }) async {

    return await _service.login(
      request: request,
    );
  }

  Future<UserModel> getProfile({
    required String token,
  }) async {

    return await _service.getProfile(
      token: token,
    );
  }
}