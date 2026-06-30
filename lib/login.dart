import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:iris/loading.dart';

class Login extends StatefulWidget {
  Login({super.key});
  String routeName = '/login';
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool isPasswordHidden = true;
  bool rememberMe = false;

  final Color primaryColor = const Color(0xFFFF7A5A);
  final Color backgroundColor = const Color(0xFFF7F1E5);
  final Color textColor = const Color(0xFF4A4A4A);
  final Color borderColor = const Color(0xFFFFC3A0);

  @override
  Widget build(BuildContext context) {
    final storage = FlutterSecureStorage();
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              children: [
                SizedBox(height: 10.h),
                Row(
                  children: [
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
                          size: 20.r,
                        ),
                      ),
                    ),
                  ],
                ),
                Image.asset(
                  'assets/images/logo.png',
                  width: 200.w,
                  height: 200.h,
                ),
                Text(
                  'Welcome Back',
                  style: TextStyle(
                    fontFamily: 'Grandstander',
                    fontSize: 32.sp,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
                SizedBox(height: 20.h),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: TextFormField(
                    controller: widget.emailController,
                    cursorColor: primaryColor,
                    style: TextStyle(
                      fontFamily: 'Grandstander',
                      color: textColor,
                    ),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      prefixIcon: Icon(Icons.mail_rounded, color: primaryColor),
                      labelText: 'Email',
                      labelStyle: TextStyle(
                        fontFamily: 'Grandstander',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: primaryColor.withOpacity(0.8),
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
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: TextFormField(
                    controller: widget.passwordController,
                    enabled: true,
                    obscureText: isPasswordHidden,
                    cursorColor: primaryColor,
                    style: TextStyle(
                      fontFamily: 'Grandstander',
                      color: textColor,
                    ),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      prefixIcon: Icon(Icons.lock_rounded, color: primaryColor),
                      suffixIcon: GestureDetector(
                        onTap: () {
                          setState(() {
                            isPasswordHidden = !isPasswordHidden;
                          });
                        },
                        child: Icon(
                          isPasswordHidden
                              ? Icons.visibility_off_rounded
                              : Icons.visibility_rounded,
                          color: primaryColor,
                        ),
                      ),
                      labelText: 'Password',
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
                SizedBox(height: 10.h),
                Row(
                  children: [
                    Checkbox(
                      value: rememberMe,
                      onChanged: (value) {
                        setState(() {
                          rememberMe = value ?? false;
                        });
                      },
                      activeColor: primaryColor,
                      checkColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      side: BorderSide(color: primaryColor, width: 2.w),
                    ),
                    Text(
                      'Remember Me',
                      style: TextStyle(
                        color: textColor,
                        fontFamily: 'Grandstander',
                        fontWeight: FontWeight.bold,
                        fontSize: 14.sp,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          '/forgot_password_with_phone',
                        );
                      },
                      child: Text(
                        'Forgot Password?',
                        style: TextStyle(
                          color: primaryColor,
                          fontFamily: 'Grandstander',
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                GestureDetector(
                  onTap: () async {
                    try {
                      final response = await Dio().post(
                        'https://accessories-eshop.runasp.net/api/Auth/login',
                        data: {
                          'email': widget.emailController.text,
                          'password': widget.passwordController.text,
                        },
                      );

                      final token = response.data['accessToken'];

                      await storage.write(key: "token", value: token);

                      Navigator.pushReplacementNamed(
                        context,
                        Loading.routeName,
                      );

                      log('Login successful');
                    } catch (e) {
                      log("Login error: $e");
                    }
                  },
                  child: Image.asset(
                    'assets/images/login_Button.png',
                    width: 240.w,
                    height: 100.h,
                  ),
                ),
                Text(
                  "Or Continue With",
                  style: TextStyle(
                    color: textColor.withOpacity(0.8),
                    fontSize: 14.sp,
                    fontFamily: 'Grandstander',
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 15.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 55.w,
                      height: 55.w,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: borderColor, width: 2),
                      ),
                      child: Icon(
                        Icons.g_mobiledata,
                        color: Color(0xFF001640),
                        size: 36.r,
                      ),
                    ),
                    SizedBox(width: 15.w),
                    Container(
                      width: 55.w,
                      height: 55.w,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: borderColor, width: 2),
                      ),
                      child: Icon(
                        Icons.apple,
                        color: Color(0xFF001640),
                        size: 28.r,
                      ),
                    ),
                    SizedBox(width: 15.w),
                    Container(
                      width: 55.w,
                      height: 55.w,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: borderColor, width: 2),
                      ),
                      child: Icon(
                        Icons.facebook,
                        color: Color(0xFF001640),
                        size: 28.r,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Are you new in IRIS ",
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
                      onPressed: () {
                        Navigator.pushNamed(context, '/signup');
                      },
                      child: Text(
                        "register?",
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
