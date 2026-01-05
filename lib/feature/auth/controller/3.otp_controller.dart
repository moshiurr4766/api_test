import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:api_test/core/global_widgets/app_snackbar.dart';
import 'package:api_test/core/local/local_data.dart';
import 'package:api_test/core/network_caller/endpoints.dart';
import 'package:api_test/core/network_caller/network_config.dart';
import 'package:api_test/feature/screen/home_nav.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OtpController extends GetxController {
  final NetworkConfig _networkConfig = NetworkConfig();
  
  // Controllers for 4 digits
  final List<TextEditingController> otpControllers = List.generate(4, (index) => TextEditingController());
  final List<FocusNode> focusNodes = List.generate(4, (index) => FocusNode());

  final RxInt secondsRemaining = 60.obs;
  final RxBool isTimerRunning = true.obs;
  final RxBool isLoading = false.obs;
  
  Timer? _timer;
  String email = '';

  @override
  void onInit() {
    super.onInit();
    if(Get.arguments != null && Get.arguments['email'] != null) {
      email = Get.arguments['email'];
      log("OTP Controller initialized with email: $email");
    }
    startTimer();
  }

  void startTimer() {
    secondsRemaining.value = 60;
    isTimerRunning.value = true;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining.value > 0) {
        secondsRemaining.value--;
      } else {
        isTimerRunning.value = false;
        _timer?.cancel();
      }
    });
  }

  void resendCode() {
    // Logic to resend code api call if available
    startTimer();
    AppSnackbar.show(message: "Code resent successfully", isSuccess: true);
  }

  String get otpCode {
    return otpControllers.map((e) => e.text).join();
  }

  Future<void> verify() async {
    String code = otpCode;
    if (code.length != 4) {
      AppSnackbar.show(message: "Please enter a valid 4-digit code", isSuccess: false);
      return;
    }

    isLoading.value = true;

    try {
      final Map<String, dynamic> requestBody = {
        "email": email,
        "otp": code,
      };

      log("VerifyOTP Request: $requestBody");

      final response = await _networkConfig.ApiRequestHandler(
        RequestMethod.POST,
        Urls.verifyOTP,
        json.encode(requestBody),
        is_auth: false,
      );

      log("VerifyOTP Response: $response");

      if (response != null && response['success'] == true) {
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
        AppSnackbar.show(message: "Verification Successful", isSuccess: true);
        Get.offAll(() => HomeBottomNav());
      } else {
         AppSnackbar.show(
            message: response != null ? response['message'] : "Verification Failed", 
            isSuccess: false
         );
      }
    } catch (e) {
      log("Error verifying OTP: $e");
      AppSnackbar.show(message: "An error occurred: $e", isSuccess: false);
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    _timer?.cancel();
    for(var controller in otpControllers) {
      controller.dispose();
    }
    for(var node in focusNodes) {
      node.dispose();
    }
    super.onClose();
  }
}
