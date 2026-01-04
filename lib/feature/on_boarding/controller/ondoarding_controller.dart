import 'package:api_test/feature/seed_home/view.dart';
import 'package:get/get.dart';

class OnboardingController extends GetxController {
  final currentPage = 0.obs;

  final List<OnboardingModel> onboardingPages = [
    OnboardingModel(
      image: 'assets/images/onboarding_1.png',
      title: 'Turn Ideas Into Impact',
      description:
          'A place where Challengers voice challenges and talented minds transform them into impact.',
    ),
    OnboardingModel(
      image: 'assets/images/onboarding_2.png',
      title: 'Solve Real Challenges,\nBuild Real Connections',
      description:
          'Share your expertise, connect with innovators, and make a difference.',
    ),
    OnboardingModel(
      image: 'assets/images/onboarding_3.png',
      title: 'Earn Seed Points for\nYour Skills',
      description:
          'Get rewarded for helping Challengers, and unlock exclusive opportunities',
    ),
  ];

  void nextPage() {
    if (currentPage.value < onboardingPages.length - 1) {
      currentPage.value++;
    }
  }

  void skipToEnd() {
    currentPage.value = onboardingPages.length - 1;
  }

  void onGetStarted() {
    Get.to(SeedHomeView());
  }

  bool get isLastPage => currentPage.value == onboardingPages.length - 1;
}

class OnboardingModel {
  final String image;
  final String title;
  final String description;

  OnboardingModel({
    required this.image,
    required this.title,
    required this.description,
  });
}
