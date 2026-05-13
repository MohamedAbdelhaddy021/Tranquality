import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tranquilty/core/utils/app_colors.dart';
import 'package:tranquilty/core/utils/text_styles.dart';
import 'package:tranquilty/core/widgets/app_image.dart';

class AboutUsView extends StatelessWidget {
  const AboutUsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(Icons.arrow_back, color: AppColors.primary),
        ),
        title: Text('About Us', style: TextStyle(color: AppColors.black)),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 30.h),
        child: Column(
          children: [
            AppImage('app_logo.png', height: 238.h),
            SizedBox(height: 24.h),
            Text(
              'Welcome to Tranquility\nwhere relaxation meets innovation.',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.black,
                fontSize: 20.sp,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              textAlign: TextAlign.justify,
              'Tempor occaecat laborum nulla sit ea. Consectetur officia ea labore nostrud laboris ea cupidatat cillum dolore enim velit voluptate ad. Enim reprehenderit labore nostrud laborum sint eiusmod dolore ad ut duis ipsum. Labore occaecat qui incididunt esse ullamco Lorem incididunt qui velit incididunt excepteur anim. Voluptate consectetur commodo ad sunt adipisicing consectetur irure. Est proident ad culpa magna cupidatat consequat ad fugiat duis fugiat eu tempor aliqua. Non aliqua sint laboris dolor elit voluptate tempor officia dolore.Anim nulla Lorem fugiat dolore deserunt nostrud aliquip do occaecat elit officia ipsum. Nostrud in sit esse cillum. Ea consectetur sit voluptate ullamco. Tempor ut minim consectetur enim duis ullamco tempor amet occaecat commodo cillum nulla.',
              style: TextStyle(
                fontSize: 16.sp,
                fontFamily: 'Inter',
                fontVariations: [const FontVariation('wght', 400)],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
