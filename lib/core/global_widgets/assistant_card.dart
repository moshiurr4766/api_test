import 'package:flutter/material.dart';
import 'package:api_test/core/const/app_colors.dart';
import 'package:api_test/core/global_widgets/custom_text_widget.dart';

class AssistantCard extends StatelessWidget {
  final String questionText;

  const AssistantCard({
    Key? key,
    required this.questionText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primaryColor.withOpacity(0.3),
          width: 1,
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Icon + Label
          Row(
            children: [
              // Square aqua icon container
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.auto_awesome,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              CustomText(
                text: 'AI Assistant',
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppColors.textColor,
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Question bubble with aqua border
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.primaryColor.withOpacity(0.08),
              border: Border.all(
                color: AppColors.primaryColor.withOpacity(0.4),
                width: 1.2,
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            padding: const EdgeInsets.all(12),
            child: CustomText(
              text: questionText,
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.textColor,
              textAlign: TextAlign.left,
              maxLines: 5,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
