import 'dart:io';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/utils/responsive_helper.dart';
import '../providers/profile_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProfileProvider>().loadProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProfileProvider>();
    final isDark = provider.isDarkMode;

    return Theme(
      data: isDark ? ThemeData.dark().copyWith(
        scaffoldBackgroundColor: AppColors.primary900,
        colorScheme: const ColorScheme.dark(primary: AppColors.primary),
      ) : Theme.of(context),
      child: Scaffold(
        backgroundColor: isDark ? AppColors.primary900 : AppColors.background,
        body: SafeArea(
          child: provider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : provider.profile == null
                  ? const Center(child: Text('No profile'))
                  : SingleChildScrollView(
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 460),
                          child: _buildContent(context, provider, isDark),
                        ),
                      ),
                    ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, ProfileProvider provider, bool isDark) {
    final profile = provider.profile!;
    final textColor = isDark ? Colors.white : AppColors.textDark;
    final textMediumColor = isDark ? Colors.white70 : AppColors.textMedium;
    final surfaceColor = isDark ? AppColors.primary800 : Colors.white;

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: context.wp(5).clamp(16.0, 24.0), vertical: context.hp(2).clamp(12.0, 20.0)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
      
            children: [
             IconButton(
                icon: Icon(Icons.settings_outlined, color: textColor, size: context.wp(6).clamp(22.0, 28.0)),
                onPressed: () => context.push(AppRoutes.settings),
              ),
            ],
          ),
        ),
        SizedBox(height: context.hp(2).clamp(10.0, 18.0)),
        CircleAvatar(
          radius: context.wp(12).clamp(45.0, 60.0),
          backgroundColor: AppColors.primary.withValues(alpha: 0.1),
          backgroundImage: profile.avatarUrl != null && profile.avatarUrl!.isNotEmpty 
            ? (profile.avatarUrl!.startsWith('http') ? NetworkImage(profile.avatarUrl!) as ImageProvider : FileImage(File(profile.avatarUrl!)))
            : null,
          child: (profile.avatarUrl == null || profile.avatarUrl!.isEmpty)
              ? Text(profile.name.substring(0, 1), style: TextStyle(fontSize: context.sp(24).clamp(20.0, 32.0), fontWeight: FontWeight.bold, color: AppColors.primary))
              : null,
        ),
        SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),
        Text(profile.name, style: TextStyle(fontSize: context.sp(20).clamp(16.0, 24.0), fontWeight: FontWeight.w700, fontFamily: 'Poppins', color: textColor)),
        Text(profile.role, style: TextStyle(fontSize: context.sp(14).clamp(12.0, 16.0), fontFamily: 'Inter', color: textMediumColor)),
        if (profile.preferredCategories.isNotEmpty)
          Text(profile.preferredCategories.first.name, style: TextStyle(fontSize: context.sp(12).clamp(10.0, 14.0), fontFamily: 'Inter', color: AppColors.primary)),
        
        SizedBox(height: context.hp(3).clamp(16.0, 28.0)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: context.wp(5).clamp(16.0, 24.0)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _StatItem(value: '${profile.totalCourses}', label: 'Courses', isDark: isDark),
              _StatItem(value: '${profile.totalProjects}', label: 'Projects', isDark: isDark),
              _StatItem(value: '${profile.totalCertificates}', label: 'Certificates', isDark: isDark),
            ],
          ),
        ),
        
        Padding(
          padding: EdgeInsets.all(context.wp(5).clamp(16.0, 24.0)),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(context.wp(4).clamp(14.0, 20.0)),
            decoration: BoxDecoration(color: isDark ? AppColors.primary700 : AppColors.border.withValues(alpha: 0.3), borderRadius: BorderRadius.circular(12)),
            child: Text(profile.motivationQuote, textAlign: TextAlign.center, style: TextStyle(fontStyle: FontStyle.italic, fontSize: context.sp(13).clamp(11.0, 16.0), color: textMediumColor)),
          ),
        ),
        
        Container(
          margin: EdgeInsets.symmetric(horizontal: context.wp(5).clamp(16.0, 24.0)),
          decoration: BoxDecoration(color: surfaceColor, borderRadius: BorderRadius.circular(16)),
          child: Column(
            children: [
              _MenuTile(icon: Icons.person_outline, title: 'Edit Profile', onTap: () => context.push(AppRoutes.profileEdit), isDark: isDark),
              _MenuTile(icon: Icons.bar_chart_rounded, title: 'Learning Progress', onTap: () => context.push(AppRoutes.profileStats), isDark: isDark),
              _MenuTile(icon: Icons.workspace_premium_outlined, title: 'My Certificates', onTap: () => context.push(AppRoutes.certificates), isDark: isDark),
              _MenuTile(icon: Icons.settings_outlined, title: 'Settings', onTap: () => context.push(AppRoutes.settings), isDark: isDark, isLast: true),
            ],
          ),
        ),
        SizedBox(height: context.hp(4).clamp(24.0, 40.0)),
      ],
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value, label; final bool isDark;
  const _StatItem({required this.value, required this.label, required this.isDark});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: context.sp(18).clamp(16.0, 24.0), fontWeight: FontWeight.bold, fontFamily: 'Poppins', color: isDark ? Colors.white : AppColors.textDark)),
        Text(label, style: TextStyle(fontSize: context.sp(12).clamp(10.0, 14.0), fontFamily: 'Inter', color: isDark ? Colors.white70 : AppColors.textMedium)),
      ],
    );
  }
}

class _MenuTile extends StatelessWidget {
  final IconData icon; final String title; final VoidCallback onTap; final bool isDark, isLast;
  const _MenuTile({required this.icon, required this.title, required this.onTap, required this.isDark, this.isLast = false});
  @override
  Widget build(BuildContext context) {
    final color = isDark ? Colors.white : AppColors.textDark;
    final bgColor = isDark ? Colors.white.withValues(alpha: 0.05) : AppColors.surface;
    return Column(
      children: [
        ListTile(
          tileColor: bgColor,
          leading: Icon(icon, color: color),
          title: Text(title, style: TextStyle(fontSize: context.sp(14).clamp(12.0, 16.0), fontWeight: FontWeight.w500, color: color)),
          trailing: Icon(Icons.chevron_right, color: isDark ? Colors.white54 : AppColors.textLight),
          onTap: onTap,
        ),
        if (!isLast) Divider(height: 1, color: isDark ? Colors.white12 : AppColors.border),
      ],
    );
  }
}