import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../../shared/widgets/custom_tab_bar.dart';
import '../../shared/widgets/progress_indicator_bar.dart';
import '../providers/profile_provider.dart';

class ProfileStatsScreen extends StatefulWidget {
  const ProfileStatsScreen({super.key});

  @override
  State<ProfileStatsScreen> createState() => _ProfileStatsScreenState();
}

class _ProfileStatsScreenState extends State<ProfileStatsScreen> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProfileProvider>();
    final profile = provider.profile;
    if (profile == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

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
                children: [
                  const AppBackHeader(title: 'My Progress'),
                  SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
                  CustomTabBar(
                    tabs: const ['Overview', 'Detailed'],
                    selectedIndex: _tabIndex,
                    onTabChanged: (i) => setState(() => _tabIndex = i),
                  ),
                  SizedBox(height: context.hp(3).clamp(20.0, 32.0)),
                  if (_tabIndex == 0)
                    _buildOverview(context, profile)
                  else
                    _buildDetailedBreakdown(context),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOverview(BuildContext context, dynamic profile) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: context.wp(40).clamp(140.0, 180.0),
              height: context.wp(40).clamp(140.0, 180.0),
              child: CircularProgressIndicator(
                value: profile.overallProgress,
                strokeWidth: 12,
                backgroundColor: AppColors.border,
                valueColor: const AlwaysStoppedAnimation(AppColors.primary),
              ),
            ),
            Text(
              '${(profile.overallProgress * 100).toInt()}%',
              style: TextStyle(
                fontSize: context.sp(26).clamp(20.0, 32.0),
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
                fontFamily: 'Poppins',
              ),
            ),
          ],
        ),
        SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
        Text(
          'Overall Progress',
          style: TextStyle(
            fontSize: context.sp(14).clamp(12.0, 16.0),
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
            fontFamily: 'Poppins',
          ),
        ),
        SizedBox(height: context.hp(4).clamp(24.0, 40.0)),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _StatItem(val: '${profile.totalCourses}', label: 'Courses Enrolled'),
            _StatItem(val: '${profile.completedCourses}', label: 'Completed'),
            _StatItem(val: '${profile.inProgressCourses}', label: 'In Progress'),
          ],
        ),
        SizedBox(height: context.hp(4).clamp(24.0, 40.0)),
        _InfoCard(
          icon: Icons.local_fire_department,
          color: Colors.orange,
          title: 'Learning Streak',
          value: '${profile.learningStreakDays} Days',
          context: context,
        ),
        SizedBox(height: context.hp(1.5).clamp(8.0, 12.0)),
        _InfoCard(
          icon: Icons.access_time_filled,
          color: AppColors.primary,
          title: 'Total Study Time',
          value: profile.totalStudyTime,
          context: context,
        ),
        SizedBox(height: context.hp(4).clamp(24.0, 40.0)),
        SizedBox(
          width: double.infinity,
          height: context.hp(6).clamp(46.0, 56.0),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () => setState(() => _tabIndex = 1),
            child: Text(
              'View Detailed Progress',
              style: TextStyle(
                fontSize: context.sp(14).clamp(12.0, 18.0),
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDetailedBreakdown(BuildContext context) {
    final List<Map<String, dynamic>> detailedData = [
      {
        'course': 'Flutter App Development',
        'progress': 0.85,
        'modules': '12/14 Modules',
        'time': '14h 20m',
        'quizAvg': '92%',
      },
      {
        'course': 'UI/UX Design Masterclass',
        'progress': 0.60,
        'modules': '6/10 Modules',
        'time': '8h 10m',
        'quizAvg': '88%',
      },
      {
        'course': 'Web Development Essentials',
        'progress': 1.0,
        'modules': '8/8 Modules',
        'time': '12h 00m',
        'quizAvg': '95%',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Course Performance',
          style: TextStyle(
            fontSize: context.sp(16).clamp(14.0, 20.0),
            fontWeight: FontWeight.bold,
            fontFamily: 'Poppins',
            color: AppColors.textDark,
          ),
        ),
        SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),
        ...detailedData.map((data) => Container(
              margin: EdgeInsets.only(bottom: context.hp(1.5).clamp(10.0, 16.0)),
              padding: EdgeInsets.all(context.wp(4).clamp(14.0, 20.0)),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          data['course'],
                          style: TextStyle(
                            fontSize: context.sp(14).clamp(12.0, 16.0),
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Poppins',
                            color: AppColors.textDark,
                          ),
                        ),
                      ),
                      Text(
                        '${(data['progress'] * 100).toInt()}%',
                        style: TextStyle(
                          fontSize: context.sp(13).clamp(11.0, 15.0),
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
                  ProgressIndicatorBar(
                    progress: data['progress'],
                    activeColor: data['progress'] == 1.0 ? AppColors.success : AppColors.primary,
                  ),
                  SizedBox(height: context.hp(1.5).clamp(8.0, 12.0)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _DetailBadge(icon: Icons.menu_book, text: data['modules']),
                      _DetailBadge(icon: Icons.timer_outlined, text: data['time']),
                      _DetailBadge(icon: Icons.quiz_outlined, text: 'Quiz Avg: ${data['quizAvg']}'),
                    ],
                  ),
                ],
              ),
            )),
      ],
    );
  }
}

class _DetailBadge extends StatelessWidget {
  final IconData icon;
  final String text;

  const _DetailBadge({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: AppColors.textLight),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            fontSize: context.sp(11).clamp(9.0, 13.0),
            color: AppColors.textMedium,
            fontFamily: 'Inter',
          ),
        ),
      ],
    );
  }
}

class _StatItem extends StatelessWidget {
  final String val, label;
  const _StatItem({required this.val, required this.label});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          val,
          style: TextStyle(
            fontSize: context.sp(22).clamp(18.0, 26.0),
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: context.sp(11).clamp(9.0, 13.0),
            color: AppColors.textMedium,
          ),
        ),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title, value;
  final BuildContext context;
  const _InfoCard({
    required this.icon,
    required this.color,
    required this.title,
    required this.value,
    required this.context,
  });
  @override
  Widget build(BuildContext buildContext) {
    return Container(
      padding: EdgeInsets.all(context.wp(4).clamp(14.0, 20.0)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 28),
          SizedBox(width: context.wp(3).clamp(10.0, 16.0)),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: context.sp(14).clamp(12.0, 16.0),
                color: AppColors.textMedium,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: context.sp(16).clamp(14.0, 18.0),
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
        ],
      ),
    );
  }
}