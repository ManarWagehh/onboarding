import 'package:flutter/material.dart';
import 'package:onboarding/core/constrants/app_ui_constrants.dart';
import 'package:onboarding/core/resources/app_colors.dart';
import 'package:onboarding/view/onboarding/ui/widgets/onboarding_body.dart';
import 'package:onboarding/view/onboarding/ui/widgets/onboarding_header.dart';
import 'package:onboarding/view/home/ui/home.dart';
import 'package:onboarding/view/onboarding/ui/widgets/onboardinng_footer.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  void _nextPage() {
    if (_currentPage == AppUiConstrants.onboardingData.length - 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Home()),
      );
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _backPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(alignment: Alignment.topLeft, child: onboardingHeader()),

              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: AppUiConstrants.onboardingData.length,
                  onPageChanged: (index) {
                    setState(() => _currentPage = index);
                  },
                  itemBuilder: (context, index) => OnboardingBody(
                    pageindex: index,
                    currentPage: _currentPage,
                    pageCount: AppUiConstrants.onboardingData.length,
                  ),
                ),
              ),

              OnboardingFooter(
                currentPage: _currentPage,
                pageCount: AppUiConstrants.onboardingData.length,
                onNext: _nextPage,
                onBack: _backPage,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
