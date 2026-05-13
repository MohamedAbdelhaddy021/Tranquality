import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:tranquilty/core/widgets/app_image.dart';
import 'package:tranquilty/core/widgets/custom_app_bar.dart';
import 'package:tranquilty/core/widgets/otp_input.dart';
import 'package:tranquilty/features/Auth/widgets/page_text.dart';

class OtpView extends StatefulWidget {
  const OtpView({super.key});

  @override
  State<OtpView> createState() => _OtpViewState();
}

class _OtpViewState extends State<OtpView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppImage('password.png'),
            SizedBox(height: 24.h),
            const PageText(
              title: 'Verification',
              subTitle: 'Please enter the code sent on your email.',
            ),
            SizedBox(height: 36.h),
            const OtpInput(),
            Row(
              children: [
                Text(
                  'Didn\'t receive a code? ',
                  style: TextStyle(fontSize: 14.sp, fontFamily: 'Inter'),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text('Resend', style: TextStyle(fontSize: 16.sp)),
                ),
                const Spacer(),
                const Text('1:23'),
              ],
            ),
            SizedBox(height: 24.h),
            ElevatedButton(onPressed: () {}, child: const Text('Verify')),
          ],
        ),
      ),
    );
  }
}
