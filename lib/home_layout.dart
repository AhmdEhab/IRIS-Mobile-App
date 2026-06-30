import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:iris/home_page.dart';
import 'package:iris/library_page.dart';
import 'package:iris/profile_page.dart';
import 'package:iris/search_page.dart';
import 'package:iris/user_model.dart';

class HomeLayout extends StatefulWidget {
  static const String routeName = '/home';

  const HomeLayout({super.key});

  @override
  State<HomeLayout> createState() => _HomeLayoutState();
}

class _HomeLayoutState extends State<HomeLayout> {
  int currentIndex = 0;
  UserModel? user;
  bool isLoading = true;

  final List<Widget> screens = [
    const HomePage(),
    SearchPage(),
    LibraryPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: const Color(0xFFF7F1E5),
      body: screens[currentIndex],

      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
        child: Container(
          height: 72,
          decoration: BoxDecoration(
            color: Colors.white70,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: const Color(0xFFFF7A5A).withOpacity(.12)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.08),
                blurRadius: 24,
                spreadRadius: 0,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: GNav(
              selectedIndex: currentIndex,
              onTabChange: (index) {
                setState(() {
                  currentIndex = index;
                });
              },

              gap: 8,
              duration: const Duration(milliseconds: 350),
              curve: Curves.easeOutCubic,

              backgroundColor: Colors.transparent,

              rippleColor: Colors.transparent,
              hoverColor: Colors.transparent,

              color: const Color(0xFF8A8A8A),
              activeColor: Colors.white,

              tabBackgroundColor: const Color(0xFFFF7A5A),

              haptic: true,

              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),

              textStyle: const TextStyle(
                color: Colors.white,
                fontFamily: 'Grandstander',
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),

              tabs: const [
                GButton(icon: Icons.home_rounded, text: 'Home'),
                GButton(icon: Icons.search_rounded, text: 'Search'),
                GButton(icon: Icons.book_rounded, text: 'Library'),
                GButton(icon: Icons.person_2_rounded, text: 'Profile'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
