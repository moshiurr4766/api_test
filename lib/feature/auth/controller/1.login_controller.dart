import 'dart:convert';
import 'dart:developer';
import 'package:api_test/feature/auth/ui/ai_generate_ui.dart';
import 'package:api_test/feature/auth/ui/home_ui.dart';
import 'package:api_test/feature/auth/ui/my_challenges_view.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../../core/global_widgets/app_snackbar.dart';
import '../../../core/local/local_data.dart';
import '../../../core/network_caller/endpoints.dart';
import '../../../core/network_caller/network_config.dart';

class LoginController extends GetxController {
  var isPasswordVisible = false.obs;
  final RxBool isLoading = false.obs;
  final NetworkConfig _networkConfig = NetworkConfig();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void toggleVisibility() {
    isPasswordVisible.toggle();
  }

  Future<bool> login() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      AppSnackbar.show(message: 'Please fill all fields', isSuccess: false);
      return false;
    }
    // if (passwordController.text.length < 8) {
    //   AppSnackbar.showWarning('Password Can\'t Be Less Than 8 Character');
    //   return false;
    // }
    try {
      isLoading.value = true;
      final Map<String, dynamic> requestBody = {
        "email": emailController.text.trim(),
        "password": passwordController.text.trim(),
      };
      final response = await _networkConfig.ApiRequestHandler(
        RequestMethod.POST,
        Urls.login,
        json.encode(requestBody),
        is_auth: false,
      );

      if (response != null && response['success'] == true) {
        var localService = LocalService();
        await localService.setValue(
          PreferenceKey.token,
          response["data"]["accessToken"],
        );
        await localService.setValue(
          PreferenceKey.role,
          response["data"]["role"],
        );
        await localService.setValue(
          PreferenceKey.userId,
          response["data"]["id"],
        );
        final role = response["data"]["role"];
        if (role == "FOUNDER") {
          AppSnackbar.show(message: "Successfully Login", isSuccess: true);
          Get.offAll(() => MyChallengesView(), arguments: {"role": "FOUNDER"});
        } else if (role == "SEEDER") {
          AppSnackbar.show(message: "Successfully Login", isSuccess: true);
          Get.offAll(() => MyChallengesView(), arguments: {"role": "SEEDER"});
        } else if (role == "ADMIN") {
          AppSnackbar.show(message: "Successfully Login", isSuccess: true);
          Get.offAll(() => MyChallengesView(), arguments: {"role": "ADMIN"});
        }
        await getProfile();

        // Get.offAll(() => HomeBottomNav());
        return true;
      } else {
        log("Failed To Login ${response["message"]}");
        AppSnackbar.show(message: response['message'], isSuccess: false);
        return false;
      }
    } catch (e) {
      log("Error To Login $e");
      // AppSnackbar.show(message: "Failed To Login $e", isSuccess: false);
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> getProfile() async {
    try {
      isLoading.value = true;
      final response = await _networkConfig.ApiRequestHandler(
        RequestMethod.GET,
        Urls.profile,
        jsonEncode({}),
        is_auth: true,
      );
      log("getProfile - $response");

      if (response != null && response['success'] == true) {
        var localService = LocalService();
        var profileData =
            response['data']; // Adjust based on your API response structure

        if (profileData != null) {
          if (profileData['fullName'] != null) {
            localService.setValue(PreferenceKey.name, profileData['fullName']);
          }

          if (profileData['profileImage'] != null &&
              profileData['profileImage'].isNotEmpty) {
            localService.setValue(
              PreferenceKey.imagePath,
              profileData['profileImage'],
            );
          }
        }

        return true;
      } else {
        print("Failed to load profile or profile doesn't exist");
        return false;
      }
    } catch (e) {
      print("Error getting profile: $e");
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
