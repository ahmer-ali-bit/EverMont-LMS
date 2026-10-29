import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../../profile/providers/profile_provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _selectedLanguage = 'English';

  void _showLanguageSelector(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        padding: EdgeInsets.all(context.wp(5).clamp(16.0, 24.0)),
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select Language',
              style: TextStyle(
                fontSize: context.sp(18).clamp(16.0, 22.0),
                fontWeight: FontWeight.bold,
                fontFamily: 'Poppins',
                color: AppColors.textDark,
              ),
            ),
            SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
            ...['English', 'Urdu (اردو)', 'Arabic (العربية)', 'Spanish'].map((lang) => RadioListTile<String>(
                  title: Text(lang, style: const TextStyle(fontFamily: 'Inter')),
                  value: lang,
                  groupValue: _selectedLanguage,
                  activeColor: AppColors.primary,
                  onChanged: (val) {
                    setState(() => _selectedLanguage = val!);
                    Navigator.pop(ctx);
                  },
                )),
          ],
        ),
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'Evermont LMS',
      applicationVersion: 'v1.0.0 (Build 102)',
      applicationIcon: const Icon(Icons.school, size: 48, color: AppColors.primary),
      children: [
        const SizedBox(height: 12),
        const Text(
          'Evermont Global Technologies Learning Management System (LMS) empowers students and professionals with industry-standard courses and projects.',
          style: TextStyle(fontSize: 13, fontFamily: 'Inter'),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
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
                  const AppBackHeader(title: 'Settings'),
                  SizedBox(height: context.hp(3).clamp(16.0, 28.0)),
                  _SectionTitle(title: 'Account Settings', context: context),
                  _SettingsItem(
                    icon: Icons.person_outline,
                    title: 'Account Settings',
                    subtitle: 'Update your account details',
                    onTap: () => context.push(AppRoutes.profileEdit),
                    context: context,
                  ),
                  _SettingsItem(
                    icon: Icons.notifications_outlined,
                    title: 'Notifications',
                    subtitle: 'Manage your notifications',
                    onTap: () => context.push(AppRoutes.notifications),
                    context: context,
                  ),
                  _SettingsItem(
                    icon: Icons.school_outlined,
                    title: 'Learning Preferences',
                    subtitle: 'Customize learning experience',
                    onTap: () => context.push(AppRoutes.profilePreferences),
                    context: context,
                  ),
                  SizedBox(height: context.hp(2).clamp(10.0, 18.0)),

                  _SectionTitle(title: 'Appearance', context: context),
                  Consumer<ProfileProvider>(
                    builder: (ctx, provider, _) => _SettingsItem(
                      icon: Icons.dark_mode_outlined,
                      title: 'Appearance',
                      subtitle: provider.isDarkMode ? 'Dark Mode' : 'Light Mode',
                      trailing: Switch(
                        value: provider.isDarkMode,
                        onChanged: (_) => provider.toggleDarkMode(),
                        activeThumbColor: AppColors.primary,
                      ),
                      onTap: provider.toggleDarkMode,
                      context: context,
                    ),
                  ),
                  _SettingsItem(
                    icon: Icons.language,
                    title: 'Language',
                    subtitle: _selectedLanguage,
                    onTap: () => _showLanguageSelector(context),
                    context: context,
                  ),
                  SizedBox(height: context.hp(2).clamp(10.0, 18.0)),

                  _SectionTitle(title: 'Support', context: context),
                  _SettingsItem(
                    icon: Icons.help_outline,
                    title: 'Help & Support',
                    subtitle: 'Get help and support',
                    onTap: () => context.push(AppRoutes.profileHelp),
                    context: context,
                  ),
                  _SettingsItem(
                    icon: Icons.info_outline,
                    title: 'About App',
                    subtitle: 'Version 1.0.0',
                    onTap: () => _showAboutDialog(context),
                    context: context,
                  ),
                  SizedBox(height: context.hp(3).clamp(16.0, 28.0)),

                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(46.0, 56.0),
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.error),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      icon: const Icon(Icons.logout, color: AppColors.error),
                      label: Text(
                        'Log Out',
                        style: TextStyle(
                          fontSize: context.sp(14).clamp(12.0, 18.0),
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600,
                          color: AppColors.error,
                        ),
                      ),
                      onPressed: () => context.push(AppRoutes.logout),
                    ),
                  ),
                  SizedBox(height: context.hp(3).clamp(16.0, 28.0)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final BuildContext context;
  const _SectionTitle({required this.title, required this.context});
  @override
  Widget build(BuildContext buildContext) {
    return Padding(
      padding: EdgeInsets.only(bottom: context.hp(1.5).clamp(8.0, 14.0)),
      child: Text(
        title,
        style: TextStyle(
          fontSize: context.sp(16).clamp(14.0, 20.0),
          fontWeight: FontWeight.w600,
          fontFamily: 'Poppins',
          color: AppColors.textDark,
        ),
      ),
    );
  }
}

class _SettingsItem extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  final VoidCallback onTap;
  final BuildContext context;
  final Widget? trailing;
  const _SettingsItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    required this.context,
    this.trailing,
  });
  @override
  Widget build(BuildContext buildContext) {
    return Container(
      margin: EdgeInsets.only(bottom: context.hp(1).clamp(6.0, 10.0)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: AppColors.primary),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: context.sp(14).clamp(12.0, 16.0),
            fontWeight: FontWeight.w600,
            color: AppColors.textDark,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            fontSize: context.sp(12).clamp(10.0, 14.0),
            color: AppColors.textLight,
          ),
        ),
        trailing: trailing ?? const Icon(Icons.chevron_right, color: AppColors.textLight),
        onTap: onTap,
      ),
    );
  }
}