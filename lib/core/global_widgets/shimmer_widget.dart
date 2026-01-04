import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';


Widget appShimmer({
   double height = 200,
  double width = double.infinity,
}) {
  return Shimmer.fromColors(
    baseColor: Colors.grey.shade300,
    highlightColor: Colors.grey.shade100,
    child: Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
    ),
  );
}


Widget rewardShimmer() {
  return Container(
    margin: EdgeInsets.only(bottom: 16.h),
    padding: EdgeInsets.all(16.w),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12.r),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.05),
          blurRadius: 10,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile row
          Row(
            children: [
              // round profile
              Container(
                height: 40.h,
                width: 40.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
              ),
              SizedBox(width: 12.w),

              // name + role
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 12.h,
                      width: 100.w,
                      color: Colors.white,
                    ),
                    SizedBox(height: 6.h),
                    Container(
                      height: 10.h,
                      width: 70.w,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 12.h),

          // title
          Container(
            height: 14.h,
            width: double.infinity,
            color: Colors.white,
          ),
          SizedBox(height: 8.h),

          // description lines
          Container(height: 10.h, width: double.infinity, color: Colors.white),
          SizedBox(height: 5.h),
          Container(height: 10.h, width: double.infinity, color: Colors.white),
          SizedBox(height: 5.h),
          Container(height: 10.h, width: 150.w, color: Colors.white),

          SizedBox(height: 12.h),

          // tags + seed
          Row(
            children: [
              Expanded(
                child: Wrap(
                  spacing: 8.w,
                  runSpacing: 4.h,
                  children: List.generate(
                    3,
                        (index) => Container(
                      height: 12.h,
                      width: 60.w,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              Container(
                height: 14.h,
                width: 40.w,
                color: Colors.white,
              ),
            ],
          ),

          SizedBox(height: 12.h),
          Divider(),
          SizedBox(height: 12.h),

          // like comment share + badge
          Row(
            children: [
              Container(height: 14.h, width: 60.w, color: Colors.white),
              SizedBox(width: 20.w),
              Container(height: 14.h, width: 60.w, color: Colors.white),
              Spacer(),
              Container(height: 14.h, width: 100.w, color: Colors.white),
            ],
          ),
        ],
      ),
    ),
  );
}

