import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:profile_app/app/data/api/api_client.dart';
import 'package:profile_app/app/data/api/api_endpoints.dart';

import '../../../data/model/profile_model.dart';
import '../../../utils/preferences_manage.dart';

class ProfileController extends GetxController {
  RxBool isLoading = false.obs;
  Rx<ProfileModel?> profileModel = Rx<ProfileModel?>(null);

  User? get user => profileModel.value?.data.user;

  int get totalTravelogueLikes {
    return profileModel.value?.data.travelogue.data.fold<int>(
          0,
          (sum, item) => sum + item.like,
        ) ??
        0;
  }

  int get totalPlacesLikes {
    return profileModel.value?.data.places.data.fold<int>(
          0,
          (sum, item) => sum + item.like,
        ) ??
        0;
  }

  int get totalLikes => totalTravelogueLikes + totalPlacesLikes;

  String formatLikes(int value) {
    if (value >= 1000000) {
      return '${(value / 1000000).toStringAsFixed(1)}M';
    } else if (value >= 1000) {
      return '${(value / 1000).toStringAsFixed(1)}k';
    } else {
      return value.toString();
    }
  }

  @override
  void onInit() {
    super.onInit();
    getProfile();
  }

  Future<void> getProfile() async {
    try {
      isLoading.value = true;

      final token = await PreferencesManage.getString(PreferencesManage.token);
      debugPrint("PROFILE TOKEN => $token");

      final response = await ApiClient.get(ApiEndpoints.profile);

      debugPrint("PROFILE STATUS => ${response.statusCode}");
      debugPrint("PROFILE RESPONSE => ${response.body}");

      if (response.statusCode == 200) {
        profileModel.value = ProfileModel.fromJson(jsonDecode(response.body));
      } else {
        Get.snackbar(
          "Error",
          "Failed to load profile. Please try again.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      debugPrint("PROFILE API ERROR => $e");
    } finally {
      isLoading.value = false;
    }
  }
}
