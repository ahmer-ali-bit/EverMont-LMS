import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../models/project_models.dart';
import '../providers/projects_provider.dart';

class TeamMembersScreen extends StatelessWidget {
  final String projectId;
  const TeamMembersScreen({super.key, required this.projectId});

  void _showAddMemberSheet(BuildContext context, ProjectsProvider provider) {
    final nameCtrl = TextEditingController();
    final roleCtrl = TextEditingController(text: 'Developer'); // default
    final List<String> suggestedRoles = [
      'Developer',
      'UI/UX Designer',
      'QA Tester',
      'Project Manager',
      'Team Lead',
      'Backend Engineer',
      'Frontend Engineer',
      'ML Engineer',
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
                top: 24,
                left: 24,
                right: 24,
              ),
              decoration: const BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Handle bar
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
                    SizedBox(height: context.hp(2)),

                    Text(
                      'Add Team Member',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w700,
                        fontSize: context.sp(18).clamp(16.0, 22.0),
                        color: AppColors.textDark,
                      ),
                    ),
                    SizedBox(height: context.hp(0.5)),
                    Text(
                      'Enter name and role for the new member',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: context.sp(12).clamp(11.0, 14.0),
                        color: AppColors.textLight,
                      ),
                    ),
                    SizedBox(height: context.hp(2.5)),

                    // ── Full Name ──
                    Text(
                      'Full Name',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                        fontSize: context.sp(13).clamp(12.0, 15.0),
                        color: AppColors.textDark,
                      ),
                    ),
                    SizedBox(height: context.hp(0.8)),
                    TextField(
                      controller: nameCtrl,
                      textCapitalization: TextCapitalization.words,
                      decoration: InputDecoration(
                        hintText: 'e.g. Ali Hassan',
                        prefixIcon: const Icon(Icons.person_outline_rounded, color: AppColors.textLight),
                        filled: true,
                        fillColor: AppColors.background,
                        hintStyle: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: context.sp(13),
                          color: AppColors.textLight,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
                        ),
                      ),
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: context.sp(14),
                        color: AppColors.textDark,
                      ),
                    ),
                    SizedBox(height: context.hp(2)),

                    // ── Role (typeable + suggestions) ──
                    Text(
                      'Role',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                        fontSize: context.sp(13).clamp(12.0, 15.0),
                        color: AppColors.textDark,
                      ),
                    ),
                    SizedBox(height: context.hp(0.8)),
                    TextField(
                      controller: roleCtrl,
                      textCapitalization: TextCapitalization.words,
                      decoration: InputDecoration(
                        hintText: 'Type a custom role or pick below',
                        prefixIcon: const Icon(Icons.badge_outlined, color: AppColors.textLight),
                        filled: true,
                        fillColor: AppColors.background,
                        hintStyle: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: context.sp(13),
                          color: AppColors.textLight,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
                        ),
                      ),
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: context.sp(14),
                        color: AppColors.textDark,
                      ),
                      onChanged: (_) => setState(() {}), // rebuild chips highlight
                    ),
                    SizedBox(height: context.hp(1.2)),

                    // Suggested role chips
                    Text(
                      'Suggestions',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: context.sp(11).clamp(10.0, 13.0),
                        color: AppColors.textLight,
                      ),
                    ),
                    SizedBox(height: context.hp(0.8)),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: suggestedRoles.map((role) {
                        final isSelected =
                            roleCtrl.text.trim().toLowerCase() == role.toLowerCase();
                        return GestureDetector(
                          onTap: () {
                            roleCtrl.text = role;
                            roleCtrl.selection = TextSelection.fromPosition(
                              TextPosition(offset: role.length),
                            );
                            setState(() {});
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: context.wp(3).clamp(10.0, 14.0),
                              vertical: context.hp(0.8).clamp(5.0, 8.0),
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.background,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.primary
                                    : AppColors.border,
                              ),
                            ),
                            child: Text(
                              role,
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w500,
                                fontSize: context.sp(11).clamp(10.0, 13.0),
                                color: isSelected
                                    ? Colors.white
                                    : AppColors.textMedium,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    SizedBox(height: context.hp(3)),

                    // ── Add Button ──
                    SizedBox(
                      width: double.infinity,
                      height: context.hp(6).clamp(48.0, 56.0),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          final name = nameCtrl.text.trim();
                          final role = roleCtrl.text.trim();

                          if (name.isEmpty) {
                            ScaffoldMessenger.of(ctx).showSnackBar(
                              const SnackBar(
                                content: Text('Please enter a name'),
                                backgroundColor: AppColors.error,
                              ),
                            );
                            return;
                          }
                          if (role.isEmpty) {
                            ScaffoldMessenger.of(ctx).showSnackBar(
                              const SnackBar(
                                content: Text('Please enter a role'),
                                backgroundColor: AppColors.error,
                              ),
                            );
                            return;
                          }

                          provider.addNewMember(name, role);
                          Navigator.pop(ctx);
                          ScaffoldMessenger.of(ctx).showSnackBar(
                            SnackBar(
                              content: Text('$name added as $role'),
                              backgroundColor: AppColors.success,
                            ),
                          );
                        },
                        child: Text(
                          'Add to Project',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                            fontSize: context.sp(14).clamp(13.0, 16.0),
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProjectsProvider>();
    final members = provider.selectedProject?.teamMembers ?? [];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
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
                  const AppBackHeader(title: 'Team Members'),
                  SizedBox(height: context.hp(2.5)),

                  Expanded(
                    child: members.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.group_off_outlined,
                                  size: context.wp(18).clamp(60.0, 90.0),
                                  color: AppColors.textLight,
                                ),
                                SizedBox(height: context.hp(2)),
                                Text(
                                  'No team members yet',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w600,
                                    fontSize: context.sp(14),
                                    color: AppColors.textMedium,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            itemCount: members.length,
                            itemBuilder: (ctx, index) =>
                                _MemberCard(member: members[index]),
                          ),
                  ),
                  SizedBox(height: context.hp(1.5)),

                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(48.0, 56.0),
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                          color: AppColors.primary,
                          width: 1.5,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () => _showAddMemberSheet(context, provider),
                      icon: const Icon(
                        Icons.person_add_alt_1_rounded,
                        color: AppColors.primary,
                      ),
                      label: Text(
                        'Add Member',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600,
                          fontSize: context.sp(14).clamp(13.0, 16.0),
                          color: AppColors.primary,
                        ),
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

class _MemberCard extends StatelessWidget {
  final TeamMember member;
  const _MemberCard({required this.member});

  Color _badgeColor() {
    final r = member.role.toLowerCase();
    if (member.isLead || r.contains('lead') || r.contains('manager')) {
      return AppColors.warning;
    }
    if (r.contains('ui') || r.contains('design')) return Colors.purple;
    if (r.contains('qa') || r.contains('test')) return AppColors.error;
    if (r.contains('ml') || r.contains('data')) return Colors.indigo;
    return AppColors.teal;
  }

  @override
  Widget build(BuildContext context) {
    final badgeColor = _badgeColor();

    return Container(
      margin: EdgeInsets.only(bottom: context.hp(1.5).clamp(8.0, 14.0)),
      padding: EdgeInsets.all(context.wp(4).clamp(12.0, 18.0)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: context.wp(6).clamp(22.0, 28.0),
            backgroundColor: AppColors.primary.withValues(alpha: 0.12),
            child: Text(
              member.initials,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
                fontSize: context.sp(14).clamp(12.0, 16.0),
                color: AppColors.primary,
              ),
            ),
          ),
          SizedBox(width: context.wp(3.5)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  member.name,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    fontSize: context.sp(14).clamp(13.0, 17.0),
                    color: AppColors.textDark,
                  ),
                ),
                SizedBox(height: context.hp(0.3)),
                Text(
                  'Student',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: context.sp(11).clamp(10.0, 13.0),
                    color: AppColors.textLight,
                  ),
                ),
              ],
            ),
          ),
          Flexible(
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: context.wp(3).clamp(10.0, 14.0),
                vertical: context.hp(0.6).clamp(4.0, 7.0),
              ),
              decoration: BoxDecoration(
                color: badgeColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                member.role,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w600,
                  fontSize: context.sp(10).clamp(9.0, 12.0),
                  color: badgeColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}