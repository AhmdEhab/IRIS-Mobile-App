import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iris/syndrome.dart';

class Congrats extends StatefulWidget {
  Congrats({super.key});
  String routeName = '/congrats';

  @override
  State<Congrats> createState() => _CongratsState();
}

class _CongratsState extends State<Congrats> {
  final Color primaryColor = const Color(0xFFFF7A5A);
  final Color backgroundColor = const Color(0xFFF7F1E5);
  final Color textColor = const Color(0xFF4A4A4A);
  final Color borderColor = const Color(0xFFFFC3A0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              children: [
                SizedBox(height: 60.h),
                Padding(
                  padding: const EdgeInsets.only(right: 55.0),
                  child: Image.asset(
                    'assets/images/Congrats.png',
                    width: 280.w,
                    height: 280.h,
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(height: 30.h),
                Text(
                  'Account Created\nSuccessfully!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Grandstander',
                    fontSize: 28.sp,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
                SizedBox(height: 15.h),
                Text(
                  "Your profile has been set up successfully. Welcome to IRIS! Let's start your learning journey.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Grandstander',
                    fontSize: 16.sp,
                    color: textColor,
                  ),
                ),
                SizedBox(height: 40.h),
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, Syndrome().routeName);
                  },
                  child: Center(
                    child: Image.asset(
                      'assets/images/congratsButton.png',
                      width: 250.w,
                      height: 100.h,
                    ),
                  ),
                ),
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
