import 'package:flutter/material.dart';
import 'package:onboarding/core/resources/app_colors.dart';
import 'package:onboarding/core/resources/app_text_style.dart';

class OnboardingFooter extends StatelessWidget {
  const OnboardingFooter({
    super.key,
    required this.currentPage,
    required this.pageCount,
    required this.onNext,
    required this.onBack,
  });

  final int currentPage;
  final int pageCount;
  final VoidCallback onNext;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton(
            onPressed: currentPage == 0 ? null : onBack,
            child: Text(
              "Back",
              style: currentPage == 0
                  ? AppTextStyle.greyColorRegular.copyWith(
                      color: Colors.grey.shade400,
                    )
                  : AppTextStyle.greyColorRegular,
            ),
          ),
          GestureDetector(
            onTap: onNext,
            child: Container(
              width: 110,
              height: 45,
              decoration: BoxDecoration(
                color: AppColors.darkblueColor,
                borderRadius: BorderRadius.circular(10),
              ),
              alignment: Alignment.center,
              child: Text(
                currentPage == pageCount - 1 ? "Get Started" : "Next",
                style: AppTextStyle.primaryColorRegular,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
