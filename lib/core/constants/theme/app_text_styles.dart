import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  static const heading = TextStyle(
    fontFamily: 'AmiriQuran',
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColors.text,
  );

  static const subHeading = TextStyle(
    fontFamily: 'Lateef',
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.text,
  );

  static const body = TextStyle(
    fontFamily: 'Tajawal',
    fontSize: 20,
    fontWeight: FontWeight.w800,
    color: AppColors.text,
  );

  static const hint = TextStyle(
    fontFamily: 'Tajawal',
    fontSize: 14,
    color: AppColors.grey,
  );
}
