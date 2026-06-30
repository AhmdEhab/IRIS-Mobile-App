import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iris/home_layout.dart';

class Loading extends StatelessWidget {
  const Loading({super.key});
  static const String routeName = '/loading';

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 7), () {
      Navigator.pushReplacementNamed(context, HomeLayout.routeName);
    });
    return Scaffold(
      backgroundColor: Color(0xFFF7F1E5),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 30.h),

            Image.asset("assets/images/kidds.png", width: 300.w),

            SizedBox(height: 15.h),

            Text(
              "Our Hero.. \nPlease Wait",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Grandstander',
                fontSize: 30.sp,
                fontWeight: FontWeight.bold,
                color: const Color(0xFFFF7A5A),
              ),
            ),

            SizedBox(height: 15.h),

            Text(
              "We're preparing your\nspecial Content...",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Grandstander',
                fontSize: 18.sp,
                color: Colors.grey.shade700,
              ),
            ),

            SizedBox(height: 30.h),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 120.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20.r),
                child: LinearProgressIndicator(
                  minHeight: 14.h,
                  value: null,
                  backgroundColor: const Color(0xFFFFE4D6),
                  valueColor: const AlwaysStoppedAnimation(Color(0xFFFF7A5A)),
                ),
              ),
            ),

            SizedBox(height: 25.h),
          ],
        ),
      ),
    );
  }
}
