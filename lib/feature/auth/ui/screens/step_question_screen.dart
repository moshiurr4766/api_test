import 'package:api_test/core/global_widgets/custom_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:api_test/core/const/app_colors.dart';
import 'package:api_test/core/const/design_constants.dart';
import 'package:api_test/core/global_widgets/step_indicator.dart';
import 'package:api_test/core/global_widgets/assistant_card.dart';
import 'package:api_test/core/global_widgets/custom_input_field.dart';

class StepQuestionScreen extends StatefulWidget {
  final int stepNumber;
  final String question;
  final String answerValue;
  final Function(String)? onAnswerChanged;
  final VoidCallback? onNextPressed;
  final VoidCallback? onBackPressed;

  const StepQuestionScreen({
    Key? key,
    required this.stepNumber,
    required this.question,
    required this.answerValue,
    this.onAnswerChanged,
    this.onNextPressed,
    this.onBackPressed,
  }) : super(key: key);

  @override
  State<StepQuestionScreen> createState() => _StepQuestionScreenState();
}

class _StepQuestionScreenState extends State<StepQuestionScreen> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.answerValue);
  }

  @override
  void didUpdateWidget(StepQuestionScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.answerValue != widget.answerValue) {
      _controller.text = widget.answerValue;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: SafeArea(
        child: Column(
          children: [
            // HEADER with back button
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 12.0,
              ),
              child: Row(
                children: [
                  // Back button (circular aqua)
                  GestureDetector(
                    onTap: widget.onBackPressed,
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.primaryColor.withOpacity(0.15),
                      ),
                      child: Icon(
                        Icons.arrow_back_ios_new,
                        color: AppColors.primaryColor,
                        size: 18,
                      ),
                    ),
                  ),
                  // Title centered
                  Expanded(
                    child: CustomText(
                      text: 'AI Challenge Generator',
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textColor,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  // Spacer
                  const SizedBox(width: 44),
                ],
              ),
            ),
            
            // Content scrollable
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // STEP INDICATOR
                    StepIndicator(
                      totalSteps: 3,
                      currentStep: widget.stepNumber,
                      roundText: 'Round ${widget.stepNumber} of 3',
                    ),
                    const SizedBox(height: 36),
                    
                    // AI ASSISTANT CARD
                    AssistantCard(
                      questionText: widget.question,
                    ),
                    const SizedBox(height: 32),
                    
                    // INPUT SECTION
                    Container(
                      width: double.infinity,
                      alignment: Alignment.centerLeft,
                      child: CustomText(
                        text: 'Your Answer',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textColor,
                        textAlign: TextAlign.left,
                      ),
                    ),
                    const SizedBox(height: 10),
                    
                    // Input field with aqua border
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppColors.primaryColor,
                          width: 1.5,
                        ),
                      ),
                      child: TextField(
                        controller: _controller,
                        onChanged: widget.onAnswerChanged,
                        maxLines: 5,
                        minLines: 5,
                        decoration: InputDecoration(
                          hintText: 'Type here…',
                          hintStyle: TextStyle(
                            color: AppColors.textColor.withOpacity(0.4),
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                          filled: true,
                          fillColor: AppColors.primaryColor.withOpacity(0.05),
                          contentPadding: const EdgeInsets.all(14),
                          border: InputBorder.none,
                        ),
                        style: TextStyle(
                          color: AppColors.textColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
            
            // BUTTON at bottom
            Padding(
              padding: const EdgeInsets.all(20),
              child: GestureDetector(
                onTap: widget.onNextPressed,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: CustomText(
                    text: 'Next',
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
