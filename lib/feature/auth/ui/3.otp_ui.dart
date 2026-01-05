import 'package:api_test/core/global_widgets/app_button.dart';
import 'package:api_test/core/helper/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../controller/3.otp_controller.dart';

class OtpUI extends StatelessWidget {
  OtpUI({super.key});

  final OtpController controller = Get.put(OtpController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: EdgeInsets.only(left: 20.w),
          child: GestureDetector(
            onTap: () => Get.back(),
            child: CircleAvatar(
              backgroundColor: const Color(0xFFE0F7FA), // Light cyan background
              child: const Icon(Icons.arrow_back_ios_new,
                  color: Color(0xFF26C6DA), size: 18), // Cyan arrow
            ),
          ),
        ),
        centerTitle: true,
        title: Text(
          "Verification Code",
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              SizedBox(height: 50.h),
              // OTP Input Fields
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(4, (index) {
                  return Container(
                    width: 60.w,
                    height: 60.w,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5FDFF), // Very light cyan/white
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: Colors.transparent), // Border can be added for focus
                      boxShadow: [
                         BoxShadow(
                          color: Colors.grey.withOpacity(0.05),
                          spreadRadius: 1,
                          blurRadius: 2,
                          offset: const Offset(0, 1), 
                        ),
                      ]
                    ),
                    child: Center(
                      child: TextField(
                        controller: controller.otpControllers[index],
                        focusNode: controller.focusNodes[index],
                        onChanged: (value) {
                          if (value.isNotEmpty) {
                            if (index < 3) {
                              FocusScope.of(context).requestFocus(controller.focusNodes[index + 1]);
                            } else {
                              FocusScope.of(context).unfocus();
                            }
                          } else {
                            if (index > 0) {
                              FocusScope.of(context).requestFocus(controller.focusNodes[index - 1]);
                            }
                          }
                        },
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(1),
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        style: TextStyle(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                          counterText: '',
                        ),
                      ),
                    ),
                  );
                }),
              ),
              
              SizedBox(height: 30.h),
              
              // Timer Text
              Obx(() => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  normalText(text: "Resend code at ", color: Colors.grey.shade400),
                  normalText(
                    text: "00:${controller.secondsRemaining.value.toString().padLeft(2, '0')}",
                    color: Colors.black87,
                    fontWeight: FontWeight.w600
                  ),
                ],
              )),
              
              const Spacer(),
              
              // Verify Button
               Obx(() => controller.isLoading.value 
                 ? const Center(child: CircularProgressIndicator())
                 : AppButton(
                  title: "Verify",
                  onPressed: controller.verify,
                ),
               ),
              
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }
}
