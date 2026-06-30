import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnBoarding extends StatelessWidget {
  OnBoarding({super.key});
  String routeName = '/onboarding';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F1E5),
      body : 
      Column(
        children:[
          SizedBox(height: 90.h,),
         Image.asset(
        'assets/images/on_boarding.png',
      ),

      SizedBox(height: 30.h,),
      Image.asset(
        'assets/images/wise.png',),

        SizedBox(height: 30.h,),
        Image.asset(
        'assets/images/smallwise.png',),
  
        SizedBox(height: 15.h,),
        GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, '/login_or_signup');
          },
          child: Center(
            child: Image.asset(
            'assets/images/Button1.png',
            width: 250.w,
            height: 100.h,
            ),
          ),
        ),
        ]
      ),
    );
  }
}