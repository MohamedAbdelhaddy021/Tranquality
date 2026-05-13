import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tranquilty/core/utils/app_colors.dart';
import 'package:tranquilty/core/widgets/app_image.dart';

class Quotes extends StatelessWidget {
  const Quotes({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: const AssetImage('assets/images/quotes_background.jpg'),
          fit: BoxFit.cover,

          colorFilter: ColorFilter.mode(
            Colors.white.withValues(alpha: .4),
            BlendMode.srcATop,
          ),
        ),
      ),

      child: Center(
        child: Container(
          width: 400.w,
          height: 400.w,
          decoration: BoxDecoration(
            color: AppColors.white.withValues(alpha: .85),
            borderRadius: BorderRadius.circular(16.r),
          ),
          padding: EdgeInsets.all(16.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppImage('quotes.svg', color: AppColors.black),
              Text(
                'quote itself',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 34.sp,
                  color: AppColors.primary,
                  fontVariations: [const FontVariation('wght', 400)],
                ),
              ),
              Align(
                alignment: AlignmentDirectional.bottomEnd,
                child: Text(
                  'Auther',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 34.sp,
                    fontVariations: [const FontVariation('wght', 400)],
                  ),
                ),
              ),
              TextButton.icon(
                onPressed: () {},
                label: const Text('copy'),
                icon: const Icon(Icons.copy_rounded),
                style: TextButton.styleFrom(
                  iconSize: 25.r,
                  iconAlignment: IconAlignment.end,
                  elevation: 0,
                  overlayColor: Colors.transparent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
