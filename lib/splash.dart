import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Splash extends StatelessWidget {
  Splash({super.key});
  String routeName = '/splash';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F1E5),
      body: Column(
        children: [
          Container(
            decoration: 
            const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/Background.png'),
                fit: BoxFit.cover,
              ),
            ),

            
            child: Center(
              child: Column(
                children: [
                  SizedBox(height: 90.h),
                  Image.asset(
                    'assets/images/logo.png',
                    width: 500,
                    height: 500,
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 50.h),

        GestureDetector(
  onTap: () {
    Navigator.pushNamed(context, '/onboarding');
  },
  child: Image.asset(
    'assets/images/Button.png',
    width: 300.w,
  ),
)
        ],
      ),
    );
  }
}
