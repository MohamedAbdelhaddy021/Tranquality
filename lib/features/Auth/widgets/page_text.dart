import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tranquilty/core/utils/text_styles.dart';

class PageText extends StatelessWidget {
  const PageText({super.key, required this.title, this.subTitle});
  final String title;
  final String? subTitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.bodyMedium.copyWith(
            fontSize: 24.sp,
            fontVariations: [const FontVariation('wght', 400)],
          ),
        ),
        SizedBox(height: 8.h),
        if (subTitle != null)
          Text(
            subTitle!,
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.w500,
              fontSize: 16.sp,
            ),
          ),
      ],
    );
  }
}
