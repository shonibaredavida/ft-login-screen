import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ui_layouts/colors.dart';
import 'package:ui_layouts/textstyles.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    this.isTextButton = false,
    required this.link,
    required this.label,
    this.iconString,
  });

  final bool isTextButton;
  final VoidCallback? link;
  final String? iconString;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: SizedBox(
        height: 56,
        child: isTextButton
            ? TextButton.icon(
                onPressed: link,
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(32),
                    side: BorderSide(width: 1, color: AppColors.grey2),
                  ),
                ),
                icon: iconString != null ? SvgPicture.asset(iconString!) : null,
                label: Text(
                  label,
                  style: AppTextStyles.semiBold.copyWith(letterSpacing: 0.02),
                ),
              )
            : ElevatedButton(
                onPressed: link,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(32),
                  ),
                ),
                child: Text(
                  label,
                  style: AppTextStyles.semiBold.copyWith(
                    letterSpacing: 0.02,
                    color: AppColors.whiteColor,
                  ),
                ),
              ),
      ),
    );
  }
}
