import 'package:api_test/feature/on_boarding/controller/ondoarding_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/helper/custom_text.dart';

class OnboardingPage extends StatelessWidget {
  OnboardingPage({super.key});

  final OnboardingController controller = Get.put(OnboardingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(
        () => Column(
          children: [
            SizedBox(height: 30),
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: EdgeInsets.only(right: 20.w, top: 16.h),
                child:
                    controller.isLastPage
                        ? SizedBox(height: 40.h)
                        : TextButton(
                          onPressed: controller.skipToEnd,
                          child: smallText(
                            text: 'Skip',
                            color: Colors.black54,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
              ),
            ),

            // Main content
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Image
                  Container(
                    height: 200.h,
                    padding: EdgeInsets.symmetric(horizontal: 40.w),
                    child: Image.asset(
                      controller
                          .onboardingPages[controller.currentPage.value]
                          .image,
                      fit: BoxFit.contain,
                    ),
                  ),

                  SizedBox(height: 20.h),

                  // Title
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 32.w),
                    child: headingText(
                      text:
                          controller
                              .onboardingPages[controller.currentPage.value]
                              .title,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  // Description
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 32.w),
                    child: normalText(
                      text:
                          controller
                              .onboardingPages[controller.currentPage.value]
                              .description,
                      textAlign: TextAlign.center,
                      maxLines: 3,
                      color: Colors.black87,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),

            // Page indicators
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                controller.onboardingPages.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: EdgeInsets.symmetric(horizontal: 4.w),
                  height: 8.h,
                  width: controller.currentPage.value == index ? 24.w : 8.w,
                  decoration: BoxDecoration(
                    color:
                        controller.currentPage.value == index
                            ? const Color(0xFF4DD4D4)
                            : Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
              ),
            ),

            SizedBox(height: 32.h),

            // Next/Get Started button
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: SizedBox(
                width: double.infinity,
                height: 40.h,
                child: ElevatedButton(
                  onPressed:
                      controller.isLastPage
                          ? controller.onGetStarted
                          : controller.nextPage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF47E0E7),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      normalText(
                        text: controller.isLastPage ? 'Get Started' : 'Next',
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                      ),
                      if (!controller.isLastPage) ...[
                        SizedBox(width: 8.w),
                        Icon(
                          Icons.arrow_forward,
                          color: Colors.black,
                          size: 20.sp,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(height: 32.h),
          ],
        ),
      ),
    );
  }
}
