import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../providers/profile_provider.dart';

class LogoutScreen extends StatelessWidget {
  const LogoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProfileProvider>();
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Padding(
            padding: EdgeInsets.all(context.wp(6).clamp(20.0, 32.0)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.school_rounded, size: context.wp(16).clamp(64.0, 96.0), color: AppColors.primary),
                SizedBox(height: context.hp(6).clamp(40.0, 60.0)),
                Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: AppColors.error.withValues(alpha: 0.1), shape: BoxShape.circle), child: const Icon(Icons.logout_rounded, size: 48, color: AppColors.error)),
                SizedBox(height: context.hp(3).clamp(16.0, 28.0)),
                Text('Log Out', style: TextStyle(fontSize: context.sp(22).clamp(18.0, 28.0), fontFamily: 'Poppins', fontWeight: FontWeight.bold, color: AppColors.textDark)),
                SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),
                Text('Are you sure you want to log out\nof your account?', textAlign: TextAlign.center, style: TextStyle(fontSize: context.sp(14).clamp(12.0, 16.0), fontFamily: 'Inter', color: AppColors.textMedium)),
                SizedBox(height: context.hp(5).clamp(32.0, 48.0)),
                SizedBox(
                  width: double.infinity, height: context.hp(6).clamp(46.0, 56.0),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    onPressed: provider.isLoading ? null : () async {
                      await provider.logout();
                      if (context.mounted) context.go('/login');
                    },
                    child: provider.isLoading ? const CircularProgressIndicator(color: Colors.white) : Text('Log Out', style: TextStyle(fontSize: context.sp(14).clamp(12.0, 18.0), fontFamily: 'Poppins', fontWeight: FontWeight.w600, color: Colors.white)),
                  ),
                ),
                SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),
                SizedBox(
                  width: double.infinity, height: context.hp(6).clamp(46.0, 56.0),
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(side: const BorderSide(color: AppColors.border), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    onPressed: () => context.pop(),
                    child: Text('Cancel', style: TextStyle(fontSize: context.sp(14).clamp(12.0, 18.0), fontFamily: 'Poppins', fontWeight: FontWeight.w600, color: AppColors.textMedium)),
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