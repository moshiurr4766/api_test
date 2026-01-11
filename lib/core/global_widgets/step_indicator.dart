import 'package:flutter/material.dart';
import 'package:api_test/core/const/app_colors.dart';
import 'package:api_test/core/global_widgets/custom_text_widget.dart';

class StepIndicator extends StatelessWidget {
  final int totalSteps;
  final int currentStep;
  final String roundText;

  const StepIndicator({
    Key? key,
    required this.totalSteps,
    required this.currentStep,
    required this.roundText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Step circles with connecting line
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Left spacer
            const SizedBox(width: 12),
            // Circles and lines
            for (int i = 0; i < totalSteps; i++) ...[
              // Circle
              _StepCircle(
                number: i + 1,
                isActive: (i + 1) <= currentStep,
              ),
              // Line (except after last circle)
              if (i < totalSteps - 1)
                Container(
                  width: 28,
                  height: 2,
                  color: (i + 2) <= currentStep
                      ? AppColors.primaryColor
                      : AppColors.accentColor,
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                ),
            ],
            // Right spacer
            const SizedBox(width: 12),
          ],
        ),
        const SizedBox(height: 12),
        // Round text
        CustomText(
          text: roundText,
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: AppColors.accentColor,
        ),
      ],
    );
  }
}

class _StepCircle extends StatelessWidget {
  final int number;
  final bool isActive;

  const _StepCircle({
    required this.number,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive ? AppColors.primaryColor : Colors.transparent,
        border: Border.all(
          color: isActive ? AppColors.primaryColor : AppColors.accentColor,
          width: 2,
        ),
      ),
      child: Center(
        child: CustomText(
          text: number.toString(),
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: isActive ? Colors.white : AppColors.accentColor,
        ),
      ),
    );
  }
}
