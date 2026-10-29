import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../providers/profile_provider.dart';
import '../widgets/password_strength_meter.dart';

class SecurityPrivacyScreen extends StatefulWidget {
  const SecurityPrivacyScreen({super.key});

  @override
  State<SecurityPrivacyScreen> createState() => _SecurityPrivacyScreenState();
}

class _SecurityPrivacyScreenState extends State<SecurityPrivacyScreen> {
  String _newPasswordText = '';

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProfileProvider>();
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: context.wp(5).clamp(16.0, 24.0),
            vertical: context.hp(1).clamp(8.0, 16.0),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppBackHeader(title: 'Security & Privacy'),
                  SizedBox(height: context.hp(3).clamp(16.0, 28.0)),
                  Text(
                    'Change Password',
                    style: TextStyle(
                      fontSize: context.sp(16).clamp(14.0, 20.0),
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),
                  Text(
                    'Keep your account safe and secure.',
                    style: TextStyle(
                      fontSize: context.sp(12).clamp(10.0, 14.0),
                      fontFamily: 'Inter',
                      color: AppColors.textMedium,
                    ),
                  ),
                  SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
                  _buildPassField('Current Password', provider.currentPasswordController, provider, context),
                  _buildPassField('New Password', provider.newPasswordController, provider, context, onChanged: (val) {
                    setState(() => _newPasswordText = val);
                  }),
                  PasswordStrengthMeter(password: _newPasswordText),
                  SizedBox(height: context.hp(1.5).clamp(10.0, 16.0)),
                  _buildPassField('Confirm Password', provider.confirmPasswordController, provider, context),
                  SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(46.0, 56.0),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: provider.isLoading
                          ? null
                          : () async {
                              bool success = await provider.changePassword();
                              if (success && context.mounted) {
                                setState(() => _newPasswordText = '');
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Password Updated Successfully!')),
                                );
                              }
                            },
                      child: provider.isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : Text(
                              'Update Password',
                              style: TextStyle(
                                fontSize: context.sp(14).clamp(12.0, 18.0),
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                    ),
                  ),
                  SizedBox(height: context.hp(4).clamp(24.0, 36.0)),
                  Text(
                    'Privacy Settings',
                    style: TextStyle(
                      fontSize: context.sp(16).clamp(14.0, 20.0),
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
                  _buildToggle(
                    'Profile Visibility',
                    'Visible to all students',
                    provider.profile?.privacySettings.profileVisibility ?? true,
                    (v) => provider.togglePrivacy('profileVisibility'),
                    context,
                  ),
                  _buildToggle(
                    'Show Progress',
                    'Allow others to see your progress',
                    provider.profile?.privacySettings.showProgress ?? true,
                    (v) => provider.togglePrivacy('showProgress'),
                    context,
                  ),
                  _buildToggle(
                    'Email Notifications',
                    'Receive updates via email',
                    provider.profile?.privacySettings.emailNotifications ?? true,
                    (v) => provider.togglePrivacy('emailNotifications'),
                    context,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPassField(
    String label,
    TextEditingController ctrl,
    ProfileProvider provider,
    BuildContext context, {
    Function(String)? onChanged,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: context.hp(1.5).clamp(10.0, 16.0)),
      child: TextFormField(
        controller: ctrl,
        obscureText: !provider.isPasswordVisible,
        onChanged: onChanged,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: AppColors.surface,
          suffixIcon: IconButton(
            icon: Icon(provider.isPasswordVisible ? Icons.visibility : Icons.visibility_off, color: AppColors.textLight),
            onPressed: provider.togglePasswordVisibility,
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.border)),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.border)),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.primary)),
        ),
      ),
    );
  }

  Widget _buildToggle(String title, String sub, bool val, Function(bool) onChange, BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: context.hp(1.5).clamp(10.0, 16.0)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontSize: context.sp(14).clamp(12.0, 16.0), fontWeight: FontWeight.w600, color: AppColors.textDark)),
                Text(sub, style: TextStyle(fontSize: context.sp(12).clamp(10.0, 14.0), color: AppColors.textMedium)),
              ],
            ),
          ),
          Switch(value: val, onChanged: onChange, activeThumbColor: AppColors.primary),
        ],
      ),
    );
  }
}