import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/global_widgets/app_snackbar.dart';
import '../../../core/local/local_data.dart';
import '../../../core/network_caller/endpoints.dart';
import '../../../core/network_caller/network_config.dart';
import '../ui/3.otp_ui.dart';

class SignUpController extends GetxController {
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController numberController = TextEditingController();

  final RxBool isPasswordVisible = false.obs;
  final RxBool isLoading = false.obs;
  
  // Selected role from previous page
  final RxString selectedRole = 'FOUNDER'.obs;
  
  // Dropdown selections
  final RxString selectedSkill = 'Marketing'.obs;
  final RxString selectedNeedHelp = 'Food'.obs;
  final RxString selectedNumber = '5312532'.obs;

  

  final NetworkConfig _networkConfig = NetworkConfig();

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments['role'] != null) {
      selectedRole.value = Get.arguments['role'];
    }
  }

  // Skill options
  final List<String> skillOptions = [
    'Marketing',
    'Logistics',
    'Technology',
    'Finance',
    'Sales',
    'Operations',
  ];

  // Need Help options
  final List <String> needHelpOptions = [
    'Food',
    'Shelter',
    'Medical Aid',
    'Clothing',
    'Transportation',
    'Other',
  ];

  // Number options (phone country codes or predefined)
  final List<String> numberOptions = [
    '5312532',
    '5312532325',
    '+1-800-000-0000',
    '+44-20-0000-0000',
  ];

  void togglePasswordVisibility() {
    isPasswordVisible.toggle();
  }

  Future<bool> signUp() async {
    if (fullNameController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty) {
      AppSnackbar.show(message: 'Please fill all fields', isSuccess: false);
      return false;
    }

    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(emailController.text)) {
      AppSnackbar.show(message: 'Please enter a valid email', isSuccess: false);
      return false;
    }

    if (passwordController.text.length < 6) {
      AppSnackbar.show(
          message: 'Password must be at least 6 characters', isSuccess: false);
      return false;
    }

    try {
      isLoading.value = true;
      final Map<String, dynamic> requestBody = {
        "fullName": fullNameController.text.trim(),
        "email": emailController.text.trim(),
        "password": passwordController.text.trim(),
        "role": selectedRole.value,
        "skill": [selectedRole.value == 'FOUNDER' ? selectedSkill.value : selectedNeedHelp.value],
        "number": selectedNumber.value,
      };

      log("SignUp Request: $requestBody");

      final response = await _networkConfig.ApiRequestHandler(
        RequestMethod.POST,
        Urls.signUp,
        json.encode(requestBody),
        is_auth: false,
      );

      log("SignUp Response: $response");

      if (response != null && response['success'] == true) {
        // Save token and user data if returned
        if (response['data'] != null) {
          var localService = LocalService();
          if (response['data']['accessToken'] != null) {
            await localService.setValue(
              PreferenceKey.token,
              response['data']['accessToken'],
            );
          }
          if (response['data']['id'] != null) {
            await localService.setValue(
              PreferenceKey.userId,
              response['data']['id'],
            );
          }
        }

        AppSnackbar.show(message: 'Account created successfully', isSuccess: true);
        Get.to(() => OtpUI(), arguments: {'email': emailController.text});
        return true;
      } else {
        log("Failed to sign up: ${response['message']}");
        AppSnackbar.show(
            message: response['message'] ?? 'Sign up failed',
            isSuccess: false);
        return false;
      }
    } catch (e) {
      log("Error signing up: $e");
      AppSnackbar.show(message: 'Error: ${e.toString()}', isSuccess: false);
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  void setSelectedRole(String role) {
    selectedRole.value = role;
  }

  @override
  void onClose() {
    fullNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    numberController.dispose();
    super.onClose();
  }
}
