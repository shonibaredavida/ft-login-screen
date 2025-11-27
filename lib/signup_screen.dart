import 'package:flutter/material.dart';
import 'package:ui_layouts/app_button_widget.dart';
import 'package:ui_layouts/app_text_form_field_widget.dart';
import 'package:ui_layouts/colors.dart';
import 'package:ui_layouts/textstyles.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final nameController = TextEditingController();
    final passController = TextEditingController();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight:
                    MediaQuery.of(context).size.height -
                    MediaQuery.of(context).padding.top,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 8.0, bottom: 16),
                        child: Align(
                          alignment: AlignmentGeometry.center,
                          child: Image.asset('assets/pngs/logo.png'),
                        ),
                      ),
                      Align(
                        alignment: AlignmentGeometry.centerLeft,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Create Account', style: AppTextStyles.medium),
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 4.0,
                                bottom: 24,
                              ),
                              child: Text(
                                'Sign up to get started!',
                                style: AppTextStyles.regular.copyWith(
                                  fontFamily: AppTextStyles.lato,
                                  color: AppColors.grey8,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      AppTextFormField(
                        label: 'Username',
                        nameController: nameController,
                        isPasswordField: false,
                      ),
                      AppTextFormField(
                        label: 'Password',
                        nameController: passController,
                        isPasswordField: true,
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AppButton(link: () {}, label: 'SignUp'),
                      AppButton(
                        isTextButton: true,
                        link: () {},
                        label: 'Continue with Google',
                        iconString: 'assets/svgs/google.svg',
                      ),
                      AppButton(
                        isTextButton: true,
                        link: () {},
                        label: 'Continue with Google',
                        iconString: 'assets/svgs/apple.svg',
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 8.0, bottom: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Already have an account? ',
                              style: AppTextStyles.regular.copyWith(
                                fontSize: 14,
                                color: AppColors.grey8,
                                letterSpacing: 1.4,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {},
                              child: Text(
                                'Login',
                                style: AppTextStyles.medium.copyWith(
                                  color: AppColors.primaryColor,
                                  fontSize: 14,
                                  letterSpacing: 1.4,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
