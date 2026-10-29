import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../providers/profile_provider.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProfileProvider>();
    final profile = provider.profile;
    if (profile == null) return const Scaffold(body: Center(child: CircularProgressIndicator()));

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: context.wp(5).clamp(16.0, 24.0), vertical: context.hp(1).clamp(8.0, 16.0)),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                children: [
                  const AppBackHeader(title: 'Achievements'),
                  SizedBox(height: context.hp(3).clamp(16.0, 28.0)),
                  Image.asset('assets/images/achievements.png', height: context.hp(20).clamp(120.0, 160.0)),
                  SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
                  Text("You're Doing Great! 🎉", style: TextStyle(fontSize: context.sp(18).clamp(16.0, 24.0), fontFamily: 'Poppins', fontWeight: FontWeight.bold, color: AppColors.textDark)),
                  Text("Keep going! You're making excellent progress in your learning journey.", textAlign: TextAlign.center, style: TextStyle(fontSize: context.sp(13).clamp(11.0, 16.0), fontFamily: 'Inter', color: AppColors.textMedium)),
                  SizedBox(height: context.hp(3).clamp(16.0, 28.0)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _StatCol(val: '${profile.totalCertificates}', label: 'Certificates'),
                      _StatCol(val: '${profile.totalBadges}', label: 'Badges'),
                      _StatCol(val: '${profile.totalPoints}', label: 'Total Points'),
                    ],
                  ),
                  SizedBox(height: context.hp(4).clamp(24.0, 36.0)),
                  Align(alignment: Alignment.centerLeft, child: Text('Recent Achievements', style: TextStyle(fontSize: context.sp(16).clamp(14.0, 20.0), fontFamily: 'Poppins', fontWeight: FontWeight.w600, color: AppColors.textDark))),
                  SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),
                  ...profile.achievements.map((ach) => Container(
                    margin: EdgeInsets.only(bottom: context.hp(1).clamp(8.0, 12.0)),
                    padding: EdgeInsets.all(context.wp(4).clamp(14.0, 20.0)),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(color: _getIconColor(ach.iconType).withValues(alpha: 0.1), shape: BoxShape.circle),
                          child: Icon(_getIcon(ach.iconType), color: _getIconColor(ach.iconType)),
                        ),
                        SizedBox(width: context.wp(3).clamp(10.0, 16.0)),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(ach.title, style: TextStyle(fontSize: context.sp(14).clamp(12.0, 16.0), fontWeight: FontWeight.bold, color: AppColors.textDark)),
                              Text('${ach.subtitle} · ${ach.earnedAt.day}/${ach.earnedAt.month}', style: TextStyle(fontSize: context.sp(12).clamp(10.0, 14.0), color: AppColors.textLight)),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right, color: AppColors.textLight),
                      ],
                    ),
                  )),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  IconData _getIcon(String type) {
    if (type == 'course') return Icons.menu_book_rounded;
    if (type == 'project') return Icons.folder_rounded;
    if (type == 'quiz') return Icons.emoji_events_rounded;
    return Icons.star_rounded;
  }

  Color _getIconColor(String type) {
    if (type == 'course') return AppColors.primary;
    if (type == 'project') return AppColors.warning;
    return AppColors.gold;
  }
}

class _StatCol extends StatelessWidget {
  final String val, label;
  const _StatCol({required this.val, required this.label});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(val, style: TextStyle(fontSize: context.sp(20).clamp(18.0, 26.0), fontWeight: FontWeight.bold, color: AppColors.textDark)),
        Text(label, style: TextStyle(fontSize: context.sp(12).clamp(10.0, 14.0), color: AppColors.textMedium)),
      ],
    );
  }
}