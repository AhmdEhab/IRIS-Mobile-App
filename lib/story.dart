import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iris/story_datailed.dart';

class Story extends StatelessWidget {
  Story({super.key});
  String routename = '/story';

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = const Color(0xFFFF7A5A);
    final Color backgroundColor = const Color(0xFFF7F1E5);
    final Color textColor = const Color(0xFF4A4A4A);
    final Color borderColor = const Color(0xFFFFC3A0);
    return Scaffold(
      backgroundColor: Color(0xFFF7F1E5),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 60.h),
            Row(
              children: [
                SizedBox(width: 10.w),
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    padding: EdgeInsets.all(8.r),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: borderColor, width: 2),
                    ),
                    child: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: primaryColor,
                      size: 25.r,
                    ),
                  ),
                ),
                SizedBox(width: 200.w),

                GestureDetector(
                  onTap: () {},
                  child: Image.asset("assets/images/play button.png"),
                ),
                SizedBox(width: 5.w),
                GestureDetector(
                  onTap: () {},
                  child: Image.asset("assets/images/play button1.png"),
                ),
              ],
            ),
            SizedBox(height: 30.h),

            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, StoryDetailed().routename);
              },
              child: Image.asset("assets/images/Tairbrty.png"),
            ),
            SizedBox(height: 20.h),

            Row(
              children: [
                SizedBox(width: 20.w),
                Text(
                  "More Recommended",
                  style: TextStyle(
                    fontFamily: 'Grandstander',
                    fontSize: 19.sp,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF000000),
                  ),
                ),
                SizedBox(width: 80.w),
                GestureDetector(
                  onTap: () {},
                  child: Text(
                    "See all",
                    style: TextStyle(
                      fontFamily: 'Grandstander',
                      fontSize: 19.sp,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFF7A5A),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),

            Row(
              children: [
                SizedBox(width: 10.w),
                Image.asset("assets/images/Book.png", height: 130.h),
                SizedBox(width: 5.w),
                Image.asset("assets/images/Book1.png", height: 130.h),
                SizedBox(width: 5.w),
                Image.asset("assets/images/Book3.png", height: 130.h),
              ],
            ),

            SizedBox(height: 40.h),
            Row(
              children: [
                SizedBox(width: 20.w),
                Text(
                  "Your Goal",
                  style: TextStyle(
                    fontFamily: 'Grandstander',
                    fontSize: 19.sp,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF000000),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30.h),

            Image.asset("assets/images/Group 8878.png"),
            SizedBox(height: 90.h),
          ],
        ),
      ),
    );
  }
}
