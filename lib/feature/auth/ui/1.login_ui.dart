import 'package:api_test/core/const/app_colors.dart';
import 'package:api_test/core/const/icons_path.dart';
import 'package:api_test/core/const/image_path.dart';
import 'package:api_test/core/global_widgets/app_button.dart';
import 'package:api_test/core/global_widgets/custom_text_field.dart';
import 'package:api_test/core/helper/custom_text.dart';
import 'package:api_test/feature/auth/controller/1.login_controller.dart';
import 'package:api_test/feature/auth/ui/role_manag_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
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
              SizedBox(height: 20.h),

              /// 🔹 Image
              Image.asset(ImagesPath.login, height: 200.h),

              headingText(text: "Login First", fontWeight: FontWeight.w700),

              SizedBox(height: 8.h),

               Container(
                height: 2.h,
                width: 110.w,
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),

              SizedBox(height:20.h),

              /// 🔹 Email
              Align(
                alignment: Alignment.centerLeft,
                child: normalText(text: "Email"),
              ),
              SizedBox(height: 8.h),


              CustomTextField(
                controller: controller.emailController,
                hintText: "example@email.com",
                prefixIcon: SvgPicture.asset(
                  IconsPath.email,
                  width: 20,
                  height: 20,
                  fit: BoxFit.scaleDown,
                ),
              ),

              SizedBox(height: 2.h),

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
                  prefixIcon: SvgPicture.asset(
                    IconsPath.pass,
                    width: 20,
                    height: 20,
                    fit: BoxFit.scaleDown,
                  ),
                  obscureText: !controller.isPasswordVisible.value,
                  suffixIcon: IconButton(
                    icon: Icon(
                      controller.isPasswordVisible.value
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: controller.toggleVisibility,
                  ),
                ),
              ),

              SizedBox(height: 1.h),

              Align(
                alignment: Alignment.centerRight,
                child: smallText(text: "Forget Password?", color: Colors.grey),
              ),

              SizedBox(height: 16.h),

              /// 🔹 Login Button
              Obx(
                () => controller.isLoading.value
                    ? const CircularProgressIndicator()
                    : AppButton(title: "Log In", onPressed: controller.login),
              ),

              SizedBox(height: 32.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  smallText(text: "Don't have an account? "),
                  GestureDetector(
                    onTap: () => Get.to(() => RoleManageScreen()),
                    child: smallText(
                      text: "Sign up",
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),

            ],
          ),
        ),
      ),
    );
  }
}
