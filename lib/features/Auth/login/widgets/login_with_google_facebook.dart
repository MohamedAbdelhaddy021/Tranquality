import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tranquilty/core/utils/app_colors.dart';
import 'package:tranquilty/core/widgets/app_image.dart';

class LoginWithGoogleFacebook extends StatelessWidget {
  const LoginWithGoogleFacebook(
    this.isFromGoogle, {
    super.key,
    required this.label,
    this.onPressed,
  });
  final String label;
  final void Function()? onPressed;
  final bool isFromGoogle;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60.h,
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: isFromGoogle
            ? AppColors.green.withValues(alpha: .5)
            : AppColors.blue.withValues(alpha: .3),
        boxShadow: [
          BoxShadow(
            blurRadius: 8,
            offset: const Offset(0, 4),
            color: AppColors.black.withValues(alpha: .1),
          ),
        ],
      ),
      child: TextButton.icon(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          elevation: .5,
          minimumSize: const Size.fromWidth(double.infinity),
          alignment: Alignment.centerLeft,
          shape: BeveledRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(8.r),
          ),
        ),
        label: Text(
          label,
          style: TextStyle(
            color: AppColors.white,
            fontSize: 18.sp,
            fontFamily: 'Inter',
            fontVariations: [const FontVariation("wght", 700)],
          ),
        ),
        icon: Container(
          width: 60.w,
          height: 60.w,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8.r),
              bottomLeft: Radius.circular(8.r),
            ),
          ),
          child: Center(
            child: AppImage(
              isFromGoogle ? 'google.svg' : 'facebook.svg',
              width: 35.w,
            ),
          ),
        ),
      ),
    );
  }
}
