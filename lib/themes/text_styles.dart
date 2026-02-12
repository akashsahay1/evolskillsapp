import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  /// LOGO
  static const logo = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );

  /// TITLES
  static const title = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );

  static const sectionTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );

  /// SUBTITLE
  static const subtitle = TextStyle(fontSize: 14, color: AppColors.grey);

  /// LABEL
  static const label = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );

  /// BUTTON
  static const button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.black,
  );

  /// LINKS
  static const link = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
  );

  /// HERO
  static const heroTitle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );

  static const heroDesc = TextStyle(fontSize: 14, color: Colors.white70);

  /// GREETING
  static const greetingSmall = TextStyle(fontSize: 14, color: AppColors.grey);

  static const greetingName = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );

  /// CARDS
  static const cardTitle = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );

  static const cardSubtitle = TextStyle(fontSize: 12, color: AppColors.grey);

  /// STATS
  static const statValue = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColors.primary,
  );

  /// FOOTER
  static const footerActive = TextStyle(
    fontSize: 12,
    color: AppColors.primary,
    fontWeight: FontWeight.w600,
  );

  static const footerInactive = TextStyle(fontSize: 12, color: AppColors.grey);
}
