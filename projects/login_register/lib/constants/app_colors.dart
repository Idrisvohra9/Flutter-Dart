import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF2563EB);
  static const Color primaryLight = Color(0xFF3B82F6);
  static const Color facebookBlue = Color(0xFF0866FF);
  
  // Text Colors
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF475569);
  static const Color textHint = Color(0xFF94A3B8);
  
  // Background Colors
  static const Color background = Colors.white;
  static const Color inputBackground = Color(0xFFF8FAFC);
  
  // Border Colors
  static const Color border = Color(0xFFCBD5E1);
  
  // Icon Colors
  static const Color iconDefault = Color(0xFF64748B);
}

class AppTextStyles {
  static const TextStyle title = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );
  
  static const TextStyle subtitle = TextStyle(
    fontSize: 14,
    color: AppColors.textSecondary,
  );
  
  static const TextStyle hint = TextStyle(
    color: AppColors.textHint,
  );
  
  static const TextStyle buttonText = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );
  
  static const TextStyle linkText = TextStyle(
    color: AppColors.primary,
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );
  
  static const TextStyle bodyText = TextStyle(
    color: AppColors.textSecondary,
    fontSize: 14,
  );
}
