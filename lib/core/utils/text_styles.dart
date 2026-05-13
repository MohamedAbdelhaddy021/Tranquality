import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextStyles {
  static TextStyle get titleLarge => TextStyle(
    fontSize: 32.sp,
    fontFamily: 'Inter',
    fontVariations: [const FontVariation('wght', 700)],
  );
  static TextStyle get bodyMedium => TextStyle(
    fontSize: 22.sp,
    fontFamily: 'Inter',
    fontVariations: [
      const FontVariation('wght', 400),
      const FontVariation('wght', 500),
    ],
  );
}
