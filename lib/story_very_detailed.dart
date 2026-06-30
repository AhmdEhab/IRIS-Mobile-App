import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StoryVeryDetailed extends StatelessWidget {
  StoryVeryDetailed({super.key});
  String routename = '/story_very_detailed';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F1E5),
      body: Column(
        children: [
          SizedBox(height: 60.h),
          Row(
            children: [
              SizedBox(width: 20.w),
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  padding: EdgeInsets.all(8.r),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: Color(0xFFFFC3A0), width: 2),
                  ),
                  child: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: Color(0xFFFF7A5A),
                    size: 25.r,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 30.h),
          Image.asset("assets/images/Group 8916.png"),
          Image.asset("assets/images/Play button4.png"),
        ],
      ),
    );
  }
}
