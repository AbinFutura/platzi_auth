import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_exception.dart';

class ApiClient {
  Future<dynamic> getRequest({
    required String url,
    String? token,
  }) async {
    final response = await http.get(
      Uri.parse(url),
      headers: {
        'Content-Type': 'application/json',
        if (token != null)
          'Authorization': 'Bearer $token',
      },
    );

    return _handleResponse(response);
  }

  Future<dynamic> postRequest({
    required String url,
    required Map<String, dynamic> body,
  }) async {
    final response = await http.post(
      Uri.parse(url),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode(body),
    );

    return _handleResponse(response);
  }

  dynamic _handleResponse(http.Response response) {
    final decoded = jsonDecode(response.body);

    switch (response.statusCode) {
      case 200:
      case 201:
        return decoded;

      case 400:
        throw ApiException(
          decoded['message'].toString(),
        );

      case 401:
        throw ApiException('Unauthorized');

      default:
        throw ApiException(
          'Something went wrong',
        );
    }
  }
}