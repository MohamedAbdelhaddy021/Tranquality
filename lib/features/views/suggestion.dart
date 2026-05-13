import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tranquilty/core/utils/app_colors.dart';
import 'package:tranquilty/core/utils/text_styles.dart';
import 'package:tranquilty/core/widgets/app_image.dart';
import 'package:tranquilty/core/widgets/app_input/app_input.dart';

class SuggestionView extends StatelessWidget {
  const SuggestionView({super.key});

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
        title: Text('Suggestions', style: TextStyle(color: AppColors.black)),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppImage('suggestions.png', height: 170.h),
              SizedBox(height: 24.h),
              Text('Tell Us How We Can Help', style: AppTextStyles.bodyMedium),
              SizedBox(height: 53.h),
              AppInput(labelText: 'Subject'),
              AppInput(labelText: 'body', bottomPadding: 24.h),
              ElevatedButton(
                onPressed: () {},
                child: const Text('Send Message'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
