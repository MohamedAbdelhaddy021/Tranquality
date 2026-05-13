import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tranquilty/core/services/helper_methods.dart';
import 'package:tranquilty/core/utils/text_styles.dart';
import 'package:tranquilty/core/widgets/app_image.dart';
import 'package:tranquilty/core/widgets/app_input/app_input.dart';
import 'package:tranquilty/core/widgets/app_input/validation_mixin.dart';
import 'package:tranquilty/features/Auth/forget_password/view.dart';
import 'package:tranquilty/features/Auth/login/widgets/is_login_page.dart';
import 'package:tranquilty/features/Auth/login/widgets/login_with_google_facebook.dart';
import 'package:tranquilty/features/home/view.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> with ValidationMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              24.w,
              24.h,
              24.w,
              MediaQuery.of(context).padding.bottom + 20,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppImage('login.png'),
                Text(
                  "Welcome To",
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  "Tranquality",
                  style: TextStyle(
                    fontFamily: 'Mystery',
                    fontSize: 48.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 10.h),
                AppInput(
                  labelText: "Email",
                  validator: validateUserNameOrEmail,
                ),
                AppInput(
                  labelText: "password",
                  isPassword: true,
                  bottomPadding: 0,
                  validator: validatePassword,
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      navigateTo(ForgetPasswordView());
                    },
                    child: Text(
                      'Forget Password?',
                      style: AppTextStyles.titleLarge.copyWith(fontSize: 16.sp),
                    ),
                  ),
                ),
                SizedBox(height: 40.h),
                ElevatedButton(
                  onPressed: () {
                    navigateTo(const HomeView(), removeHistory: true);
                  },
                  child: const Text('Log In'),
                ),
                SizedBox(height: 40.h),
                const IsLoginPage(true),
                LoginWithGoogleFacebook(
                  true,
                  label: "Login With Google",
                  onPressed: () {},
                ),
                SizedBox(height: 16.h),
                LoginWithGoogleFacebook(
                  false,
                  label: "Login With Facebook",
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
