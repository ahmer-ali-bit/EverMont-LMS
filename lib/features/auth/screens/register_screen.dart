/// register_screen.dart - Create account (Figma spacing restored)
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

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _agreedToTerms = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    if (!_formKey.currentState!.validate()) return;

    if (!_agreedToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please agree to Terms & Conditions')),
      );
      return;
    }

    final provider = context.read<AuthProvider>();
    final success = await provider.register(
      name: _nameCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
      password: _passwordCtrl.text,
    );

    if (success && mounted) {
      context.push('/otp-verification');
    } else if (mounted && provider.errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(provider.errorMessage!)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Pehle jaisi comfortable field spacing
    final fieldGap = SizedBox(height: context.hp(2).clamp(14.0, 20.0));

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: context.isDesktop ? 460 : double.infinity,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Back button
                Padding(
                  padding: EdgeInsets.only(
                    left: context.wp(4).clamp(8.0, 16.0),
                    top: context.hp(0.5).clamp(4.0, 8.0),
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      icon: const Icon(Iconsax.arrow_left),
                      onPressed: () => context.pop(),
                    ),
                  ),
                ),

                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.wp(6).clamp(20.0, 32.0),
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Header — pehle jaisi spacing
                          Text(
                            'Create Your Account',
                            style: AppTextStyles.h1(context),
                          ),
                          SizedBox(height: context.hp(1).clamp(8.0, 12.0)),
                          Text(
                            'Join Evermont and start your learning journey.',
                            style: AppTextStyles.bodyMedium(context),
                          ),

                          SizedBox(height: context.hp(4).clamp(24.0, 36.0)),

                          CustomTextField(
                            hintText: 'Full Name',
                            prefixIcon: Iconsax.user,
                            controller: _nameCtrl,
                            validator: (v) => Validators.required(v, 'Name'),
                          ),
                          fieldGap,

                          CustomTextField(
                            hintText: 'Email',
                            prefixIcon: Iconsax.sms,
                            controller: _emailCtrl,
                            keyboardType: TextInputType.emailAddress,
                            validator: Validators.email,
                          ),
                          fieldGap,

                          CustomTextField(
                            hintText: 'Phone Number',
                            prefixIcon: Iconsax.call,
                            controller: _phoneCtrl,
                            keyboardType: TextInputType.phone,
                            validator: (v) =>
                                Validators.required(v, 'Phone Number'),
                          ),
                          fieldGap,

                          CustomTextField(
                            hintText: 'Password',
                            prefixIcon: Iconsax.lock,
                            isPassword: true,
                            controller: _passwordCtrl,
                            validator: Validators.password,
                          ),
                          fieldGap,

                          CustomTextField(
                            hintText: 'Confirm Password',
                            prefixIcon: Iconsax.lock,
                            isPassword: true,
                            controller: _confirmCtrl,
                            validator: (v) => Validators.confirmPassword(
                              v,
                              _passwordCtrl.text,
                            ),
                          ),

                          SizedBox(height: context.hp(2).clamp(14.0, 20.0)),

                          // Terms
                          Row(
                            children: [
                              SizedBox(
                                height: 22,
                                width: 22,
                                child: Checkbox(
                                  value: _agreedToTerms,
                                  onChanged: (v) => setState(
                                    () => _agreedToTerms = v ?? false,
                                  ),
                                  activeColor: AppColors.primary800,
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                              ),
                              SizedBox(width: context.wp(2.5).clamp(8.0, 12.0)),
                              Expanded(
                                child: Text(
                                  'I agree to Terms & Conditions',
                                  style: AppTextStyles.bodySmall(
                                    context,
                                    color: AppColors.primary500,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const Spacer(),

                          // Button — bottom pe, pehle jaisa padding
                          Consumer<AuthProvider>(
                            builder: (context, provider, _) => CustomButton(
                              text: 'Create Account',
                              isLoading: provider.isLoading,
                              onPressed: _handleRegister,
                            ),
                          ),
                          SizedBox(height: context.hp(3).clamp(20.0, 32.0)),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}