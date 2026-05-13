import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tranquilty/core/services/helper_methods.dart';
import 'package:tranquilty/core/utils/text_styles.dart';
import 'package:tranquilty/features/Auth/register/view.dart';

class IsLoginPage extends StatelessWidget {
  const IsLoginPage(this.isLoginPage, {super.key});
  final bool isLoginPage;
  @override
  Widget build(BuildContext context) {
    String loginText = 'Don’t have an account ?';
    String registerText = 'Already have an account ?';
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          isLoginPage ? loginText : registerText,
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w500,
            fontSize: 18.sp,
          ),
        ),
        TextButton(
          onPressed: () {
            isLoginPage
                ? navigateTo(const RegisterView())
                : Navigator.of(context).pop();
          },
          child: Text(isLoginPage ? " Sign Up" : " Login"),
        ),
      ],
    );
  }
}
