import 'package:onboarding/core/resources/app_images.dart';
import 'package:onboarding/view/onboarding/logic/model/onboarding_data.dart';

class AppUiConstrants {
  AppUiConstrants._();
  static final List<OnboardingData> onboardingData = [
    OnboardingData(
      title: "Manage your tasks",
      description:
          "You can easily manage all of your daily tasks in DoMe for free",
      image: AppImages.onboarding1,
    ),
    OnboardingData(
      title: "Create daily routine",
      description:
          "In Uptodo  you can create your personalized routine to stay productive",
      image: AppImages.onboarding2,
    ),
    OnboardingData(
      title: "Orgonaize your tasks",
      description:
          "You can organize your daily tasks by adding your tasks into separate categories",
      image: AppImages.onboarding3,
    ),
  ];
}
