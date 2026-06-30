import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iris/api_service.dart';
import 'package:iris/user_model.dart';

class ProfilePage extends StatefulWidget {
  ProfilePage({super.key});
  String routename = '/profile';

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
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
      backgroundColor: Color(0xffF7F1E5),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 50.h),
            Row(
              children: [
                SizedBox(width: 300.w),
                Image.asset("assets/images/settingsbutton.png"),
              ],
            ),

            SizedBox(height: 5.h),
            Row(
              children: [
                SizedBox(width: 290.w),
                Text(
                  "Sign Out",
                  style: TextStyle(
                    color: Colors.red,
                    fontFamily: "Grandstander",
                    fontWeight: FontWeight.w600,
                    fontSize: 14.sp,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                SizedBox(width: 30.w),
                Column(
                  children: [
                    CircleAvatar(
                      radius: 70.r,
                      backgroundImage: AssetImage(
                        "assets/images/profile (2).png",
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 10.w),
                Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          displayName,
                          style: TextStyle(
                            fontFamily: 'Grandstander',
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),

                    Row(
                      children: [
                        Text(
                          "Intimidator",
                          style: TextStyle(
                            fontFamily: 'Grandstander',
                            fontSize: 11.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),

                    Row(children: [Image.asset("assets/images/Ret.png")]),
                  ],
                ),
              ],
            ),

            SizedBox(height: 40.h),

            Image.asset("assets/images/Loading.png"),
            SizedBox(height: 30.h),

            Image.asset("assets/images/become.png"),
            SizedBox(height: 20.h),
            Image.asset("assets/images/Overall progress.png"),
            SizedBox(height: 30.h),
            Row(
              children: [
                SizedBox(width: 20.w),
                Text(
                  "Your Activity",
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
            SizedBox(height: 20.h),

            Image.asset("assets/images/Kid’s activity.png"),
            SizedBox(height: 30.h),

            Row(
              children: [
                SizedBox(width: 20.w),
                Text(
                  "Skilled Required",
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
            SizedBox(height: 20.h),

            Image.asset("assets/images/Skilled acquired.png"),
            SizedBox(height: 100.h),
          ],
        ),
      ),
    );
  }
}
