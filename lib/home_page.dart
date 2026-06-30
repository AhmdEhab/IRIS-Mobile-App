import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iris/api_service.dart';
import 'package:iris/user_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  static const String routeName = '/home1';

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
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
    return Scaffold(
      backgroundColor: Color(0xFFF7F1E5),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 10),
            Column(
              children: [
                SizedBox(height: 40.h),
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

                      SizedBox(width: 75.w),

                      CircleAvatar(
                        radius: 30.r,
                        backgroundImage: AssetImage(
                          "assets/images/profile (2).png",
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {},
                      child: Image.asset("assets/images/Notification.png"),
                    ),

                    GestureDetector(
                      onTap: () {},
                      child: Image.asset("assets/images/Achievements.png"),
                    ),

                    GestureDetector(
                      onTap: () {},
                      child: Image.asset("assets/images/favourite.png"),
                    ),

                    GestureDetector(
                      onTap: () {},
                      child: Image.asset("assets/images/gift.png"),
                    ),
                  ],
                ),

                SizedBox(height: 15.h),
                GestureDetector(
                  onTap: () {},
                  child: Image.asset("assets/images/Banner.png"),
                ),
              ],
            ),
            SizedBox(height: 15.h),

            Row(
              children: [
                SizedBox(width: 20.w),
                Text(
                  "Choose Interest",
                  style: TextStyle(
                    fontFamily: 'Grandstander',
                    fontSize: 19.sp,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF000000),
                  ),
                ),
                SizedBox(width: 120.w),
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
                SizedBox(width: 10.w),
                GestureDetector(
                  onTap: () {},
                  child: Image.asset("assets/images/Nature.png"),
                ),
                SizedBox(width: 10.w),
                GestureDetector(
                  onTap: () {},
                  child: Image.asset("assets/images/Nature (1).png"),
                ),
                SizedBox(width: 10.w),
                GestureDetector(
                  onTap: () {},
                  child: Image.asset("assets/images/Nature (2).png"),
                ),
                SizedBox(width: 10.w),
              ],
            ),

            SizedBox(height: 10.h),
            Row(
              children: [
                SizedBox(width: 20.w),
                Text(
                  "Popular This Week",
                  style: TextStyle(
                    fontFamily: 'Grandstander',
                    fontSize: 19.sp,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF000000),
                  ),
                ),
                SizedBox(width: 96.w),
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
            SizedBox(height: 15.h),
            Row(
              children: [Image.asset("assets/images/Popular this week!.png")],
            ),

            Row(
              children: [
                Image.asset("assets/images/Popular this week! (1).png"),
              ],
            ),

            Row(
              children: [
                SizedBox(width: 20.w),
                Text(
                  "Learning Path",
                  style: TextStyle(
                    fontFamily: 'Grandstander',
                    fontSize: 19.sp,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF000000),
                  ),
                ),
                SizedBox(width: 9.w),

                Image.asset("assets/images/new.png"),

                SizedBox(width: 70.w),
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

            Row(
              children: [
                SizedBox(width: 20.w),
                Text(
                  "long established fact that a reader will be",
                  style: TextStyle(
                    fontFamily: 'Grandstander',
                    fontSize: 10.sp,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                SizedBox(width: 20.w),
                Image.asset("assets/images/Learning path.png"),
                SizedBox(width: 20.w),
                Image.asset("assets/images/lifeskills.png"),
              ],
            ),
            SizedBox(height: 20.h),
            Row(
              children: [
                SizedBox(width: 20.w),
                Image.asset("assets/images/shapes.png"),
                SizedBox(width: 20.w),
                Image.asset("assets/images/stories.png"),
              ],
            ),

            SizedBox(height: 100.h),
          ],
        ),
      ),
    );
  }
}
