import 'package:flutter/widgets.dart';
import 'package:ui_layouts/colors.dart';

class AppTextStyles {
  static const String poppins = 'Poppins';
  static const String lato = 'Lato';

  static const medium = TextStyle(
    height: 1.5,
    fontSize: 18,
    fontWeight: FontWeight.w500,
    fontFamily: poppins,
    color: AppColors.grey11,
  );

  static const regular = TextStyle(
    height: 1.4,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.grey11,
    fontFamily: poppins,
  );

  static const semiBold = TextStyle(
    height: 1.4,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.grey11,
    fontFamily: poppins,
  );
}
