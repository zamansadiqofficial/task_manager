import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppTextStyles {
  static const pageTitle = TextStyle(
    color: AppColors.ink,
    fontSize: 28,
    fontWeight: FontWeight.w700,
    height: 1.2,
  );
  static const sectionTitle = TextStyle(
    color: AppColors.ink,
    fontSize: 18,
    fontWeight: FontWeight.w700,
  );
  static const taskTitle = TextStyle(
    color: AppColors.ink,
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );
  static const body = TextStyle(
    color: AppColors.muted,
    fontSize: 14,
    height: 1.5,
  );
  static const label = TextStyle(
    color: AppColors.ink,
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );
}
