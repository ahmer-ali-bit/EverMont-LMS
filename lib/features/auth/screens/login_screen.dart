/// login_screen.dart - Login Screen (With Navigation restored)
/// Feature: Auth
library;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_textfield.dart';
import '../providers/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _rememberMe = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    final provider = context.read<AuthProvider>();
    final success =
        await provider.login(_emailCtrl.text.trim(), _passwordCtrl.text);

    if (success && mounted) {
    
      
      // RESTORED NAVIGATION TO DASHBOARD
      context.go('/dashboard');
    } else if (mounted && provider.errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(provider.errorMessage!)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final fieldGap = SizedBox(height: context.hp(2).clamp(14.0, 20.0));

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: context.isDesktop ? 460 : double.infinity,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Banner Image
                  Image.asset(
                    'assets/images/login image.png',
                    height: context.hp(22).clamp(140.0, 200.0),
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => SizedBox(
                      height: context.hp(18).clamp(120.0, 160.0),
                      child: const ColoredBox(color: AppColors.primary50),
                    ),
                  ),

                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.wp(6).clamp(20.0, 32.0),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SizedBox(height: context.hp(2.5).clamp(16.0, 24.0)),

                          // Header
                          Text(
                            'Welcome Back 👋',
                            style: AppTextStyles.h1(context),
                          ),
                          SizedBox(height: context.hp(1).clamp(8.0, 12.0)),
                          Text(
                            'Sign in to continue your learning journey.',
                            style: AppTextStyles.bodyMedium(context),
                          ),

                          SizedBox(height: context.hp(3.5).clamp(24.0, 36.0)),

                          // Fields
                          CustomTextField(
                            hintText: 'Email / Phone',
                            prefixIcon: Iconsax.sms,
                            controller: _emailCtrl,
                            keyboardType: TextInputType.emailAddress,
                            validator: Validators.email,
                          ),
                          fieldGap,

                          CustomTextField(
                            hintText: 'Password',
                            prefixIcon: Iconsax.lock,
                            isPassword: true,
                            controller: _passwordCtrl,
                            validator: Validators.password,
                          ),

                          SizedBox(height: context.hp(1.5).clamp(10.0, 16.0)),

                          // Remember + Forgot
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  SizedBox(
                                    height: 22,
                                    width: 22,
                                    child: Checkbox(
                                      value: _rememberMe,
                                      onChanged: (v) => setState(
                                        () => _rememberMe = v ?? false,
                                      ),
                                      activeColor: AppColors.primary800,
                                      materialTapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                    ),
                                  ),
                                  SizedBox(
                                    width: context.wp(2).clamp(8.0, 12.0),
                                  ),
                                  Text(
                                    'Remember me',
                                    style: AppTextStyles.bodyMedium(context),
                                  ),
                                ],
                              ),
                              TextButton(
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size.zero,
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                onPressed: () =>
                                    context.push('/forgot-password'),
                                child: Text(
                                  'Forgot Password?',
                                  style: AppTextStyles.bodyMedium(
                                    context,
                                    color: AppColors.primary800,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const Spacer(),

                          // Login Button
                          Consumer<AuthProvider>(
                            builder: (context, provider, _) => CustomButton(
                              text: 'Login',
                              isLoading: provider.isLoading,
                              onPressed: _handleLogin,
                            ),
                          ),

                          SizedBox(height: context.hp(2.5).clamp(16.0, 24.0)),

                          // OR Divider
                          Row(
                            children: [
                              const Expanded(
                                child: Divider(color: AppColors.border),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: context.wp(4).clamp(12.0, 20.0),
                                ),
                                child: Text(
                                  'OR',
                                  style: AppTextStyles.bodySmall(context),
                                ),
                              ),
                              const Expanded(
                                child: Divider(color: AppColors.border),
                              ),
                            ],
                          ),

                          SizedBox(height: context.hp(2.5).clamp(16.0, 24.0)),

                          // Google Auth Button
                          CustomButton(
                            text: 'Continue with Google',
                            variant: ButtonVariant.outline,
                            icon: Icon(
                              Icons.g_mobiledata_rounded,
                              color: AppColors.error,
                              size: context.sp(28).clamp(24.0, 32.0),
                            ),
                            onPressed: () {
                              // TODO(API): Google Sign-In
                            },
                          ),

                          SizedBox(height: context.hp(3).clamp(20.0, 28.0)),

                          // Register Redirection
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Don't have an account? ",
                                style: AppTextStyles.bodyMedium(context),
                              ),
                              GestureDetector(
                                onTap: () => context.push('/register'),
                                child: Text(
                                  'Create Account',
                                  style: AppTextStyles.bodyMedium(
                                    context,
                                    color: AppColors.primary800,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: context.hp(2.5).clamp(16.0, 28.0)),
                        ],
                      ),
                    ),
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