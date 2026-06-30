import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dio/dio.dart';

class Signup extends StatefulWidget {
  Signup({super.key});
  String routeName = '/signup';

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  String? selectedCondition;
  bool isPasswordHidden = true;
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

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
                SizedBox(height: 10.h),
                Text(
                  'Create Account',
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
                    enabled: true,
                    controller: firstNameController,
                    cursorColor: primaryColor,
                    style: TextStyle(
                      fontFamily: 'Grandstander',
                      color: textColor,
                    ),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      prefixIcon: Icon(
                        Icons.person_rounded,
                        color: primaryColor,
                      ),
                      labelText: "Child's Name",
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
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: TextFormField(
                    enabled: true,
                    controller: lastNameController,
                    cursorColor: primaryColor,
                    style: TextStyle(
                      fontFamily: 'Grandstander',
                      color: textColor,
                    ),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      prefixIcon: Icon(
                        Icons.person_rounded,
                        color: primaryColor,
                      ),
                      labelText: "Father's Name",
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
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: TextFormField(
                    enabled: true,
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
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

                Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: TextFormField(
                    enabled: true,
                    keyboardType: TextInputType.number,
                    cursorColor: primaryColor,
                    style: TextStyle(
                      fontFamily: 'Grandstander',
                      color: textColor,
                    ),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      prefixIcon: Icon(
                        Icons.calendar_month_rounded,
                        color: primaryColor,
                      ),
                      labelText: 'Age',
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
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: TextFormField(
                    enabled: true,
                    cursorColor: primaryColor,
                    style: TextStyle(
                      fontFamily: 'Grandstander',
                      color: textColor,
                    ),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      prefixIcon: Icon(
                        Icons.location_on_rounded,
                        color: primaryColor,
                      ),
                      labelText: 'Governorate',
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
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: TextFormField(
                    controller: passwordController,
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
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: TextFormField(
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
                      labelText: 'Confirm Password',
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
                    final dio = Dio();
                    try {
                      final response = await dio.post(
                        'https://accessories-eshop.runasp.net/api/auth/Register',
                        data: {
                          "firstName": firstNameController.text,
                          "lastName": lastNameController.text,
                          "email": emailController.text,
                          "password": passwordController.text,
                        },
                      );

                      log(response.statusCode.toString());
                      if (response.statusCode == 200) {
                        Navigator.pushNamed(
                          context,
                          '/verfication',
                          arguments: emailController.text,
                        );
                      }
                    } catch (e) {
                      log('Error: $e');
                    }
                  },
                  child: Image.asset(
                    "assets/images/sign_Button.png",
                    width: 260.w,
                    height: 65.h,
                  ),
                ),
                SizedBox(height: 20.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account? ",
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
                      onPressed: () async {
                        // final dio = Dio();
                        // try {
                        //   final response = await dio.post(
                        //     'https://accessories-eshop.runasp.net/api/auth/Register',
                        //     data: {
                        //       "firstName": "${firstNameController.text}",
                        //       "lastName": "${lastNameController.text}",
                        //       "email": "${emailController.text}",
                        //       "password": "${passwordController.text}",
                        //     },
                        //   );
                        //   if (response.statusCode == 200) {
                        //     Navigator.pushNamed(
                        //       context,
                        //       'verfication',
                        //       arguments: emailController.text,
                        //     );
                        //   }
                        // } catch (e) {
                        //   log('Error: $e');
                        // }
                      },
                      child: Text(
                        "login",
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
