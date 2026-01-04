import 'package:api_test/core/const/app_colors.dart';
import 'package:api_test/core/const/icons_path.dart';
import 'package:api_test/core/const/image_path.dart';
import 'package:api_test/core/global_widgets/app_button.dart';
import 'package:api_test/core/global_widgets/custom_text_field.dart';
import 'package:api_test/core/helper/custom_text.dart';
import 'package:api_test/feature/auth/controller/1.login_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';



class LoginUI extends StatelessWidget {
  LoginUI({super.key});

  final LoginController controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 40.h),

              /// 🔹 Image
              Image.asset(
                ImagesPath.login,
                height: 200.h,
              ),

              SizedBox(height: 20.h),

              headingText(
                text: "Login First",
                fontWeight: FontWeight.w700,
              ),

              SizedBox(height: 8.h),

              Container(
                height: 4,
                width: 60,
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),

              SizedBox(height: 30.h),

              /// 🔹 Email
              Align(
                alignment: Alignment.centerLeft,
                child: normalText(text: "Email"),
              ),
              SizedBox(height: 8.h),

              CustomTextField(
                controller: controller.emailController,
                hintText: "example@email.com",
                prefixIcon: Text(IconsPath.email),
              ),

              SizedBox(height: 20.h),

              /// 🔹 Password
              Align(
                alignment: Alignment.centerLeft,
                child: normalText(text: "Password"),
              ),
              SizedBox(height: 8.h),

              Obx(
                () => CustomTextField(
                  controller: controller.passwordController,
                  hintText: "********",
                  prefixIcon: Text(IconsPath.pass),
                  obscureText: !controller.isPasswordVisible.value,
                  suffixIcon: IconButton(
                    icon: Icon(
                      controller.isPasswordVisible.value
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () =>
                        controller.isPasswordVisible.toggle(),
                  ),
                ),
              ),

              SizedBox(height: 12.h),

              Align(
                alignment: Alignment.centerRight,
                child: smallText(
                  text: "Forget Password?",
                  color: Colors.grey,
                ),
              ),

              SizedBox(height: 30.h),

              /// 🔹 Login Button
              Obx(
                () => controller.isLoading.value
                    ? const CircularProgressIndicator()
                    : AppButton(
                        title: "Log In",
                        onPressed: controller.login,
                      ),
              ),

              SizedBox(height: 30.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  smallText(text: "Don't have an account? "),
                  GestureDetector(
                    onTap: () {
                      // Get.toNamed(Routes.signUp);
                    },
                    child: smallText(
                      text: "Sign up",
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
