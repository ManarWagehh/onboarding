import 'package:flutter/material.dart';
import 'package:onboarding/core/resources/app_text_style.dart';
import 'package:onboarding/view/home/ui/home.dart';

class onboardingHeader extends StatelessWidget {
  const onboardingHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const Home()),
        );
      },
      child: Text("Skip", style: AppTextStyle.greyColorRegular),
    );
  }
}
