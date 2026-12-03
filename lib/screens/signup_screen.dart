import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/app_text_field.dart';
import '../widgets/auth_footer.dart';
import '../widgets/primary_button.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  Widget _requirement(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
          children: [
            const Icon(Icons.check_circle, size: 16, color: AppColors.primary),
            const SizedBox(width: 4),
            Text(text,
                style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.grey)),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: AppColors.arrow),
                onPressed: () => Navigator.pop(context),
              ),
              const SizedBox(height: 16),
              const Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Create your account',
                            style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: AppColors.title)),
                        SizedBox(height: 8),
                        Text('Let’s get you started on your learning journey.',
                            style: TextStyle(
                                fontSize: 12, color: AppColors.grey)),
                      ],
                    ),
                  ),
                  // Placeholder: replace with the exported illustration.
                  SizedBox(
                    width: 80,
                    height: 70,
                    child: Icon(Icons.how_to_reg,
                        size: 56, color: AppColors.primary),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const AppTextField(hint: 'Username', icon: Icons.person_outline),
              const SizedBox(height: 21),
              const AppTextField(
                  hint: 'Enter Your Email', icon: Icons.mail_outline),
              const SizedBox(height: 21),
              const AppTextField(
                  hint: 'Password',
                  icon: Icons.lock_outline,
                  isPassword: true),
              const SizedBox(height: 21),
              const AppTextField(
                  hint: 'Confirm Password',
                  icon: Icons.lock_outline,
                  isPassword: true),
              const SizedBox(height: 16),
              _requirement('At least 8 characters'),
              _requirement('Include a number & symbols'),
              _requirement('Include a capital letter'),
              const SizedBox(height: 24),
              PrimaryButton(
                  text: 'Sign Up',
                  icon: Icons.arrow_circle_right_outlined,
                  onPressed: () {}),
              const SizedBox(height: 16),
              Center(
                child: AuthFooter(
                  question: 'Already have an account?',
                  action: 'Log in',
                  onTap: () => Navigator.pop(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
