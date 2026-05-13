import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tranquilty/core/utils/text_styles.dart';

import 'app_colors.dart';

class AppTheme {
  static ThemeData get appTheme => ThemeData().copyWith(
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.dark,
      primary: AppColors.primary,
      onPrimary: AppColors.white.withValues(alpha: .8),
      onPrimaryContainer: AppColors.white,
    ),
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      titleTextStyle: AppTextStyles.titleLarge.copyWith(
        color: AppColors.primary,
        fontSize: 24.sp,
      ),
    ),

    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(fixedSize: const Size.square(55)),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      backgroundColor: AppColors.primary,
      unselectedItemColor: AppColors.white.withValues(alpha: .5),
      selectedIconTheme: IconThemeData(color: AppColors.white),
      selectedLabelStyle: TextStyle(
        fontFamily: 'Inter',
        fontSize: 14.sp,
        fontVariations: [const FontVariation('wght', 400)],
      ),
      unselectedLabelStyle: TextStyle(
        fontFamily: 'Inter',
        fontSize: 12.sp,
        fontVariations: [const FontVariation('wght', 400)],
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primary,
        padding: EdgeInsets.zero,
        textStyle: AppTextStyles.bodyMedium.copyWith(
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          // fontWeight: FontWeight.w500,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      errorBorder: OutlineInputBorder(
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize: Size(double.infinity, 60.h),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        textStyle: AppTextStyles.bodyMedium.copyWith(
          fontWeight: FontWeight.w500,
          fontSize: 18.sp,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(8.r),
        ),
      ),
    ),

    dropdownMenuTheme: DropdownMenuThemeData(
      textStyle: AppTextStyles.bodyMedium.copyWith(
        fontSize: 14.sp,
        color: AppColors.black,
        fontFamily: 'Inter',
      ),
      menuStyle: MenuStyle(),
    ),
  );
}
