import '../../../../ios/api_constants.dart';
import '../../../core/network/api_client.dart';

import '../model/login_request_model.dart';
import '../model/token_model.dart';
import '../model/user_model.dart';

class AuthService {

  final ApiClient _apiClient =
      ApiClient();

  Future<TokenModel> login({
    required LoginRequestModel request,
  }) async {

    final response =
        await _apiClient.postRequest(
      url:
          '${ApiConstants.baseUrl}${ApiConstants.login}',

      body: request.toJson(),
    );

    return TokenModel.fromJson(response);
  }

  Future<UserModel> getProfile({
    required String token,
  }) async {

    final response =
        await _apiClient.getRequest(
      url:
          '${ApiConstants.baseUrl}${ApiConstants.profile}',

      token: token,
    );

    return UserModel.fromJson(response);
  }
}