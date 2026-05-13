import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tranquilty/core/services/helper_methods.dart';
import 'package:tranquilty/core/utils/app_colors.dart';
import 'package:tranquilty/core/utils/text_styles.dart';
import 'package:tranquilty/core/widgets/app_image.dart';
import 'package:tranquilty/features/Auth/login/view.dart';
import 'package:tranquilty/features/onboarding/model/on_boarding.dart';

class OnBoardingView extends StatefulWidget {
  const OnBoardingView({super.key});

  @override
  State<OnBoardingView> createState() => _OnBoardingViewState();
}

class _OnBoardingViewState extends State<OnBoardingView> {
  List<OnBoardingModel> onboardingPages = [
    OnBoardingModel(
      title: 'Feel Free',
      subTitle:
          "because I'm the friendly chatbot here to assist you with anything you need.",
      imgUrl: "on_boarding1.png",
    ),
    OnBoardingModel(
      title: 'Ask For Anything',
      subTitle:
          "I'm your friendly neighborhood chatbot ready to assist you with any questions or concerns.",
      imgUrl: "on_boarding2.png",
    ),
    OnBoardingModel(
      title: 'Your Secert is Safe',
      subTitle: "Our platform prioritizes your privacy and security",
      imgUrl: "on_boarding3.png",
    ),
  ];

  int currentPage = 0;
  final pageController = PageController();
  void nextPage(int index) {
    currentPage = index;
    log(currentPage.toString());
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: pageController,
              onPageChanged: nextPage,
              itemCount: onboardingPages.length,
              itemBuilder: (context, index) =>
                  _Item(key: ValueKey(index), model: onboardingPages[index]),
            ),
          ),

          Padding(
            padding: EdgeInsets.fromLTRB(19.w, 0, 12.w, 24.h),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (currentPage != onboardingPages.length - 1)
                  TextButton(
                    onPressed: () {
                      //ToDo:"Navigate to Login"
                      // navigateTo(page);
                    },
                    child: Text(
                      'SKIP',
                      style: AppTextStyles.bodyMedium.copyWith(fontSize: 16.sp),
                    ),
                  ),
                const Spacer(),
                IconButton.filled(
                  onPressed: () {
                    if (currentPage == onboardingPages.length - 1) {
                      navigateTo(const LoginView());
                      return;
                    }
                    pageController.nextPage(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                    );
                  },
                  icon: Icon(Icons.arrow_forward_ios, color: AppColors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}

class _Item extends StatelessWidget {
  const _Item({super.key, required this.model});
  final OnBoardingModel model;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppImage(model.imgUrl),
        Padding(
          padding: EdgeInsets.fromLTRB(19.w, 24.h, 12.w, 24.h),
          child: Text(model.title, style: AppTextStyles.titleLarge),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(19.w, 0, 12.w, 24.h),
          child: Text(
            model.subTitle,
            textScaler: const TextScaler.linear(.9),
            style: AppTextStyles.bodyMedium,
          ),
        ),
      ],
    );
  }
}
