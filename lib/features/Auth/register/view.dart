import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tranquilty/core/utils/app_colors.dart';
import 'package:tranquilty/core/widgets/app_input/app_input.dart';
import 'package:tranquilty/core/widgets/custom_app_bar.dart';
import 'package:tranquilty/features/Auth/login/widgets/is_login_page.dart';

import '../../../core/widgets/app_drop_down.dart' show AppDropDown;

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(24.w,0,24.w,24.w),
          child: Column(
            children: [
              const CustomAppBar(),
              Stack(
                alignment: AlignmentGeometry.bottomEnd,
                children: [
                  Container(
                    width: 162.w,
                    height: 153.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.black.withValues(alpha: .1),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        "assets/icons/picture.svg",
                        height: 55.h,
                        fit: BoxFit.cover,
                        colorFilter: ColorFilter.mode(
                          AppColors.white,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                  IconButton.filled(
                    onPressed: () {},
                    icon: Icon(Icons.add, color: AppColors.white),
                    iconSize: 25.r,
                  ),
                ],
              ),
              SizedBox(height: 40.h),
              AppInput(labelText: 'Username'),
              AppInput(labelText: 'Email'),
              AppInput(labelText: 'Age'),
              AppDropDown(
                hint: "22",
                list: List.generate(
                  2,
                  (index) => DropdownMenuItem(
                    value: index,
                    child: Text(index.toString()),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              AppInput(labelText: 'Password', isPassword: true),
              AppInput(labelText: 'Confirm password', isPassword: true),
              ElevatedButton(onPressed: () {}, child: const Text('Sign Up')),
              SizedBox(height: 16.h),
              const IsLoginPage(false),
            ],
          ),
        ),
      ),
    );
  }
}
