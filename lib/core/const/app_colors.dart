import 'package:flutter/material.dart';

class AppColors {
  // Primary & Brand Colors (Soft Aqua/Teal - Reference Match)
  static const Color primaryColor = Color(0xFF4EDFE2); // Soft Aqua/Teal (Reference)
  static const Color secondaryColor = Color(0xff000710);
  static const Color buttonColor = Color(0xFF4EDFE2); // Soft Aqua/Teal
  static const Color buttonTextColor = Color(0xFFFFFFFF); // White text on button

  // Backgrounds
  static const Color bgColor = Color(0xFFFFFFFF); // Pure White (Exact)
  static const Color textColor = Color(0xFF1A1A1A); // Near-black charcoal (Reference)
  static const Color accentColor = Color(0xFFB0B0B0); // Medium neutral gray (Inactive)
  
  // Additional colors for UI
  static const Color successColor = Color(0xFF10B981);
  static const Color warningColor = Color(0xFFFB923C);
  static const Color errorColor = Color(0xFFEF4444);
  static const Color infoColor = Color(0xFF3B82F6);
  
  // Borders & Dividers
  static const Color borderColor = Color(0xFFE5E5E5);
  static const Color dividerColor = Color(0xFFF0F0F0);
  
  // Backgrounds for cards/containers
  static const Color cardBgColor = Color(0xFFFFFDFF); // Pure White
  static const Color containerBgColor = Color(0xFFF8F8F8); // Off White
  
  // Dark theme (charcoal background for screens display)
  static const Color darkCharcoal = Color(0xFF1F2937);

  // Gradients
  static const LinearGradient gradientColor = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF7B4BF5), Color(0xFFBD5FF3)],
  );
  
  static const Color gradientStart = Color(0xFF47E0E7); // Soft Teal
  static const Color gradientEnd = Color(0xFFFFCD1B); // Yellow Accent
  
  static LinearGradient get intermediateGradient => const LinearGradient(
    colors: [gradientStart, gradientEnd],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
  
  // Status/Icon backgrounds
  static const Color successGlow = Color(0xFFD1FAE5);
  static const Color warningGlow = Color(0xFFFEF3C7);
  static const Color errorGlow = Color(0xFFFEE2E2);
}
