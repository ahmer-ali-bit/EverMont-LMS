import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../providers/internship_provider.dart';

class MentorFeedbackScreen extends StatelessWidget {
  const MentorFeedbackScreen({super.key});

  String _formatDate(DateTime d) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${d.day} ${months[d.month - 1]}';
  }

  void _showAddFeedbackSheet(
    BuildContext context,
    InternshipProvider provider,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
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
            MediaQuery.of(ctx).viewInsets.bottom +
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
                'Send Message to Mentor',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                  fontSize: context.sp(16).clamp(14.0, 18.0),
                  color: AppColors.textDark,
                ),
              ),
              SizedBox(height: context.hp(1.5).clamp(10.0, 16.0)),
              TextField(
                controller: provider.feedbackController,
                maxLines: 4,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: context.sp(13).clamp(12.0, 15.0),
                  color: AppColors.textDark,
                ),
                decoration: InputDecoration(
                  hintText: 'Write your message or question...',
                  hintStyle: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: context.sp(13).clamp(12.0, 15.0),
                    color: AppColors.textLight,
                  ),
                  fillColor: AppColors.background,
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                ),
              ),
              SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
              SizedBox(
                width: double.infinity,
                height: context.hp(5.5).clamp(44.0, 52.0),
                child: ElevatedButton(
                  onPressed: () {
                    provider.addFeedback();
                    Navigator.pop(ctx);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Message sent to mentor!'),
                        backgroundColor: AppColors.success,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.textInverse,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Send Message',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      fontSize: context.sp(13).clamp(12.0, 15.0),
                    ),
                  ),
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
    final provider = context.watch<InternshipProvider>();
    final mentor = provider.internship?.mentor;
    final feedbackList = provider.internship?.feedbackHistory ?? [];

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
                  const AppBackHeader(title: 'Mentor Feedback'),
                  SizedBox(height: context.hp(2).clamp(12.0, 20.0)),

                  // Mentor Card
                  if (mentor != null)
                    Container(
                      padding: EdgeInsets.all(context.wp(4).clamp(12.0, 18.0)),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(
                          context.wp(3).clamp(10.0, 14.0),
                        ),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: context.wp(6.5).clamp(22.0, 28.0),
                            backgroundColor:
                                AppColors.primary.withValues(alpha: 0.15),
                            child: Text(
                              mentor.name.isNotEmpty
                                  ? mentor.name[0].toUpperCase()
                                  : 'M',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w700,
                                fontSize: context.sp(16).clamp(14.0, 20.0),
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                          SizedBox(width: context.wp(3.5).clamp(10.0, 16.0)),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  mentor.name,
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w600,
                                    fontSize: context.sp(14).clamp(13.0, 17.0),
                                    color: AppColors.textDark,
                                  ),
                                ),
                                Text(
                                  mentor.title,
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: context.sp(12).clamp(10.0, 14.0),
                                    color: AppColors.textMedium,
                                  ),
                                ),
                                SizedBox(
                                  height: context.hp(0.3).clamp(2.0, 4.0),
                                ),
                                Row(
                                  children: [
                                    ...List.generate(
                                      5,
                                      (i) => Icon(
                                        i < mentor.rating.floor()
                                            ? Icons.star_rounded
                                            : Icons.star_border_rounded,
                                        color: AppColors.gold,
                                        size: context.wp(4).clamp(14.0, 18.0),
                                      ),
                                    ),
                                    SizedBox(
                                      width: context.wp(1.5).clamp(4.0, 8.0),
                                    ),
                                    Text(
                                      '${mentor.rating} (${mentor.reviewCount} reviews)',
                                      style: TextStyle(
                                        fontFamily: 'Inter',
                                        fontSize:
                                            context.sp(10).clamp(9.0, 12.0),
                                        color: AppColors.textLight,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),

                  Text(
                    'Feedback History',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      fontSize: context.sp(14).clamp(13.0, 17.0),
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(1).clamp(6.0, 10.0)),

                  if (feedbackList.isEmpty)
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: context.hp(3).clamp(18.0, 30.0),
                      ),
                      child: Center(
                        child: Text(
                          'No feedback yet',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: context.sp(13),
                            color: AppColors.textLight,
                          ),
                        ),
                      ),
                    )
                  else
                    ...feedbackList.map(
                      (fb) => Container(
                        margin: EdgeInsets.only(
                          bottom: context.hp(1.2).clamp(8.0, 12.0),
                        ),
                        padding: EdgeInsets.all(
                          context.wp(3.5).clamp(12.0, 16.0),
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(
                            context.wp(2.5).clamp(8.0, 12.0),
                          ),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 8,
                                      height: 8,
                                      decoration: BoxDecoration(
                                        color: fb.isPositive
                                            ? AppColors.success
                                            : AppColors.error,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    SizedBox(
                                      width: context.wp(2).clamp(6.0, 10.0),
                                    ),
                                    Text(
                                      fb.category,
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.w600,
                                        fontSize:
                                            context.sp(12).clamp(11.0, 14.0),
                                        color: AppColors.textDark,
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  _formatDate(fb.date),
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: context.sp(11).clamp(10.0, 13.0),
                                    color: AppColors.textLight,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: context.hp(0.8).clamp(6.0, 10.0)),
                            Text(
                              fb.message,
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: context.sp(12).clamp(11.0, 14.0),
                                height: 1.4,
                                color: AppColors.textMedium,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),

                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(46.0, 56.0),
                    child: ElevatedButton(
                      onPressed: () =>
                          _showAddFeedbackSheet(context, provider),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.textInverse,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            context.wp(2.5).clamp(8.0, 12.0),
                          ),
                        ),
                      ),
                      child: Text(
                        'Add Feedback / Message',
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