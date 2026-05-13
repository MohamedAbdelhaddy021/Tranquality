import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tranquilty/core/widgets/app_image.dart';
import 'package:tranquilty/core/widgets/app_input/app_input.dart';
import 'package:tranquilty/core/widgets/custom_app_bar.dart';
import 'package:tranquilty/features/Auth/widgets/page_text.dart';

class ChangePasswordView extends StatelessWidget {
  const ChangePasswordView({super.key, this.isFromEditProfile = false});
  final bool isFromEditProfile;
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
            PageText(
              title: isFromEditProfile
                  ? 'Change Your Password '
                  : 'Create New Password',
              subTitle: isFromEditProfile
                  ? null
                  : 'create your new password to log in !',
            ),
            SizedBox(height: 28.h),
            if (isFromEditProfile)
              AppInput(labelText: 'Old Password', isPassword: true),
            AppInput(labelText: 'Password', isPassword: true),
            AppInput(
              labelText: 'Confirm password',
              isPassword: true,
              bottomPadding: 62,
            ),
            ElevatedButton(
              onPressed: () {},
              child: Text(isFromEditProfile ? 'Change Password' : 'Confirm'),
            ),
          ],
        ),
      ),
    );
  }
}
