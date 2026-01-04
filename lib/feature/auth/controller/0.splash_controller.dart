import 'package:api_test/feature/auth/ui/1.login_ui.dart';
import 'package:api_test/feature/on_boarding/ui/onboarding_ui.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../core/local/local_data.dart';

class SplashScreenController extends GetxController {
  var userImage = "".obs;
  var firstname = ''.obs;
  var lastName = ''.obs;
  final LocalService _localService = LocalService();

  @override
  void onInit() {
    super.onInit();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    checkLoginStatus();
  }

  checkLoginStatus() async {
    await Future.delayed(const Duration(seconds: 3));

    // Check if user token exists
    String? token = await _localService.getValue<String>(PreferenceKey.token);
    String? role = await _localService.getValue<String>(PreferenceKey.role);

    if (token != null && token.isNotEmpty) {
      // User is logged in, navigate to BottomNavScreen
      Get.off(
              () => LoginUI(),
        arguments: {"role": role.toString()},
      );
    } else {
      // User is not logged in, navigate to LoginPage
      Get.off(() => OnboardingPage());
    }
  }
}
