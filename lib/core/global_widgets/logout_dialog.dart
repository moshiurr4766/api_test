import 'package:flutter/material.dart';

import '../const/app_colors.dart';
import '../helper/custom_text.dart';

class LogOutDialog extends StatelessWidget {
  final VoidCallback onContinue;

  const LogOutDialog({super.key, required this.onContinue});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Success Icon
            // Image.asset('assets/project2images/logout.png'),
            const SizedBox(height: 16),

            // Success Text
            headingText(text: 'Are You Sure?', color: AppColors.primaryColor),
            const SizedBox(height: 15),

            normalText(
              text: "Do you want to log out?",
              maxLines: 2,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 24),

            // Continue Button
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  child: ElevatedButton(
                    onPressed: onContinue,
                    style: ElevatedButton.styleFrom(
                      // backgroundColor: AppColors.settingsScreenBar,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 15,
                      ),
                    ),
                    child: const Text(
                      "Log Out",
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                ),

                SizedBox(width: 15),
                SizedBox(
                  child: ElevatedButton(
                    onPressed: onContinue,
                    style: ElevatedButton.styleFrom(
                      // backgroundColor: AppColors.settingsScreenBar,
                      backgroundColor: AppColors.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 15,
                      ),
                    ),
                    child: const Text(
                      "Cancel",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
