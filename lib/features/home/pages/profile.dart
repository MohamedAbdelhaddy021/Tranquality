import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tranquilty/core/utils/app_colors.dart';
import 'package:tranquilty/core/utils/text_styles.dart';
import 'package:tranquilty/core/widgets/app_drop_down.dart';
import 'package:tranquilty/core/widgets/app_input/app_input.dart';

class EditProfile extends StatelessWidget {
  const EditProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(24.w),
      child: Column(
        children: [
          Stack(
            alignment: AlignmentGeometry.bottomEnd,
            children: [
              CircleAvatar(
                radius: 80.r,
                foregroundImage: const AssetImage('assets/images/profile.jpg'),
              ),
              IconButton.filled(
                onPressed: () {},
                icon: Icon(Icons.edit_note_sharp, color: AppColors.white),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          AppInput(labelText: 'Mohamed Abdelhady'),
          AppInput(labelText: 'mohamedabdelhady021@gmail.com'),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: AppInput(labelText: '22', bottomPadding: 33.h),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: AppDropDown(
                  hint: "Mail",
                  list: List.generate(
                    2,
                    (index) => DropdownMenuItem(
                      value: index,
                      child: Text(index.toString()),
                    ),
                  ),
                ),
              ),
            ],
          ),
          ElevatedButton(onPressed: () {}, child: const Text('Save')),
          Row(
            children: [
              Text(
                "Change Password",
                style: AppTextStyles.bodyMedium.copyWith(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.primary,
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.edit_note_sharp),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.transparent,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
