import 'package:flutter/material.dart';
import 'package:onboarding/core/constrants/app_ui_constrants.dart';
import 'package:onboarding/core/resources/app_colors.dart';
import 'package:onboarding/core/resources/app_text_style.dart';

class OnboardingBody extends StatelessWidget {
  const OnboardingBody({
    super.key,
    required this.pageindex,
    required this.currentPage,
    required this.pageCount,
  });

  final int pageindex;
  final int currentPage;
  final int pageCount;

  @override
  Widget build(BuildContext context) {
    final data = AppUiConstrants.onboardingData[pageindex];

    return Column(
      children: [
        const SizedBox(height: 20),
        Image.asset(data.image),
        const SizedBox(height: 60),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            pageCount,
            (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: currentPage == index ? 25 : 25,
              height: 8,
              decoration: BoxDecoration(
                color: currentPage == index
                    ? AppColors.darkblueColor
                    : Colors.grey.shade400,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),

        const SizedBox(height: 70),

        Text(
          data.title,
          textAlign: TextAlign.center,
          style: AppTextStyle.blackColorBold,
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            data.description,
            textAlign: TextAlign.center,
            style: AppTextStyle.greyColorRegular,
          ),
        ),
      ],
    );
  }
}
