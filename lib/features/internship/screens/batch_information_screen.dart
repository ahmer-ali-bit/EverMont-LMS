import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../models/internship_models.dart';
import '../providers/internship_provider.dart';

class BatchInformationScreen extends StatelessWidget {
  const BatchInformationScreen({super.key});

  String _formatDate(DateTime d) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${d.day} ${months[d.month - 1]} ${d.year}';
  }

  String _initials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }

  void _showMembersSheet(BuildContext context, List<BatchMember> members) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            context.wp(5).clamp(16.0, 24.0),
            context.hp(2).clamp(12.0, 20.0),
            context.wp(5).clamp(16.0, 24.0),
            context.hp(3).clamp(20.0, 32.0),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              SizedBox(height: context.hp(1.5).clamp(10.0, 16.0)),
              Text(
                'Batch Members (${members.length})',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                  fontSize: context.sp(16).clamp(14.0, 18.0),
                  color: AppColors.textDark,
                ),
              ),
              SizedBox(height: context.hp(1.5).clamp(10.0, 16.0)),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: members.length,
                  separatorBuilder: (_, __) =>
                      const Divider(color: AppColors.border, height: 1),
                  itemBuilder: (ctx, i) {
                    final m = members[i];
                    return ListTile(
                      tileColor: AppColors.surface,
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(
                        backgroundColor:
                            AppColors.primary.withValues(alpha: 0.12),
                        child: Text(
                          _initials(m.name),
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                            fontSize: context.sp(12),
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      title: Text(
                        m.name,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w500,
                          fontSize: context.sp(14).clamp(13.0, 16.0),
                          color: AppColors.textDark,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final internship = context.watch<InternshipProvider>().internship;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: internship == null
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              )
            : SingleChildScrollView(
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
                        const AppBackHeader(title: 'Batch Information'),
                        SizedBox(height: context.hp(2).clamp(12.0, 20.0)),

                        Text(
                          internship.batchNumber,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w700,
                            fontSize: context.sp(20).clamp(18.0, 24.0),
                            color: AppColors.textDark,
                          ),
                        ),
                        SizedBox(height: context.hp(0.4).clamp(3.0, 6.0)),
                        Text(
                          internship.title,
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: context.sp(14).clamp(13.0, 16.0),
                            color: AppColors.textMedium,
                          ),
                        ),
                        SizedBox(height: context.hp(0.4).clamp(3.0, 6.0)),
                        Text(
                          '${internship.duration} • ${_formatDate(internship.startDate)} - ${_formatDate(internship.endDate)}',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: context.sp(12).clamp(11.0, 14.0),
                            color: AppColors.textLight,
                          ),
                        ),
                        SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),

                        // Members preview
                        Text(
                          'Batch Members (${internship.batchMembers.length})',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                            fontSize: context.sp(14).clamp(13.0, 17.0),
                            color: AppColors.textDark,
                          ),
                        ),
                        SizedBox(height: context.hp(1.2).clamp(8.0, 14.0)),
                        SizedBox(
                          height: context.wp(12).clamp(44.0, 52.0),
                          child: Stack(
                            children: [
                              for (int i = 0;
                                  i < internship.batchMembers.length && i < 5;
                                  i++)
                                Positioned(
                                  left: i * context.wp(7).clamp(24.0, 30.0),
                                  child: CircleAvatar(
                                    radius: context.wp(5.5).clamp(18.0, 22.0),
                                    backgroundColor: AppColors.primary,
                                    child: CircleAvatar(
                                      radius:
                                          context.wp(5.2).clamp(16.5, 20.5),
                                      backgroundColor: AppColors.surface,
                                      child: Text(
                                        _initials(internship.batchMembers[i].name),
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontWeight: FontWeight.w600,
                                          fontSize: context.sp(10).clamp(9.0, 12.0),
                                          color: AppColors.primary,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              if (internship.batchMembers.length > 5)
                                Positioned(
                                  left: 5 * context.wp(7).clamp(24.0, 30.0),
                                  child: CircleAvatar(
                                    radius: context.wp(5.5).clamp(18.0, 22.0),
                                    backgroundColor: AppColors.primary,
                                    child: Text(
                                      '+${internship.batchMembers.length - 5}',
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.w600,
                                        fontSize: context.sp(11).clamp(10.0, 13.0),
                                        color: AppColors.textInverse,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),

                        // Schedule
                        Text(
                          'Batch Schedule',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                            fontSize: context.sp(14).clamp(13.0, 17.0),
                            color: AppColors.textDark,
                          ),
                        ),
                        SizedBox(height: context.hp(1).clamp(8.0, 12.0)),
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(
                              context.wp(3).clamp(10.0, 14.0),
                            ),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Column(
                            children: List.generate(internship.schedule.length, (i) {
                              final item = internship.schedule[i];
                              final isLast = i == internship.schedule.length - 1;
                              return Column(
                                children: [
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: context.wp(4).clamp(12.0, 16.0),
                                      vertical: context.hp(1.4).clamp(10.0, 14.0),
                                    ),
                                    child: Row(
                                      children: [
                                        SizedBox(
                                          width: context.wp(22).clamp(80.0, 100.0),
                                          child: Text(
                                            item.weeks,
                                            style: TextStyle(
                                              fontFamily: 'Poppins',
                                              fontWeight: FontWeight.w600,
                                              fontSize:
                                                  context.sp(12).clamp(11.0, 14.0),
                                              color: AppColors.primary,
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Text(
                                            item.topic,
                                            style: TextStyle(
                                              fontFamily: 'Inter',
                                              fontSize:
                                                  context.sp(13).clamp(12.0, 15.0),
                                              color: AppColors.textDark,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  if (!isLast)
                                    const Divider(height: 1, color: AppColors.border),
                                ],
                              );
                            }),
                          ),
                        ),
                        SizedBox(height: context.hp(3).clamp(18.0, 28.0)),

                        SizedBox(
                          width: double.infinity,
                          height: context.hp(6).clamp(46.0, 56.0),
                          child: OutlinedButton(
                            onPressed: () => _showMembersSheet(
                              context,
                              internship.batchMembers,
                            ),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: AppColors.primary),
                              foregroundColor: AppColors.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  context.wp(2.5).clamp(8.0, 12.0),
                                ),
                              ),
                            ),
                            child: Text(
                              'View Batch Members',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600,
                                fontSize: context.sp(14).clamp(13.0, 16.0),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
                      ],
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}