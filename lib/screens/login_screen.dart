import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/app_text_field.dart';
import '../widgets/auth_footer.dart';
import '../widgets/primary_button.dart';
import 'signup_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  Widget _social(Widget child) => Container(
        width: 40,
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.primary),
          borderRadius: BorderRadius.circular(8),
        ),
        child: child,
      );

  @override
  Widget build(BuildContext context) {
    const line = Expanded(
      child: Divider(color: AppColors.divider, thickness: 1.5),
    );

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: AppColors.arrow),
                  onPressed: () => Navigator.maybePop(context),
                ),
              ),
              const SizedBox(height: 90),
              const Text('Welcome back! 👋',
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.title)),
              const SizedBox(height: 8),
              const Text('Log in to continue your learning journey',
                  style: TextStyle(fontSize: 12, color: AppColors.grey)),
              const SizedBox(height: 56),
              const AppTextField(
                  hint: 'Enter Your Email', icon: Icons.mail_outline),
              const SizedBox(height: 24),
              const AppTextField(
                  hint: 'Password',
                  icon: Icons.lock_outline,
                  isPassword: true),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: const Text('Forgot password?',
                      style:
                          TextStyle(fontSize: 12, color: AppColors.primary)),
                ),
              ),
              const SizedBox(height: 40),
              PrimaryButton(text: 'Log In', icon: Icons.login, onPressed: () {}),
              const SizedBox(height: 16),
              const Row(
                children: [
                  line,
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text('or'),
                  ),
                  line,
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _social(const Icon(Icons.facebook, color: AppColors.primary)),
                  const SizedBox(width: 24),
                  _social(const Text('G',
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary))),
                  const SizedBox(width: 24),
                  _social(const Icon(Icons.camera_alt_outlined,
                      color: AppColors.primary)),
                ],
              ),
              const SizedBox(height: 12),
              AuthFooter(
                question: 'Don’t have an account?',
                action: 'Sign Up',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SignUpScreen()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
