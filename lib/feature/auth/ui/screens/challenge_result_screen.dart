import 'package:api_test/core/global_widgets/custom_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:api_test/core/const/app_colors.dart';

class ChallengeResultScreen extends StatefulWidget {
  final String challengeTitle;
  final String challengeDescription;
  final String category;
  final String tags;
  final Function(String)? onTitleChanged;
  final Function(String)? onDescriptionChanged;
  final Function(String)? onCategoryChanged;
  final Function(String)? onTagsChanged;
  final VoidCallback? onApplyPressed;
  final VoidCallback? onStartOverPressed;
  final bool isLoading;

  const ChallengeResultScreen({
    super.key,
    required this.challengeTitle,
    required this.challengeDescription,
    required this.category,
    required this.tags,
    this.onTitleChanged,
    this.onDescriptionChanged,
    this.onCategoryChanged,
    this.onTagsChanged,
    this.onApplyPressed,
    this.onStartOverPressed,
    this.isLoading = false,
  });

  @override
  State<ChallengeResultScreen> createState() => _ChallengeResultScreenState();
}

class _ChallengeResultScreenState extends State<ChallengeResultScreen> {
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _categoryController;
  late TextEditingController _tagsController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.challengeTitle);
    _descriptionController =
        TextEditingController(text: widget.challengeDescription);
    _categoryController = TextEditingController(text: widget.category);
    _tagsController = TextEditingController(text: widget.tags);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _categoryController.dispose();
    _tagsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: SafeArea(
        child: Column(
          children: [
            // HEADER
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 12.0,
              ),
              child: Row(
                children: [
                  // Back button (circular aqua)
                  GestureDetector(
                    onTap: () {},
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

            // CONTENT
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // SUCCESS ICON with concentric rings
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        // Outer rings
                        Container(
                          width: 110,
                          height: 110,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primaryColor.withOpacity(0.1),
                          ),
                        ),
                        Container(
                          width: 90,
                          height: 90,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primaryColor.withOpacity(0.15),
                          ),
                        ),
                        // Center icon
                        Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primaryColor,
                          ),
                          child: Icon(
                            Icons.check_rounded,
                            color: Colors.white,
                            size: 40,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),

                    // TITLE
                    CustomText(
                      text: 'Challenge Generated!',
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textColor,
                    ),
                    const SizedBox(height: 6),

                    // SUBTITLE
                    CustomText(
                      text: 'Review your AI-generated content below',
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: AppColors.accentColor,
                    ),
                    const SizedBox(height: 32),

                    // FORM FIELDS
                    _buildInputField(
                      label: 'Challenge Title',
                      controller: _titleController,
                      hint: 'Etto Etto',
                      onChanged: widget.onTitleChanged,
                    ),
                    const SizedBox(height: 16),
                    _buildInputField(
                      label: 'Description',
                      controller: _descriptionController,
                      hint: 'Meetto Meetto',
                      isMultiline: true,
                      onChanged: widget.onDescriptionChanged,
                    ),
                    const SizedBox(height: 16),
                    _buildInputField(
                      label: 'Category',
                      controller: _categoryController,
                      hint: 'Btto',
                      onChanged: widget.onCategoryChanged,
                    ),
                    const SizedBox(height: 16),
                    _buildInputField(
                      label: 'Tags',
                      controller: _tagsController,
                      hint: '#litto #litto',
                      onChanged: widget.onTagsChanged,
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),

            // BUTTONS
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // Primary button
                  GestureDetector(
                    onTap: widget.isLoading ? null : widget.onApplyPressed,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: widget.isLoading
                            ? AppColors.primaryColor.withOpacity(0.6)
                            : AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: widget.isLoading
                          ? SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white,
                                ),
                                strokeWidth: 2,
                              ),
                            )
                          : CustomText(
                              text: 'Apply to Challenge Form',
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              textAlign: TextAlign.center,
                            ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Secondary button
                  GestureDetector(
                    onTap: widget.onStartOverPressed,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        border: Border.all(
                          color: AppColors.primaryColor.withOpacity(0.4),
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: CustomText(
                        text: 'Start Over',
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textColor,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    required String hint,
    bool isMultiline = false,
    Function(String)? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          text: label,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.textColor,
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.primaryColor.withOpacity(0.3),
              width: 1.5,
            ),
          ),
          child: TextField(
            controller: controller,
            onChanged: onChanged,
            maxLines: isMultiline ? 4 : 1,
            minLines: isMultiline ? 4 : 1,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(
                color: AppColors.textColor.withOpacity(0.3),
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
              filled: true,
              fillColor: AppColors.primaryColor.withOpacity(0.04),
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
      ],
    );
  }
}
