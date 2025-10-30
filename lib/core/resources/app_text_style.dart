import 'package:flutter/widgets.dart';
import 'package:onboarding/core/resources/app_colors.dart';
import 'package:onboarding/core/resources/app_text_size.dart';

class AppTextStyle {
  AppTextStyle._();
  static const TextStyle blackColorBold = TextStyle(
    
    color: AppColors.blackColor,
    fontSize: AppTextSize.size32,

    fontWeight: FontWeight.w700,
  );
  static const TextStyle greyColorRegular = TextStyle(
    color: AppColors.greyColor,
    fontSize: AppTextSize.size16,

    fontWeight: FontWeight.w400,
  );
  static const TextStyle blackopacityColorRegular = TextStyle(
    color: AppColors.blackColor,
    fontSize: AppTextSize.size16,

    fontWeight: FontWeight.w400,
  );
  static const TextStyle primaryColorRegular = TextStyle(
    color: AppColors.primaryColor,
    fontSize: AppTextSize.size16,
    fontWeight: FontWeight.w400,
  );
}
