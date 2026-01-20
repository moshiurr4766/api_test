import 'package:flutter/material.dart';
import 'package:api_test/core/const/app_colors.dart';
import 'package:api_test/core/const/design_constants.dart';
import 'package:api_test/core/global_widgets/custom_text_widget.dart';

class CustomInputField extends StatelessWidget {
  final String label;
  final String hintText;
  final TextEditingController? controller;
  final bool isMultiline;
  final int maxLines;
  final Function(String)? onChanged;

  const CustomInputField({
    Key? key,
    required this.label,
    required this.hintText,
    this.controller,
    this.isMultiline = false,
    this.maxLines = 1,
    this.onChanged, required TextInputType keyboardType, required bool obscureText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          text: label,
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: AppColors.textColor,
        ),
        const SizedBox(height: DesignConstants.spacing8),
        TextField(
          controller: controller,
          onChanged: onChanged,
          maxLines: isMultiline ? maxLines : 1,
          minLines: isMultiline ? 3 : 1,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(
              color: AppColors.textColor.withOpacity(0.5),
              fontSize: 13,
              fontWeight: FontWeight.w400,
            ),
            filled: true,
            fillColor: AppColors.containerBgColor,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                DesignConstants.radiusMedium,
              ),
              borderSide: const BorderSide(
                color: AppColors.borderColor,
                width: 1,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                DesignConstants.radiusMedium,
              ),
              borderSide: const BorderSide(
                color: AppColors.borderColor,
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                DesignConstants.radiusMedium,
              ),
              borderSide: const BorderSide(
                color: AppColors.primaryColor,
                width: 2,
              ),
            ),
            contentPadding: const EdgeInsets.all(
              DesignConstants.spacing12,
            ),
          ),
          style: TextStyle(
            color: AppColors.textColor,
            fontSize: 13,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
