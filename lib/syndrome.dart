import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iris/quiz/first.dart';

class Syndrome extends StatelessWidget {
  Syndrome({super.key});
  String routeName = '/syndrome';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F1E5),

      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 90),
            Center(
              child: Column(
                children: [
                  Text(
                    "Hi Friend",
                    style: TextStyle(
                      fontFamily: 'Grandstander',
                      fontSize: 28.sp,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFF7A5A),
                    ),
                  ),
                  Text(
                    "Let's Get Started",
                    style: TextStyle(
                      fontFamily: 'Grandstander',
                      fontSize: 28.sp,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFF7A5A),
                    ),
                  ),
                  Center(
                    child: Text(
                      "Pick one to begin your journey!",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Grandstander',
                        fontSize: 15.sp,
                        fontWeight: FontWeight.normal,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, FirstQuiz.routeName);
                  },
                  child: Image.asset(
                    'assets/images/down.png',
                    width: 200,
                    height: 200,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, FirstQuiz.routeName);
                  },
                  child: Image.asset(
                    'assets/images/autism.png',
                    width: 200,
                    height: 200,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, FirstQuiz.routeName);
                  },
                  child: Image.asset(
                    'assets/images/fragile.png',
                    width: 200,
                    height: 200,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, FirstQuiz.routeName);
                  },
                  child: Image.asset(
                    'assets/images/williams.png',
                    width: 200,
                    height: 200,
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
