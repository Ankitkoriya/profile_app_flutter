import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import 'package:profile_app/app/utils/preferences_manage.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class ApiClient {
  static bool _snackbarShown = false;

  static Future<http.Response> get(String url) async {
    if (!await _checkInternet()) {
      throw Exception("No Internet");
    }

    final token =
    (await PreferencesManage.getString(PreferencesManage.token))?.trim();

    return http.get(
      Uri.parse(url),
      headers: _headers(token),
    );
  }

  static Future<http.Response> post(
      String url, {
        Map<String, dynamic>? body,
      }) async {
    if (!await _checkInternet()) {
      throw Exception("No Internet");
    }

    final token =
    (await PreferencesManage.getString(PreferencesManage.token))?.trim();

    return http.post(
      Uri.parse(url),
      headers: _headers(token),
      body: jsonEncode(body),
    );
  }

  static Future<bool> _checkInternet() async {
    final result = await Connectivity().checkConnectivity();

    if (result == ConnectivityResult.none) {
      if (!_snackbarShown) {
        _snackbarShown = true;
        Get.snackbar(
          "No Internet",
          "Please check your internet connection",
          snackPosition: SnackPosition.BOTTOM,
        );
      }
      return false;
    }

    _snackbarShown = false;
    return true;
  }

  static Map<String, String> _headers(String? token) {
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null && token.isNotEmpty)
        'Authorization': 'Bearer $token',
    };
  }
}

class NetworkUtils {
  static Future<bool> hasInternet() async {
    final result = await Connectivity().checkConnectivity();
    return result != ConnectivityResult.none;
  }
}
