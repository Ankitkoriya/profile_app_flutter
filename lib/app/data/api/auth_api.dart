import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:profile_app/app/utils/preferences_manage.dart';
import 'api_client.dart';
import 'api_endpoints.dart';

class AuthApi {
  static Future<void> fetchAndSaveToken() async {
    try {
      final response = await ApiClient.post(
        ApiEndpoints.login,
        body: {
          "email": "sauravdarji@theindia.in",
          "password": "India@123",
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        final token = data['data']['token'];

        await PreferencesManage.setString(
          PreferencesManage.token,
          token,
        );

        if (kDebugMode) {
          print("Token refreshed: $token");
        }
      } else {
        if (kDebugMode) {
          print("Login failed: ${response.statusCode}");
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Login error: $e");
      }
    }
  }
}

