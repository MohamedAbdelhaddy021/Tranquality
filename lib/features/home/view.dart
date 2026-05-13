import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tranquilty/core/services/helper_methods.dart';
import 'package:tranquilty/core/utils/app_colors.dart';
import 'package:tranquilty/core/utils/text_styles.dart';
import 'package:tranquilty/core/widgets/app_image.dart';
import 'package:tranquilty/features/home/pages/quotes.dart';
import 'package:tranquilty/features/home/widgets/drawer_button.dart';
import 'package:tranquilty/features/views/about_us.dart';
import 'package:tranquilty/features/views/assistent.dart';
import 'package:tranquilty/features/views/suggestion.dart';

import 'pages/chats.dart';
import 'pages/profile.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List<String> pageTitle = ['Chats', 'Quotes', 'Edit Profile'];
  List<Widget> pages = [const Chats(), const Quotes(), const EditProfile()];
  int currentIndex = 0;
  void selectPage(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  bool activeEasyLogin = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          navigateTo(const AssistentView());
        },
        child: const AppImage('assistent.svg'),
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        child: pages[currentIndex],
      ),
      drawer: Drawer(
        backgroundColor: AppColors.white,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.only(top: 50.h, bottom: 28.h),
              decoration: BoxDecoration(
                color: AppColors.primary,

                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(25.r),
                  bottomRight: Radius.circular(25.r),
                ),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 70.r,
                    foregroundImage: const AssetImage(
                      'assets/images/profile.jpg',
                    ),
                  ),
                  SizedBox(height: 17.h),
                  Text(
                    'Mohamed Abdelhady',
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontSize: 16.sp,
                      color: AppColors.white,
                      fontVariations: [const FontVariation('wght', 400)],
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    '01044262170',
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontSize: 16.sp,
                      color: AppColors.white,
                      fontVariations: [const FontVariation('wght', 400)],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                children: [
                  const CustomDrawerButton(
                    title: "About Us",
                    icon: Icons.info_outline,
                    page: AboutUsView(),
                  ),
                  const CustomDrawerButton(
                    title: "Rate Our App",
                    icon: Icons.star_outline_outlined,
                  ),
                  const CustomDrawerButton(
                    title: "Suggestions",
                    icon: Icons.settings_suggest_outlined,
                    page: SuggestionView()
                  ),
                  Stack(
                    alignment: AlignmentGeometry.centerEnd,
                    children: [
                      const AbsorbPointer(
                        absorbing: true,
                        child: CustomDrawerButton(
                          title: "Enable Easy Login",
                          icon: Icons.fingerprint,
                        ),
                      ),
                      Positioned(
                        bottom: 22,
                        child: Transform.scale(
                          scale: .8,
                          child: CupertinoSwitch(
                            value: activeEasyLogin,
                            inactiveTrackColor: Colors.grey,
                            activeTrackColor: const Color(0xff2F65F0),
                            onChanged: (value) {
                              activeEasyLogin = value;
                              log(value.toString());
                              setState(() {});
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  CustomDrawerButton(
                    title: 'Logout',
                    icon: Icons.logout_rounded,
                    iconColor: const Color(0xffFF2F2F),
                    textColor: const Color(0xffF60000),
                    color: const Color(0xffFF3A3A).withValues(alpha: .1),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        leading: Builder(
          builder: (context) => IconButton(
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
            icon: Icon(Icons.menu, color: AppColors.primary),
            style: IconButton.styleFrom(
              backgroundColor: Colors.transparent,
              iconSize: 30,
            ),
          ),
        ),
        title: Text(pageTitle[currentIndex]),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: selectPage,
        items: const [
          BottomNavigationBarItem(icon: AppImage('chats.svg'), label: 'Chats'),
          BottomNavigationBarItem(
            icon: AppImage('quotes.svg'),
            label: 'Quotes',
          ),
          BottomNavigationBarItem(
            icon: AppImage('profile.svg'),
            label: 'Person',
          ),
        ],
      ),
    );
  }
}
