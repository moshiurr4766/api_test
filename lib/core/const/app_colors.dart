import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryColor = Color(0xff47E0E7);
  static const Color secondaryColor = Color(0xff000710);
  static const Color buttonColor = Color(0xff47E0E7);
  static const Color buttonTextColor = Color.fromARGB(255, 0, 0, 0);

  static const Color bgColor = Color(0xffEFEFEF);
  static const Color textColor = Color.fromARGB(255, 0, 0, 0);

  static const LinearGradient gradientColor = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF7B4BF5), Color(0xFFBD5FF3)],
  );
  static const Color gradientStart = Color(0xFF55F5F6);
  static const Color gradientEnd = Color(0xFFFFCD1B);
  static LinearGradient get intermediateGradient => const LinearGradient(
    colors: [gradientStart, gradientEnd],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}
