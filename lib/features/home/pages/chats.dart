import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tranquilty/core/utils/app_colors.dart';
import 'package:tranquilty/core/widgets/app_image.dart';

class Chats extends StatelessWidget {
  const Chats({super.key});

  @override
  Widget build(BuildContext context) {
    List chats = [];
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (chats.isEmpty)
            Column(
              children: [
                AppImage('chat.png', color: AppColors.primary, height: 200.h),
                SizedBox(height: 24.h),
                Text(
                  'You don\'t have any Chats yet.',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 16.sp,
                    color: AppColors.primary,
                    fontVariations: [const FontVariation('wght', 400)],
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
