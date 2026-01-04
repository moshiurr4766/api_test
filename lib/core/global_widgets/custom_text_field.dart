import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../const/app_colors.dart';

/*

usage example 
CustomTextField(
  controller: emailController,
  hintText: "example@email.com",
  prefixIcon: Icon(Icons.email_outlined),
  keyboardType: TextInputType.emailAddress,
)
CustomPasswordField(
  controller: passwordController,
  hintText: "Enter Your Password",
)
CustomSearchTextField(
  controller: searchController,
  hintText: "Search products...",
  onChanged: (value) => search(value),
)


*/

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    this.hintText,
    required this.controller,
    this.fontSize,
    this.fontWeight,
    this.lineHeight,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType,
    this.maxLines = 1,
    this.minLines,
    this.enabled = true,
    this.readOnly = false,
    this.onTap,
    this.onChanged,
    this.validator,
    this.textInputAction,
    this.focusNode,
    this.height,
    this.width,
    this.fillColor,
    this.borderColor,
    this.focusedBorderColor,
    this.borderRadius,
    this.contentPadding,
    this.textColor,
    this.hintColor,
    this.showGradientBar = true,
    this.gradientBarColor,
  });

  final String? hintText;
  final TextEditingController controller;
  final double? fontSize;
  final FontWeight? fontWeight;
  final double? lineHeight;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextInputType? keyboardType;
  final int? maxLines;
  final int? minLines;
  final bool enabled;
  final bool readOnly;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final String? Function(String?)? validator;
  final TextInputAction? textInputAction;
  final FocusNode? focusNode;
  final double? height;
  final double? width;
  final Color? fillColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final double? borderRadius;
  final EdgeInsetsGeometry? contentPadding;
  final Color? textColor;
  final Color? hintColor;
  final bool showGradientBar;
  final Color? gradientBarColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: maxLines == null ? null : (height ?? 56.h), // Dynamic height
      width: width ?? double.infinity,
      child: Stack(
        children: [
          // Main TextField
          TextField(
            controller: controller,
            obscureText: obscureText,
            keyboardType: keyboardType,
            maxLines: maxLines,
            minLines: minLines,
            enabled: enabled,
            readOnly: readOnly,
            onTap: onTap,
            onChanged: onChanged,
            textInputAction: textInputAction,
            focusNode: focusNode,
            style: GoogleFonts.poppins(
              fontSize: fontSize ?? 12.sp,
              fontWeight: fontWeight ?? FontWeight.w400,
              height: lineHeight ?? 1.5,
              color: textColor ?? Colors.black,
            ),

            decoration: InputDecoration(
              contentPadding:
                  contentPadding ??
                  EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
              hintText: hintText,
              hintStyle: GoogleFonts.poppins(
                fontSize: fontSize ?? 12.sp,
                fontWeight: fontWeight ?? FontWeight.w400,
                height: lineHeight ?? 1.5,
                color: hintColor ?? Colors.grey.shade400,
              ),
              prefixIcon: prefixIcon,
              suffixIcon:
                  suffixIcon != null
                      ? Padding(
                        padding: EdgeInsets.only(
                          right: showGradientBar ? 8.w : 0,
                        ),
                        child: suffixIcon,
                      )
                      : null,
              filled: true,
              fillColor: AppColors.primaryColor.withValues(alpha: 0.1),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius ?? 10.r),
                borderSide: BorderSide(
                  color: borderColor ?? Colors.grey.shade300,
                  width: 1.5,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius ?? 10.r),
                borderSide: BorderSide(
                  color: borderColor ?? Colors.grey.shade300,
                  width: 1.5,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius ?? 10.r),
                borderSide: BorderSide(
                  color: focusedBorderColor ?? AppColors.primaryColor,
                  width: 2,
                ),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius ?? 10.r),
                borderSide: BorderSide(color: Colors.grey.shade200, width: 1.5),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius ?? 10.r),
                borderSide: const BorderSide(color: Colors.red, width: 1.5),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius ?? 10.r),
                borderSide: const BorderSide(color: Colors.red, width: 2),
              ),
            ),
          ),

          // Colored vertical bar at the end
          if (showGradientBar)
            Positioned(
              right: 0,
              top: 3,
              bottom: 25,
              child: Container(
                width: 3.w,
                decoration: BoxDecoration(
                  color: gradientBarColor ?? AppColors.primaryColor,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular((borderRadius ?? 10.r) - 1),
                    bottomRight: Radius.circular((borderRadius ?? 10.r) - 1),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class CustomPasswordField extends StatefulWidget {
  const CustomPasswordField({
    super.key,
    this.hintText = "Enter Your Password",
    required this.controller,
    this.fontSize,
    this.fontWeight,
    this.lineHeight,
    this.prefixIcon,
    this.keyboardType,
    this.enabled = true,
    this.validator,
    this.textInputAction,
    this.focusNode,
    this.height,
    this.width,
    this.fillColor,
    this.borderColor,
    this.focusedBorderColor,
    this.borderRadius,
    this.contentPadding,
    this.textColor,
    this.hintColor,
    this.showGradientBar = true,
    this.gradientBarColor,
  });

  final String? hintText;
  final TextEditingController controller;
  final double? fontSize;
  final FontWeight? fontWeight;
  final double? lineHeight;
  final Widget? prefixIcon;
  final TextInputType? keyboardType;
  final bool enabled;
  final String? Function(String?)? validator;
  final TextInputAction? textInputAction;
  final FocusNode? focusNode;
  final double? height;
  final double? width;
  final Color? fillColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final double? borderRadius;
  final EdgeInsetsGeometry? contentPadding;
  final Color? textColor;
  final Color? hintColor;
  final bool showGradientBar;
  final Color? gradientBarColor;

  @override
  State<CustomPasswordField> createState() => _CustomPasswordFieldState();
}

class _CustomPasswordFieldState extends State<CustomPasswordField> {
  bool _obscureText = true;

  void _toggleVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: widget.controller,
      hintText: widget.hintText,
      obscureText: _obscureText,
      fontSize: widget.fontSize,
      fontWeight: widget.fontWeight,
      lineHeight: widget.lineHeight,
      prefixIcon: widget.prefixIcon ?? const Icon(Icons.lock_outline),
      suffixIcon: IconButton(
        icon: Icon(
          _obscureText
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined,
          color: Colors.grey,
          size: 20.sp,
        ),
        onPressed: _toggleVisibility,
      ),
      keyboardType: widget.keyboardType ?? TextInputType.visiblePassword,
      enabled: widget.enabled,
      validator: widget.validator,
      textInputAction: widget.textInputAction,
      focusNode: widget.focusNode,
      height: widget.height,
      width: widget.width,
      fillColor: widget.fillColor,
      borderColor: widget.borderColor,
      focusedBorderColor: widget.focusedBorderColor,
      borderRadius: widget.borderRadius,
      contentPadding: widget.contentPadding,
      textColor: widget.textColor,
      hintColor: widget.hintColor,
      showGradientBar: widget.showGradientBar,
      gradientBarColor: widget.gradientBarColor,
    );
  }
}

class CustomSearchTextField extends StatelessWidget {
  const CustomSearchTextField({
    super.key,
    this.hintText = "Search...",
    required this.controller,
    this.fontSize,
    this.fontWeight,
    this.lineHeight,
    this.onChanged,
    this.onSubmitted,
    this.prefixIcon,
    this.suffixIcon,
    this.height,
    this.width,
    this.fillColor,
    this.borderColor,
    this.focusedBorderColor,
    this.borderRadius,
    this.contentPadding,
    this.showGradientBar = false,
    this.gradientBarColor,
  });

  final String? hintText;
  final TextEditingController controller;
  final double? fontSize;
  final FontWeight? fontWeight;
  final double? lineHeight;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final double? height;
  final double? width;
  final Color? fillColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final double? borderRadius;
  final EdgeInsetsGeometry? contentPadding;
  final bool showGradientBar;
  final Color? gradientBarColor;

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: controller,
      hintText: hintText,
      fontSize: fontSize,
      fontWeight: fontWeight,
      lineHeight: lineHeight,
      prefixIcon: prefixIcon ?? const Icon(Icons.search, color: Colors.grey),
      suffixIcon: suffixIcon,
      onChanged: onChanged,
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.search,
      height: height ?? 48.h,
      width: width,
      fillColor: fillColor,
      borderColor: borderColor,
      focusedBorderColor: focusedBorderColor,
      borderRadius: borderRadius,
      contentPadding: contentPadding,
      showGradientBar: showGradientBar,
      gradientBarColor: gradientBarColor,
    );
  }
}
