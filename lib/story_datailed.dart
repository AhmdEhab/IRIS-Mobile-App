import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iris/story_very_detailed.dart';

class StoryDetailed extends StatelessWidget {
  StoryDetailed({super.key});
  String routename = '/story_detailed';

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
              ],
            ),
            SizedBox(height: 30.h),

            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, StoryVeryDetailed().routename);
              },
              child: Image.asset("assets/images/Group 8914.png"),
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}
