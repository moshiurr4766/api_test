import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/const/image_path.dart';
import '../../../core/global_widgets/app_button.dart';
import '../../../core/helper/custom_text.dart';
import '../../auth/controller/role_controller.dart';

class RoleManageScreen extends StatelessWidget {
  RoleManageScreen({super.key});

  final RoleController controller = Get.put(RoleController());

  Widget _roleCard({
    required int index,
    required String imagePath,
    required String title,
  }) {
    return Obx(() {
      final selected = controller.selectedIndex.value == index;

      return GestureDetector(
        onTap: () => controller.select(index),
        child: Container(
          width: double.infinity,
          height: 100.h,
          margin: EdgeInsets.symmetric(vertical: 11.h, horizontal: 16.w),
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18.r),
            gradient: LinearGradient(
              colors: [Color(0xFFEEF2F6), Color(0xFFDEEEF5)],
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
            border: Border.all(
              color: selected ? const Color(0xFF2EE0DD) : Color(0xFFD9E0E8),
              width: 1.5,
            ),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Title on the left
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
              ),

              // Image on the right, slightly overflowing
              Positioned(
                right: -11.w,
                top: -8.h,
                bottom: -13.4.h,
                child: Image.asset(
                  imagePath,
                  width: 130.w,
                  fit: BoxFit.contain,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
          child: Column(
            children: [
              SizedBox(height: 8.h),
              Row(
                children: [
                  InkWell(
                    onTap: () => Get.back(),
                    borderRadius: BorderRadius.circular(24.r),
                    child: Container(
                      padding: EdgeInsets.all(8.w),
                      decoration: BoxDecoration(
                        color: Color(0xFFE6F8F6),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.arrow_back, color: Colors.black),
                    ),
                  ),
                  Expanded(child: SizedBox()),
                ],
              ),

              SizedBox(height: 8.h),
              Align(
                alignment: Alignment.center,
                child: headingText(
                  text: 'Choose Your Role Below',
                  fontWeight: FontWeight.w700,
                ),
              ),

              SizedBox(height: 18.h),

              _roleCard(
                index: 1,
                title: "I want to help",
                imagePath: ImagesPath.role1,
              ),

              _roleCard(
                index: 2,
                title: "I need help",
                imagePath: ImagesPath.role2,
              ),

              Spacer(),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                child: Obx(
                  () => controller.isLoading.value
                      ? const Center(child: CircularProgressIndicator())
                      : AppButton(
                          title: 'Continue',
                          onPressed: controller.onContinue,
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
