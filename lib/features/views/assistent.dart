import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tranquilty/core/utils/app_colors.dart';
import 'package:tranquilty/core/utils/text_styles.dart';
import 'package:tranquilty/core/widgets/app_image.dart';
import 'package:tranquilty/core/widgets/app_input/app_input.dart';
import 'package:tranquilty/core/widgets/custom_app_bar.dart';

class AssistentView extends StatelessWidget {
  const AssistentView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomAppBar(color: const Color(0xff284243).withValues(alpha: .15)),
            Container(
              width: MediaQuery.of(context).size.width,
              padding: EdgeInsets.fromLTRB(24.w, 50.h, 24.w, 24.h),
              color: const Color(0xff284243).withValues(alpha: .15),
              child: Column(
                children: [
                  AppImage(
                    'assistent.png',
                    height: 157.h,
                    color: AppColors.primary,
                  ),
                  SizedBox(height: 14.h),
                  Text(
                    'Hey!',
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontSize: 50.sp,
                      color: AppColors.primary,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    'I\'am your Personal Assistent',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),
            Padding(
              padding: EdgeInsets.all(24.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Make New Chat',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  AppInput(
                    labelText: 'Enter The Title Of Chat',
                    bottomPadding: 30.h,
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text('Start Chat'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
