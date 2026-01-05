import 'package:api_test/core/const/app_colors.dart';
import 'package:api_test/core/const/icons_path.dart';
import 'package:api_test/core/const/image_path.dart';
import 'package:api_test/core/global_widgets/app_button.dart';
import 'package:api_test/core/global_widgets/custom_text_field.dart';
import 'package:api_test/core/helper/custom_text.dart';
import 'package:api_test/core/helper/formSpace.dart';
import 'package:api_test/feature/auth/ui/1.login_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../controller/2.signup_controller.dart';

class SignUpUI extends StatelessWidget {
  SignUpUI({super.key});

  final SignUpController controller = Get.put(SignUpController());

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
              Image.asset(
                ImagesPath.signup,
                height: 160.h,
              ),

              SizedBox(height: 24.h),

              headingText(
                text: "Create Account",
                fontWeight: FontWeight.w700,
              ),

              SizedBox(height: 8.h),

              Container(
                height: 2.h,
                width: 110.w,
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),

              SizedBox(height: 24.h),

              /// 🔹 Full Name
              Align(
                alignment: Alignment.centerLeft,
                child: normalText(text: "Full Name"),
              ),
              formHeadingSpace(),

              CustomTextField(
                controller: controller.fullNameController,
                hintText: "Shamiul Alam Limon",
                prefixIcon: SvgPicture.asset(
                  IconsPath.user,
                  width: 20,
                  height: 20,
                  fit: BoxFit.scaleDown,
                ),
              ),

              formSpace(),

              /// 🔹 Email
              Align(
                alignment: Alignment.centerLeft,
                child: normalText(text: "Email"),
              ),
              formHeadingSpace(),

              CustomTextField(
                controller: controller.emailController,
                hintText: "example@email.com",
                keyboardType: TextInputType.emailAddress,
                prefixIcon: SvgPicture.asset(
                  IconsPath.email,
                  width: 20,
                  height: 20,
                  fit: BoxFit.scaleDown,
                ),
              ),

              formSpace(),

              /// 🔹 Password
              Align(
                alignment: Alignment.centerLeft,
                child: normalText(text: "Password"),
              ),
              formHeadingSpace(),

              Obx(
                () => CustomTextField(
                  controller: controller.passwordController,
                  hintText: "••••••••",
                  obscureText: !controller.isPasswordVisible.value,
                  prefixIcon: SvgPicture.asset(
                    IconsPath.pass,
                    width: 20,
                    height: 20,
                    fit: BoxFit.scaleDown,
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      controller.isPasswordVisible.value
                          ? Icons.visibility
                          : Icons.visibility_off,
                      size: 20.sp,
                    ),
                    onPressed: controller.togglePasswordVisibility,
                  ),
                ),
              ),

              formSpace(),

              ///  Skill / Help Needed Dropdown
              Align(
                alignment: Alignment.centerLeft,
                child: normalText(
                  text: controller.selectedRole.value == 'FOUNDER'
                      ? "Skill"
                      : "Help Needed",
                ),
              ),
              formHeadingSpace(),

              Obx(
                () => Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(
                      color: Colors.grey.shade300,
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        controller.selectedRole.value == 'FOUNDER' 
                            ? IconsPath.skill 
                            : IconsPath.needHelp,
                        width: 18.w,
                        height: 24.h,
                        fit: BoxFit.scaleDown,
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: DropdownButton<String>(
                          isExpanded: true,
                          underline: SizedBox(),
                          value: controller.selectedRole.value == 'FOUNDER'
                                  ? controller.selectedSkill.value
                                  : controller.selectedNeedHelp.value,
                          items: (controller.selectedRole.value == 'FOUNDER' 
                                  ? controller.skillOptions 
                                  : controller.needHelpOptions)
                              .map(
                                (item) => DropdownMenuItem<String>(
                                  value: item,
                                  child: Text(item),
                                ),
                              )
                              .toList(),// Make check
                          onChanged: (value) {
                            if (value != null) {
                              controller.selectedRole.value == 'FOUNDER'
                                  ? controller.selectedSkill.value = value
                                  : controller.selectedNeedHelp.value = value;
                            }
                          },
                          icon: Padding(
                            padding: EdgeInsets.only(right: 4.w),
                            child: Icon(
                              Icons.arrow_drop_down,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              formSpace(),

              /// 🔹 Number Dropdown
              Align(
                alignment: Alignment.centerLeft,
                child: normalText(text: "Number"),
              ),
              formHeadingSpace(),

              Obx(
                () => Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(
                      color: Colors.grey.shade300,
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        IconsPath.phone,
                        width: 18.w,
                        height: 18.h,
                        fit: BoxFit.scaleDown,
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: DropdownButton<String>(
                          isExpanded: true,
                          underline: SizedBox(),
                          value: controller.selectedNumber.value,
                          items: controller.numberOptions
                              .map(
                                (number) => DropdownMenuItem<String>(
                                  value: number,
                                  child: Text(number),
                                ),
                              )
                              .toList(),
                          onChanged: (value) {
                            if (value != null) {
                              controller.selectedNumber.value = value;
                            }
                          },
                          icon: Padding(
                            padding: EdgeInsets.only(right: 4.w),
                            child: Icon(
                              Icons.arrow_drop_down,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 28.h),

              /// 🔹 Sign Up Button
              Obx(
                () => controller.isLoading.value
                    ? const CircularProgressIndicator()
                    : AppButton(
                        title: "Sign Up",
                        onPressed: controller.signUp,
                      ),
              ),

              SizedBox(height: 20.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  smallText(text: "Already have an account? "),
                  GestureDetector(
                    onTap: () => Get.to(  () => LoginUI()),
                    child: smallText(
                      text: "Sign in",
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
