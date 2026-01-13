import 'package:api_test/core/global_widgets/shimmer_widget.dart';
import 'package:api_test/feature/get_call.dart/notification_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/const/app_colors.dart';
import '../../../core/const/image_path.dart';
import '../../../core/helper/custom_text.dart';

class NotificationsPage extends StatelessWidget {
  NotificationsPage({super.key});

  final NotificationController controller = Get.put(NotificationController());
 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: AppColors.bgColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black,size: 30,),
          onPressed: () => Get.back(),
        ),
        title: headingText(text: "Notifications"),
        centerTitle: false,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return ListView.builder(
            itemCount: 2,
              itemBuilder: (context,index){
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 6),
              child: appShimmer(height: 150),
            );
          });
        }else if(controller.notifications.isEmpty){
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.notifications_off_outlined,
                  size: 64.sp,
                  color: Colors.grey.shade400,
                ),
                SizedBox(height: 16.h),
                normalText(
                  text: "No notifications yet",
                  color: Colors.grey.shade600,
                ),
              ],
            ),
          );
        }else{
          return ListView.builder(
            padding: EdgeInsets.symmetric(vertical: 8.h),
            itemCount: controller.notifications.length,
            itemBuilder: (context, index) {
              final notification = controller.notifications[index];
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: notification.isRead==true ? Colors.white : Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: notification.isRead==true
                        ? Colors.grey.shade200
                        : Colors.blue.shade100,
                    width: 1,
                  ),
                ),
                child: InkWell(
                  onTap: ()async{
                    await controller.getSingleNotificaion(notification.id.toString());
                  },
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          shape: BoxShape.circle,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset(
                            ImagesPath.login,
                            width: 20.w,
                            height: 20.h,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),

                      SizedBox(width: 12.w),

                      // Content
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Title
                            Row(
                              children: [
                                Expanded(
                                  child: normalText(
                                    text: notification.title.toString(),
                                    fontWeight: FontWeight.w600,
                                    maxLines: 2,
                                  ),
                                ),
                                if (notification.isRead==true)
                                  Container(
                                    width: 8.w,
                                    height: 8.w,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFF4DD4D4),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                              ],
                            ),

                            SizedBox(height: 6.h),

                            // Description
                            smallText(
                              text: notification.body.toString(),
                              maxLines: 3,
                              color: Colors.grey.shade700,
                            ),

                            SizedBox(height: 8.h),

                            // Timestamp
                            Row(
                              children: [
                                Icon(
                                  Icons.calendar_today,
                                  size: 12.sp,
                                  color: Colors.grey.shade500,
                                ),
                              
                                //   text:DateFormat('dd-MM-yyyy').format(notification.createdAt!),
                                //   color: Colors.grey.shade600,
                                // ),

                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        }


      }),
    );
  }


}

