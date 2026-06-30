import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginOrSignup extends StatelessWidget {
  LoginOrSignup({super.key});
  String routeName = '/login_or_signup';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F1E5),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 100.h,),
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, '/login');
              },
              child: Image.asset(
                'assets/images/login.png',
                width: 300.w,
                height: 300.h,
              ),
            ),
              SizedBox(height: 30.h,),
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, '/signup');
              },
              child: Image.asset(
                'assets/images/signup.png',
                width: 300.w,
                height: 300.h,
              ),
            ),
          
          ],
        ),
      ),
    );
  }
}