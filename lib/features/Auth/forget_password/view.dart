import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tranquilty/core/services/helper_methods.dart';
import 'package:tranquilty/core/widgets/app_image.dart';
import 'package:tranquilty/core/widgets/app_input/app_input.dart';
import 'package:tranquilty/core/widgets/custom_app_bar.dart';
import 'package:tranquilty/features/Auth/otp/view.dart';
import 'package:tranquilty/features/Auth/widgets/page_text.dart';

import '../../../core/widgets/app_input/validation_mixin.dart';

class ForgetPasswordView extends StatefulWidget {
  const ForgetPasswordView({super.key});

  @override
  State<ForgetPasswordView> createState() => _ForgetPasswordViewState();
}

class _ForgetPasswordViewState extends State<ForgetPasswordView>
    with ValidationMixin {
  final pageKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Form(
          key: pageKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppImage('password.png'),
              SizedBox(height: 23.h),
              const PageText(title: 'Forget Your Password'),
              SizedBox(height: 33.h),
              AppInput(
                labelText: 'Email',
                bottomPadding: 33.h,
                validator: (p0) => validateUserNameOrEmail(''),
              ),
              ElevatedButton(
                onPressed: () {
                  if (pageKey.currentState!.validate()) {
                    navigateTo(OtpView());
                  }
                },
                child: const Text('Forget Password'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
