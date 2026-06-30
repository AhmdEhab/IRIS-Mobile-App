import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iris/congrats.dart';
import 'package:iris/home_layout.dart';
import 'package:iris/home_page.dart';
import 'package:iris/library_page.dart';
import 'package:iris/loading.dart';
import 'package:iris/login_or_signup.dart';
import 'package:iris/login.dart';
import 'package:iris/on_boarding.dart';
import 'package:iris/profile_page.dart';
import 'package:iris/quiz/fifth.dart';
import 'package:iris/quiz/first.dart';
import 'package:iris/quiz/fourth.dart';
import 'package:iris/quiz/second.dart';
import 'package:iris/quiz/third.dart';
import 'package:iris/score.dart';
import 'package:iris/search_page.dart';
import 'package:iris/signup.dart';
import 'package:iris/splash.dart';
import 'package:iris/story.dart';
import 'package:iris/story_datailed.dart';
import 'package:iris/story_very_detailed.dart';
import 'package:iris/syndrome.dart';
import 'package:iris/verfication.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 813),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: '/Splash',
        routes: {
          '/Splash': (context) => Splash(),
          OnBoarding().routeName: (context) => OnBoarding(),
          LoginOrSignup().routeName: (context) => LoginOrSignup(),
          Login().routeName: (context) => Login(),
          Signup().routeName: (context) => Signup(),
          VerificationScreen().routeName: (context) => VerificationScreen(),
          Congrats().routeName: (context) => Congrats(),
          Syndrome().routeName: (context) => Syndrome(),
          FirstQuiz.routeName: (context) => FirstQuiz(),
          SecondQuiz.routeName: (context) => SecondQuiz(),
          ThirdQuiz.routeName: (context) => ThirdQuiz(),
          FourthQuiz.routeName: (context) => FourthQuiz(),
          FifthQuiz.routeName: (context) => FifthQuiz(),
          Score.routeName: (context) => Score(),
          Loading.routeName: (context) => Loading(),
          HomePage.routeName: (context) => HomePage(),
          HomeLayout.routeName: (context) => HomeLayout(),
          SearchPage().routeName: (context) => SearchPage(),
          LibraryPage().routeName: (context) => LibraryPage(),
          Story().routename: (context) => Story(),
          StoryDetailed().routename: (context) => StoryDetailed(),
          StoryVeryDetailed().routename: (context) => StoryVeryDetailed(),
          ProfilePage().routename: (context) => ProfilePage(),
        },
      ),
    );
  }
}
