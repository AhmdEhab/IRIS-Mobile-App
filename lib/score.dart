import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iris/login.dart';

class Score extends StatelessWidget {
  const Score({super.key});

  static const String routeName = '/score';

  @override
  Widget build(BuildContext context) {
    int count = ModalRoute.of(context)!.settings.arguments as int;
    if (count > 5) {
      count = 5;
    }
    String title;
    String message;

    if (count == 5) {
      title = "Amazing! ";
      message = "Perfect Score!";
    } else if (count >= 3) {
      title = "Great Job! ";
      message = "Keep learning and exploring!";
    } else {
      title = "Nice Try! ";
      message = "Keep practicing, you're doing great!";
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF7F1E5),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                SizedBox(height: 30.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    count,
                    (index) => const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 2),
                      child: Text("⭐", style: TextStyle(fontSize: 28)),
                    ),
                  ),
                ),

                SizedBox(height: 30.h),

                Image.asset('assets/images/animal.png', height: 250.h),

                SizedBox(height: 15.h),

                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Grandstander',
                    fontSize: 30.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFFFF7A5A),
                  ),
                ),

                SizedBox(height: 20.h),

                Container(
                  width: 280.w,
                  padding: EdgeInsets.symmetric(
                    vertical: 20.h,
                    horizontal: 20.w,
                  ),
                  decoration: BoxDecoration(
                    color: Color(0xFFF7F1E5),
                    borderRadius: BorderRadius.circular(25.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Text(
                        "Your Score",
                        style: TextStyle(
                          fontFamily: 'Grandstander',
                          fontSize: 22.sp,
                          color: const Color(0xFFFF7A5A),
                        ),
                      ),

                      SizedBox(height: 10.h),

                      Text(
                        "$count / 5",
                        style: TextStyle(
                          fontFamily: 'Grandstander',
                          fontSize: 50.sp,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFFFF7A5A),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20.h),

                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, Login().routeName);
                  },
                  child: Image.asset(
                    "assets/images/learnButton.png",
                    width: 270.w,
                    height: 140.h,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
