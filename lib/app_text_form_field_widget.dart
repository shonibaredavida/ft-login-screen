import 'package:flutter/material.dart';
import 'package:ui_layouts/colors.dart';
import 'package:ui_layouts/textstyles.dart';

class AppTextFormField extends StatefulWidget {
  const AppTextFormField({
    super.key,
    required this.label,
    required this.nameController,
    required this.isPasswordField,
  });

  final String label;
  final TextEditingController nameController;
  final bool isPasswordField;

  @override
  State<AppTextFormField> createState() => _AppTextFormFieldState();
}

class _AppTextFormFieldState extends State<AppTextFormField> {
  bool obscure = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          widget.label,
          style: AppTextStyles.medium.copyWith(
            color: AppColors.grey9,
            height: 2.3,
            fontSize: 12,
          ),
        ),
        SizedBox(
          height: 56,
          child: TextFormField(
            controller: widget.nameController,
            style: AppTextStyles.medium.copyWith(
              fontSize: 14,
              letterSpacing: 0.05,
            ),
            obscureText: obscure,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                vertical: 24, // adjust until text is centered nicely
                horizontal: 16,
              ),
              suffixIcon: widget.isPasswordField
                  ? GestureDetector(
                      onTap: () {
                        obscure = !obscure;
                        setState(() {});
                      },
                      child: Icon(
                        !obscure ? Icons.visibility : Icons.visibility_outlined,
                        color: AppColors.primaryColor,
                      ),
                    )
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: AppColors.grey4, width: 0.8),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
