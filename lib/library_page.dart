import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iris/api_service.dart';
import 'package:iris/story.dart';
import 'package:iris/user_model.dart';

class LibraryPage extends StatefulWidget {
  String routeName = '/library';
  LibraryPage({super.key});

  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage> {
  UserModel? user;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchUser();
  }

  Future<void> fetchUser() async {
    try {
      final fetchedUser = await ApiService().getMe();

      setState(() {
        user = fetchedUser;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Failed to load user: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        backgroundColor: Color(0xFFF7F1E5),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final displayName = user!.fullName;
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 60.h),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                SizedBox(width: 5.w),
                Text(
                  "Hi!",
                  style: TextStyle(
                    fontFamily: 'Grandstander',
                    fontSize: 20.sp,
                    color: Colors.grey[800],
                  ),
                ),
                SizedBox(width: 5.w),

                Text(
                  displayName,
                  style: TextStyle(
                    fontFamily: 'Grandstander',
                    fontSize: 26.sp,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFFF7A5A),
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              SizedBox(width: 20.w),
              Text(
                "Let's Learn Something New Today",
                style: TextStyle(
                  fontFamily: 'Grandstander',
                  fontSize: 11.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          GestureDetector(
            onTap: () {},
            child: Image.asset("assets/images/Banner1.png"),
          ),

          SizedBox(height: 20.h),

          Row(
            children: [
              SizedBox(width: 20.w),
              Text(
                "Category",
                style: TextStyle(
                  fontFamily: 'Grandstander',
                  fontSize: 19.sp,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF000000),
                ),
              ),
              SizedBox(width: 180.w),
              GestureDetector(
                onTap: () {},
                child: Text(
                  "See all",
                  style: TextStyle(
                    fontFamily: 'Grandstander',
                    fontSize: 19.sp,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFFF7A5A),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 10.h),

          Row(
            children: [
              GestureDetector(
                onTap: () {},
                child: Image.asset("assets/images/nature1.png", height: 100.h),
              ),
              SizedBox(width: 5.w),
              GestureDetector(
                onTap: () {},
                child: Image.asset("assets/images/fantasy.png", height: 100.h),
              ),
              SizedBox(width: 5.w),
              GestureDetector(
                onTap: () {},
                child: Image.asset("assets/images/science.png", height: 100.h),
              ),
              SizedBox(width: 5.w),
              GestureDetector(
                onTap: () {},
                child: Image.asset("assets/images/music.png", height: 100.h),
              ),
            ],
          ),

          SizedBox(height: 20.h),

          Row(
            children: [
              SizedBox(width: 20.w),
              Text(
                "Popular Now",
                style: TextStyle(
                  fontFamily: 'Grandstander',
                  fontSize: 19.sp,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF000000),
                ),
              ),
              SizedBox(width: 150.w),
              GestureDetector(
                onTap: () {},
                child: Text(
                  "See all",
                  style: TextStyle(
                    fontFamily: 'Grandstander',
                    fontSize: 19.sp,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFFF7A5A),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 10.h),

          Row(
            children: [
              SizedBox(width: 20.w),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, Story().routename);
                },
                child: Image.asset("assets/images/Popular now.png"),
              ),
              SizedBox(width: 20.w),
              GestureDetector(
                onTap: () {},
                child: Image.asset("assets/images/Popular now1.png"),
              ),
            ],
          ),
          SizedBox(height: 20.h),

          Row(
            children: [
              SizedBox(width: 20.w),
              GestureDetector(
                onTap: () {},
                child: Image.asset("assets/images/Popular now2.png"),
              ),
              SizedBox(width: 20.w),
              GestureDetector(
                onTap: () {},
                child: Image.asset("assets/images/Popular now3.png"),
              ),
            ],
          ),

          SizedBox(height: 20.h),

          Row(
            children: [
              SizedBox(width: 20.w),
              Text(
                "Continue Reading",
                style: TextStyle(
                  fontFamily: 'Grandstander',
                  fontSize: 19.sp,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF000000),
                ),
              ),
              SizedBox(width: 100.w),
              GestureDetector(
                onTap: () {},
                child: Text(
                  "See all",
                  style: TextStyle(
                    fontFamily: 'Grandstander',
                    fontSize: 19.sp,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFFF7A5A),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 20.h),

          Row(
            children: [
              GestureDetector(
                onTap: () {},
                child: Image.asset("assets/images/Continue reading.png"),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Row(
            children: [
              GestureDetector(
                onTap: () {},
                child: Image.asset("assets/images/Continue reading (1).png"),
              ),
            ],
          ),

          SizedBox(height: 150.h),
        ],
      ),
    );
  }
}
