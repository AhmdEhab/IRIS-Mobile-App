import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iris/quiz/third.dart';

class SecondQuiz extends StatelessWidget {
  const SecondQuiz({super.key});
  static const String routeName = '/secondquiz';

  @override
  Widget build(BuildContext context) {
    int count = ModalRoute.of(context)!.settings.arguments as int;
    int currentQuestion = 2;
    return Scaffold(
      backgroundColor: Color(0xFFF7F1E5),
      body: Column(
        children: [
          SizedBox(height: 60.h),
          Row(
            children: [
              SizedBox(width: 10.w),
              Text(
                'Question 2',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Grandstander',
                  fontSize: 28.sp,
                  color: Color(0xFFFF7A5A),
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          Text(
            'Choose the circle',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Grandstander',
              fontSize: 28.sp,
              color: Color(0xFFFF7A5A),
            ),
          ),
          SizedBox(height: 40.h),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () async {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.red,
                      duration: const Duration(seconds: 2),
                      content: const Text(
                        "Wrong Answer!",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Grandstander',
                          fontSize: 15,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  );
                  await Future.delayed(const Duration(seconds: 2));
                  Navigator.pushReplacementNamed(
                    context,
                    ThirdQuiz.routeName,
                    arguments: count,
                  );
                },
                child: Image.asset(
                  'assets/images/tra.png',
                  width: 150.w,
                  height: 200.h,
                ),
              ),
              SizedBox(width: 20.w),
              GestureDetector(
                onTap: () async {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.red,
                      duration: const Duration(seconds: 2),
                      content: const Text(
                        "Wrong Answer!",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Grandstander',
                          fontSize: 15,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  );
                  await Future.delayed(const Duration(seconds: 2));
                  Navigator.pushReplacementNamed(
                    context,
                    ThirdQuiz.routeName,
                    arguments: count,
                  );
                },
                child: Image.asset(
                  'assets/images/square.png',
                  width: 150.w,
                  height: 200.h,
                ),
              ),
            ],
          ),

          SizedBox(height: 20.h),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () async {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.red,
                      duration: const Duration(seconds: 2),
                      content: const Text(
                        "Wrong Answer!",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Grandstander',
                          fontSize: 15,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  );
                  await Future.delayed(const Duration(seconds: 2));
                  Navigator.pushReplacementNamed(
                    context,
                    ThirdQuiz.routeName,
                    arguments: count,
                  );
                },
                child: Image.asset(
                  'assets/images/star.png',
                  width: 150.w,
                  height: 200.h,
                ),
              ),
              SizedBox(width: 20.w),
              GestureDetector(
                onTap: () async {
                  count++;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.green,
                      duration: const Duration(seconds: 2),
                      content: const Text(
                        "Correct Answer!",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Grandstander',
                          fontSize: 15,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  );

                  await Future.delayed(const Duration(seconds: 2));

                  Navigator.pushReplacementNamed(
                    context,
                    ThirdQuiz.routeName,
                    arguments: count,
                  );
                },
                child: Image.asset(
                  'assets/images/circle.png',
                  width: 150.w,
                  height: 200.h,
                ),
              ),
            ],
          ),

          SizedBox(height: 50.h),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              5,
              (index) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: index < currentQuestion
                      ? const Color(0xFFFF7A5A)
                      : Colors.grey.shade300,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
