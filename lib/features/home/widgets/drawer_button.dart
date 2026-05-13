import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tranquilty/core/services/helper_methods.dart';
import 'package:tranquilty/core/utils/app_colors.dart';

class CustomDrawerButton extends StatelessWidget {
  const CustomDrawerButton({
    super.key,
    required this.title,
    required this.icon,
    this.color,
    this.textColor,
    this.onPressed,
    this.iconColor,
    this.page,
  });
  final String title;
  final IconData icon;
  final Color? color, textColor, iconColor;
  final void Function()? onPressed;
  final Widget? page;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 18.5.h),
      child: ElevatedButton.icon(
        onPressed:
            onPressed ??
            () {
              if (page != null) {
                navigateTo(page!);
              }
            },
        label: Text(title),
        icon: Icon(icon),
        style: ElevatedButton.styleFrom(
          backgroundColor:
              color ?? const Color(0xff284243).withValues(alpha: 1 / 100),
          alignment: Alignment.centerLeft,
          iconSize: 28.r,
          iconColor: iconColor,
          foregroundColor: textColor ?? AppColors.black,
          shadowColor: color ?? const Color(0xff284243).withValues(alpha: .17),
          textStyle: TextStyle(
            fontSize: 16.sp,
            fontVariations: [const FontVariation('wght', 400)],
          ),
        ),
      ),
    );
  }
}
