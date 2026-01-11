import 'package:get/get.dart';

class ChallengeItem {
  final String id;
  final String title;
  final String description;
  final String category;
  final String tags;

  ChallengeItem({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.tags,
  });
}

class AiGenerateController extends GetxController {
  // Current step (1, 2, 3, 4=result, 5=success)
  final currentStep = 1.obs;

  // Form data for the 3 steps
  final step1Answer = ''.obs;
  final step2Answer = ''.obs;
  final step3Answer = ''.obs;

  // Challenge generated data
  final generatedChallenge = Rxn<ChallengeItem>();

  // Form data for final challenge
  final challengeTitle = ''.obs;
  final challengeDescription = ''.obs;
  final challengeCategory = ''.obs;
  final challengeTags = ''.obs;

  // Loading state
  final isLoading = false.obs;
  final showSuccessModal = false.obs;

  // Questions for each step
  final List<String> questions = [
    'What specific challenges are you currently facing in your business?',
    'How is this problem impacting your business in terms of time, money, or team?',
    'What specific goals do you hope to achieve by addressing this challenge?',
  ];

  // Move to next step
  void nextStep() {
    if (currentStep.value < 5) {
      currentStep.value++;
      // If moving to step 4, generate the challenge
      if (currentStep.value == 4) {
        generateChallenge();
      }
    }
  }

  // Move to previous step
  void previousStep() {
    if (currentStep.value > 1) {
      currentStep.value--;
    }
  }

  // Generate challenge based on answers
  void generateChallenge() {
    isLoading.value = true;
    
    // Simulate API call
    Future.delayed(Duration(milliseconds: 800), () {
      generatedChallenge.value = ChallengeItem(
        id: 'challenge_${DateTime.now().millisecondsSinceEpoch}',
        title: 'Generated Challenge from AI',
        description: 'Based on your inputs, this is a synthesized challenge...',
        category: 'Business Growth',
        tags: 'AI, Challenge, Business',
      );
      isLoading.value = false;
    });
  }

  // Submit challenge
  void submitChallenge() {
    isLoading.value = true;
    
    // Simulate API call
    Future.delayed(Duration(milliseconds: 800), () {
      isLoading.value = false;
      currentStep.value = 5;
      showSuccessModal.value = true;
    });
  }

  // Reset to step 1
  void resetForm() {
    currentStep.value = 1;
    step1Answer.value = '';
    step2Answer.value = '';
    step3Answer.value = '';
    challengeTitle.value = '';
    challengeDescription.value = '';
    challengeCategory.value = '';
    challengeTags.value = '';
    generatedChallenge.value = null;
    showSuccessModal.value = false;
  }

  // Navigate to challenges after success
  void goToChallenges() {
    // TODO: Implement navigation to challenges screen
    Get.back();
  }
}
