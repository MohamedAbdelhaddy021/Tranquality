import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tranquilty/core/utils/app_colors.dart';
import 'package:tranquilty/core/utils/text_styles.dart';

class AppInput extends StatefulWidget {
  const AppInput({
    super.key,
    this.validator,
    this.isPassword = false,
    this.isPhone = false,
    this.onChanged,
    this.onSaved,
    required this.labelText,
    this.controller,
    this.bottomPadding = 20,
    this.listLength,
    this.menuController,
    this.sendCountryCode,
  });
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function(String?)? onSaved;
  final bool isPassword, isPhone;
  final String labelText;

  final TextEditingController? controller, menuController;
  final int? listLength;
  final double bottomPadding;

  final void Function(String code)? sendCountryCode;

  @override
  State<AppInput> createState() => _AppInputState();
}

class _AppInputState extends State<AppInput> {
  bool isPassword = true;

  int? initialValue;
  String? selectedCode;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: widget.bottomPadding),
      child: TextFormField(
        controller: widget.controller,
        validator: widget.validator,
        obscureText: widget.isPassword && isPassword,
        onChanged: widget.onChanged,
        onSaved: widget.onSaved,

        style: TextStyle(
          color: AppColors.black,
          fontWeight: FontWeight.w400,
          fontVariations: [const FontVariation('wght', 400)],
          fontSize: 16.sp,
          fontFamily: 'Inter',
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: const Color(0xff284243).withValues(alpha: 3 / 100),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(
              color: const Color(0xff5A6690).withValues(alpha: .4),
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(
              color: const Color(0xff5A6690).withValues(alpha: .4),
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(color: Colors.red.shade800,width: 1.2.w),
          ),
          errorStyle: TextStyle(color: Colors.red.shade900),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(color: Colors.red.shade800,width: 1.2.w),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(
              color: const Color(0xff5A6690).withValues(alpha: .4),
            ),
          ),
          labelText: widget.labelText,
          suffixIcon: widget.isPassword
              ? IconButton(
                  onPressed: () {
                    isPassword = !isPassword;
                    setState(() {});
                  },
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    foregroundColor: AppColors.primary,
                  ),
                  icon: Icon(
                    isPassword ? Icons.visibility_off : Icons.visibility,
                  ),
                )
              : null,
          labelStyle: AppTextStyles.bodyMedium.copyWith(
            fontSize: 14.sp,
            color: AppColors.black,
            fontFamily: 'Inter',
          ),
        ),
      ),
    );
  }
}
