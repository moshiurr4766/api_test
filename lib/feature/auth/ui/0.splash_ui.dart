import 'package:api_test/core/const/app_colors.dart';
import 'package:api_test/core/const/icons_path.dart';
import 'package:api_test/core/global_widgets/app_loading.dart';
import 'package:api_test/feature/auth/controller/0.splash_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';



class SplashScreen extends GetView<SplashScreenController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure the controller is created so its `onInit` runs
    Get.put(SplashScreenController());
    var screenWidth = MediaQuery.of(context).size.width;
    var screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: SizedBox(
                height: screenHeight,
        width: screenWidth,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
          
                    // Centered content
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      IconsPath.seedlogo,
                      height: screenHeight * 0.3,
                      width: screenWidth * 0.5,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),

            // Loading indicator at bottom
            Padding(
              padding: const EdgeInsets.only(bottom: 50),
              child: loading2(),
            ),
          ],
        ),
      ),
    );
  }
}

