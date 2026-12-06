
import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppStyles {
  static const double paddingSmall = 8;
  static const double paddingMedium = 16;
  static const double paddingLarge = 24;

  static const double radiusSmall = 6;
  static const double radiusMedium = 12;
  static const double radiusLarge = 20;

  static const BoxDecoration cardDecoration = BoxDecoration(
    color: AppColors.surface,
    borderRadius: BorderRadius.all(
      Radius.circular(radiusMedium),
    ),
    border: Border.fromBorderSide(
      BorderSide(color: AppColors.border),
    ),
  );

  static const BoxDecoration containerDecoration = BoxDecoration(
    color: AppColors.background,
  );
}
