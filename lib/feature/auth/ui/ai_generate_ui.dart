import 'package:api_test/core/global_widgets/custom_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:api_test/core/const/app_colors.dart';
import 'package:api_test/core/const/design_constants.dart';

import 'package:api_test/core/global_widgets/phone_frame.dart';
import 'package:api_test/feature/auth/controller/ai_generate_controller.dart';
import 'screens/step_question_screen.dart';
import 'screens/challenge_result_screen.dart';
import 'screens/success_modal_screen.dart';

class AiGenerateView extends GetView<AiGenerateController> {
  const AiGenerateView({super.key});

  @override
  Widget build(BuildContext context) {
    // Determine if mobile or desktop layout
    final isMobile = MediaQuery.of(context).size.width < 800;

    if (isMobile) {
      return _buildMobileLayout();
    } else {
      return _buildDesktopLayout();
    }
  }

  // Mobile layout - Single screen at a time
  Widget _buildMobileLayout() {
    return Obx(() {
      switch (controller.currentStep.value) {
        case 1:
          return StepQuestionScreen(
            stepNumber: 1,
            question: controller.questions[0],
            answerValue: controller.step1Answer.value,
            onAnswerChanged: (value) =>
                controller.step1Answer.value = value,
            onNextPressed: () {
              controller.step1Answer.value = '';
              controller.nextStep();
            },
            onBackPressed: () => Get.back(),
          );

        case 2:
          return StepQuestionScreen(
            stepNumber: 2,
            question: controller.questions[1],
            answerValue: controller.step2Answer.value,
            onAnswerChanged: (value) =>
                controller.step2Answer.value = value,
            onNextPressed: () {
              controller.step2Answer.value = '';
              controller.nextStep();
            },
            onBackPressed: controller.previousStep,
          );

        case 3:
          return StepQuestionScreen(
            stepNumber: 3,
            question: controller.questions[2],
            answerValue: controller.step3Answer.value,
            onAnswerChanged: (value) =>
                controller.step3Answer.value = value,
            onNextPressed: () {
              controller.step3Answer.value = '';
              controller.nextStep();
            },
            onBackPressed: controller.previousStep,
          );

        case 4:
          return Obx(
            () => ChallengeResultScreen(
              challengeTitle: controller.challengeTitle.value,
              challengeDescription: controller.challengeDescription.value,
              category: controller.challengeCategory.value,
              tags: controller.challengeTags.value,
              onTitleChanged: (value) =>
                  controller.challengeTitle.value = value,
              onDescriptionChanged: (value) =>
                  controller.challengeDescription.value = value,
              onCategoryChanged: (value) =>
                  controller.challengeCategory.value = value,
              onTagsChanged: (value) =>
                  controller.challengeTags.value = value,
              onApplyPressed: controller.submitChallenge,
              onStartOverPressed: controller.resetForm,
              isLoading: controller.isLoading.value,
            ),
          );

        case 5:
          return Obx(
            () => SuccessModalScreen(
              isLoading: controller.isLoading.value,
              onSeeChallengesPressed: controller.goToChallenges,
            ),
          );

        default:
          return const Scaffold(
            body: Center(
              child: CustomText(
                text: 'Unknown Step',
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textColor,
              ),
            ),
          );
      }
    });
  }

  // Desktop layout - All 5 screens side-by-side
  Widget _buildDesktopLayout() {
    return Scaffold(
      backgroundColor: AppColors.darkCharcoal,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(DesignConstants.spacing24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              CustomText(
                text: 'AI Challenge Generator - All Screens',
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
              const SizedBox(height: DesignConstants.spacing8),
              CustomText(
                text: 'High-fidelity cross-platform UI design (Android & iOS identical)',
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Colors.white70,
              ),
              const SizedBox(height: DesignConstants.spacing32),

              // Screens Container - Horizontal Scroll
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    // Screen 1 - Step 1
                    _buildScreen(
                      label: 'Screen 1: Step 1/3',
                      child: StepQuestionScreen(
                        stepNumber: 1,
                        question: controller.questions[0],
                        answerValue: controller.step1Answer.value,
                        onAnswerChanged: (value) =>
                            controller.step1Answer.value = value,
                        onNextPressed: () {
                          controller.step1Answer.value = '';
                          controller.nextStep();
                        },
                        onBackPressed: () {},
                      ),
                    ),

                    // Screen 2 - Step 2
                    _buildScreen(
                      label: 'Screen 2: Step 2/3',
                      child: StepQuestionScreen(
                        stepNumber: 2,
                        question: controller.questions[1],
                        answerValue: controller.step2Answer.value,
                        onAnswerChanged: (value) =>
                            controller.step2Answer.value = value,
                        onNextPressed: () {
                          controller.step2Answer.value = '';
                          controller.nextStep();
                        },
                        onBackPressed: controller.previousStep,
                      ),
                    ),

                    // Screen 3 - Step 3
                    _buildScreen(
                      label: 'Screen 3: Step 3/3',
                      child: StepQuestionScreen(
                        stepNumber: 3,
                        question: controller.questions[2],
                        answerValue: controller.step3Answer.value,
                        onAnswerChanged: (value) =>
                            controller.step3Answer.value = value,
                        onNextPressed: () {
                          controller.step3Answer.value = '';
                          controller.nextStep();
                        },
                        onBackPressed: controller.previousStep,
                      ),
                    ),

                    // Screen 4 - Challenge Result
                    _buildScreen(
                      label: 'Screen 4: Result',
                      child: ChallengeResultScreen(
                        challengeTitle: controller.challengeTitle.value,
                        challengeDescription:
                            controller.challengeDescription.value,
                        category: controller.challengeCategory.value,
                        tags: controller.challengeTags.value,
                        onTitleChanged: (value) =>
                            controller.challengeTitle.value = value,
                        onDescriptionChanged: (value) =>
                            controller.challengeDescription.value = value,
                        onCategoryChanged: (value) =>
                            controller.challengeCategory.value = value,
                        onTagsChanged: (value) =>
                            controller.challengeTags.value = value,
                        onApplyPressed: controller.submitChallenge,
                        onStartOverPressed: controller.resetForm,
                        isLoading: false,
                      ),
                    ),

                    // Screen 5 - Success Modal
                    _buildScreen(
                      label: 'Screen 5: Success',
                      child: SuccessModalScreen(
                        isLoading: false,
                        onSeeChallengesPressed: controller.goToChallenges,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: DesignConstants.spacing32),

              // Design Info
              _buildDesignInfoBox(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScreen({
    required String label,
    required Widget child,
  }) {
    return Padding(
      padding: const EdgeInsets.only(right: DesignConstants.spacing32),
      child: PhoneFrame(
        label: label,
        child: child,
      ),
    );
  }

  Widget _buildDesignInfoBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(DesignConstants.spacing24),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(DesignConstants.radiusMedium),
        border: Border.all(color: Colors.white24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: '🎨 Design System',
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
          const SizedBox(height: DesignConstants.spacing12),
          _buildDesignRow('Primary Color (Soft Teal)', '#47E0E7'),
          _buildDesignRow('Background', 'Pure White'),
          _buildDesignRow('Text Color', 'Dark Charcoal (#2C2C2C)'),
          _buildDesignRow('Border Radius', '8-24px (Consistent)'),
          _buildDesignRow('Shadows', 'Soft elevation shadows'),
          _buildDesignRow('Platform', 'Cross-platform (Android & iOS)'),
          _buildDesignRow('State Management', 'GetX'),
          _buildDesignRow('Design Pattern', 'Clean SaaS / AI Product'),
        ],
      ),
    );
  }

  Widget _buildDesignRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: DesignConstants.spacing6),
      child: Row(
        children: [
          Expanded(
            child: CustomText(
              text: label,
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.white70,
              textAlign: TextAlign.left,
            ),
          ),
          CustomText(
            text: value,
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColors.primaryColor,
            textAlign: TextAlign.right,
          ),
        ],
      ),
    );
  }
}
