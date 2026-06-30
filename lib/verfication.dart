import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VerificationScreen extends StatefulWidget {
  VerificationScreen({super.key});
  String routeName = '/verfication';
  final TextEditingController otpController = TextEditingController();

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final Color primaryColor = const Color(0xFFFF7A5A);
  final Color backgroundColor = const Color(0xFFF7F1E5);
  final Color textColor = const Color(0xFF4A4A4A);
  final Color borderColor = const Color(0xFFFFC3A0);

  @override
  Widget build(BuildContext context) {
    final email = ModalRoute.of(context)!.settings.arguments as String;
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              children: [
                SizedBox(height: 60.h),
                Image.asset(
                  'assets/images/verify.png',
                  width: 260.w,
                  height: 260.h,
                  fit: BoxFit.contain,
                ),
                SizedBox(height: 20.h),
                Text(
                  'Verify Your Email',
                  style: TextStyle(
                    fontFamily: 'Grandstander',
                    fontSize: 28.sp,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
                SizedBox(height: 10.h),
                Text(
                  'Please enter the 6-digit code sent to your email address',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Grandstander',
                    fontSize: 15.sp,
                    color: textColor,
                  ),
                ),
                SizedBox(height: 20.h),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 8.h,
                  ),
                  child: TextFormField(
                    controller: widget.otpController,
                    keyboardType: TextInputType.number,
                    maxLength: 6,
                    cursorColor: primaryColor,
                    style: TextStyle(
                      fontFamily: 'Grandstander',
                      color: textColor,
                    ),
                    decoration: InputDecoration(
                      counterText: "",
                      filled: true,
                      fillColor: Colors.white,
                      prefixIcon: Icon(
                        Icons.vpn_key_rounded,
                        color: primaryColor,
                      ),
                      labelText: 'Verification Code',
                      labelStyle: TextStyle(
                        fontFamily: 'Grandstander',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: primaryColor,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25.r),
                        borderSide: BorderSide(color: borderColor, width: 2.w),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25.r),
                        borderSide: BorderSide(color: primaryColor, width: 2.w),
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 16.h,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20.h),
                GestureDetector(
                  onTap: () async {
                    try {
                      Dio dio = Dio();
                      Response response = await dio.post(
                        'https://accessories-eshop.runasp.net/api/auth/verify-email',
                        data: {
                          "email": email,
                          "otp": widget.otpController.text,
                        },
                      );
                      log('Response: ${response.data}');
                      log('ResponseStatus: ${response.statusCode}');
                      if (response.statusCode == 200) {
                        Navigator.pushNamed(context, '/congrats');
                      }
                    } catch (e) {
                      log('Error: $e');
                    }
                  },
                  child: Center(
                    child: Image.asset(
                      "assets/images/verify_Button.png",
                      height: 69.h,
                      width: 250.w,
                    ),
                  ),
                ),
                SizedBox(height: 25.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Didn't receive code? ",
                      style: TextStyle(
                        color: Color(0xFF51526C),
                        fontSize: 14.sp,
                        fontFamily: 'Grandstander',
                      ),
                    ),
                    TextButton(
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      onPressed: () {},
                      child: Text(
                        "Resend",
                        style: TextStyle(
                          color: primaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                          fontFamily: 'Grandstander',
                        ),
                      ),
                    ),
                  ],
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
