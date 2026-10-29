import 'package:evermont_lms/core/constants/app_colors.dart';
import 'package:evermont_lms/core/utils/responsive_helper.dart';
import 'package:evermont_lms/features/courses/providers/courses_provider.dart';
import 'package:evermont_lms/features/courses/widgets/rating_breakdown_bar.dart';
import 'package:evermont_lms/features/courses/widgets/review_card.dart';
import 'package:evermont_lms/features/shared/widgets/app_back_header.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CourseReviewsScreen extends StatefulWidget {
  final String courseId;
  const CourseReviewsScreen({super.key, required this.courseId});

  @override
  State<CourseReviewsScreen> createState() => _CourseReviewsScreenState();
}

class _CourseReviewsScreenState extends State<CourseReviewsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final provider = context.read<CoursesProvider>();
      if (provider.courses.isEmpty) {
        await provider.loadCourses();
      }
      provider.selectCourse(widget.courseId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CoursesProvider>();
    final course = provider.selectedCourse;

    if (course == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }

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
                  // ── Header ──
                  const AppBackHeader(title: 'Course Reviews'),
                  SizedBox(height: context.hp(2).clamp(10.0, 18.0)),

                  // ── Scrollable Content ──
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ── Rating Summary Card ──
                          Container(
                            width: double.infinity,
                            padding:
                                EdgeInsets.all(context.wp(4).clamp(14.0, 20.0)),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(
                                  context.wp(3).clamp(10.0, 16.0)),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Big Rating Number + Stars
                                Column(
                                  children: [
                                    Text(
                                      '${course.rating}',
                                      style: TextStyle(
                                        fontSize:
                                            context.sp(36).clamp(28.0, 44.0),
                                        fontWeight: FontWeight.w700,
                                        fontFamily: 'Poppins',
                                        color: AppColors.textDark,
                                      ),
                                    ),
                                    SizedBox(
                                        height:
                                            context.hp(0.3).clamp(2.0, 4.0)),
                                    // 5 golden stars
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: List.generate(5, (i) {
                                        return Icon(
                                          i < course.rating.round()
                                              ? Icons.star_rounded
                                              : Icons.star_border_rounded,
                                          color: AppColors.gold,
                                          size:
                                              context.wp(4.5).clamp(16.0, 22.0),
                                        );
                                      }),
                                    ),
                                    SizedBox(
                                        height:
                                            context.hp(0.5).clamp(2.0, 6.0)),
                                    Text(
                                      '${course.reviewCount} reviews',
                                      style: TextStyle(
                                        fontSize:
                                            context.sp(11).clamp(9.0, 13.0),
                                        fontFamily: 'Inter',
                                        color: AppColors.textLight,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                    width: context.wp(5).clamp(16.0, 24.0)),

                                // Breakdown Bars
                                Expanded(
                                  child: RatingBreakdownBar(
                                    breakdown: course.ratingBreakdown,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: context.hp(2).clamp(10.0, 18.0)),

                          // ── Write a Review Button ──
                          SizedBox(
                            width: double.infinity,
                            height: context.hp(5.5).clamp(42.0, 52.0),
                            child: OutlinedButton.icon(
                              onPressed: () {
                                _showWriteReviewSheet(context, provider);
                              },
                              icon: Icon(
                                Icons.edit_rounded,
                                color: AppColors.primary,
                                size: context.wp(4.5).clamp(16.0, 20.0),
                              ),
                              label: Text(
                                'Write a Review',
                                style: TextStyle(
                                  fontSize: context.sp(13).clamp(11.0, 16.0),
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Poppins',
                                  color: AppColors.primary,
                                ),
                              ),
                              style: OutlinedButton.styleFrom(
                                side:
                                    const BorderSide(color: AppColors.primary),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                      context.wp(3).clamp(10.0, 14.0)),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: context.hp(2).clamp(10.0, 18.0)),

                          // ── Reviews List ──
                          Text(
                            'All Reviews',
                            style: TextStyle(
                              fontSize: context.sp(15).clamp(13.0, 19.0),
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Poppins',
                              color: AppColors.textDark,
                            ),
                          ),
                          SizedBox(height: context.hp(1).clamp(6.0, 10.0)),

                          ...course.reviews.map((review) {
                            return ReviewCard(review: review);
                          }),

                          if (course.reviews.isEmpty)
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: context.hp(4).clamp(20.0, 36.0)),
                              child: Center(
                                child: Text(
                                  'No reviews yet. Be the first!',
                                  style: TextStyle(
                                    fontSize: context.sp(13).clamp(11.0, 16.0),
                                    fontFamily: 'Inter',
                                    color: AppColors.textLight,
                                  ),
                                ),
                              ),
                            ),

                          SizedBox(height: context.hp(3).clamp(16.0, 28.0)),
                        ],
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

  void _showWriteReviewSheet(BuildContext context, CoursesProvider provider) {
    int selectedRating = 5;
    final commentController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            final maxSheetHeight = MediaQuery.of(ctx).size.height * 0.65;
            final keyboardHeight = MediaQuery.of(ctx).viewInsets.bottom;

            return AnimatedPadding(
              duration: const Duration(milliseconds: 200),
              padding: EdgeInsets.only(bottom: keyboardHeight),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: maxSheetHeight + keyboardHeight,
                  maxWidth: 500,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(context.wp(5).clamp(16.0, 24.0)),
                      topRight:
                          Radius.circular(context.wp(5).clamp(16.0, 24.0)),
                    ),
                  ),
                  child: SingleChildScrollView(
                    padding: EdgeInsets.only(
                      left: context.wp(5).clamp(16.0, 24.0),
                      right: context.wp(5).clamp(16.0, 24.0),
                      top: context.hp(1.5).clamp(10.0, 16.0),
                      bottom: context.hp(2).clamp(12.0, 20.0),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Handle bar
                        Center(
                          child: Container(
                            width: context.wp(10).clamp(36.0, 48.0),
                            height: 4,
                            decoration: BoxDecoration(
                              color: AppColors.border,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                        SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),

                        // Header Row with Close
                        Row(
                          children: [
                            Text(
                              'Write a Review',
                              style: TextStyle(
                                fontSize: context.sp(17).clamp(15.0, 21.0),
                                fontWeight: FontWeight.w700,
                                fontFamily: 'Poppins',
                                color: AppColors.textDark,
                              ),
                            ),
                            const Spacer(),
                            GestureDetector(
                              onTap: () => Navigator.pop(ctx),
                              child: Container(
                                padding: EdgeInsets.all(
                                    context.wp(1.5).clamp(4.0, 8.0)),
                                decoration: const BoxDecoration(
                                  color: AppColors.background,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.close_rounded,
                                  size: context.wp(4.5).clamp(16.0, 20.0),
                                  color: AppColors.textMedium,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),

                        // Star Selector
                        Text(
                          'Your Rating',
                          style: TextStyle(
                            fontSize: context.sp(12.5).clamp(10.0, 15.0),
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Inter',
                            color: AppColors.textMedium,
                          ),
                        ),
                        SizedBox(height: context.hp(0.8).clamp(4.0, 8.0)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(5, (i) {
                            final starValue = i + 1;
                            return GestureDetector(
                              onTap: () {
                                setSheetState(() {
                                  selectedRating = starValue;
                                });
                              },
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: context.wp(1).clamp(2.0, 5.0)),
                                child: Icon(
                                  starValue <= selectedRating
                                      ? Icons.star_rounded
                                      : Icons.star_border_rounded,
                                  color: AppColors.gold,
                                  size: context.wp(8).clamp(28.0, 40.0),
                                ),
                              ),
                            );
                          }),
                        ),
                        SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),

                        // Comment Field
                        Text(
                          'Your Comment',
                          style: TextStyle(
                            fontSize: context.sp(12.5).clamp(10.0, 15.0),
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Inter',
                            color: AppColors.textMedium,
                          ),
                        ),
                        SizedBox(height: context.hp(0.8).clamp(4.0, 8.0)),
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.background,
                            borderRadius: BorderRadius.circular(
                                context.wp(2.5).clamp(8.0, 12.0)),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: TextField(
                            controller: commentController,
                            maxLines: 3,
                            decoration: InputDecoration(
                              hintText:
                                  'Share your experience with this course...',
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.all(
                                  context.wp(3).clamp(10.0, 14.0)),
                              hintStyle: TextStyle(
                                fontSize: context.sp(12).clamp(10.0, 14.0),
                                fontFamily: 'Inter',
                                color: AppColors.textLight,
                              ),
                            ),
                            style: TextStyle(
                              fontSize: context.sp(12).clamp(10.0, 14.0),
                              fontFamily: 'Inter',
                              color: AppColors.textDark,
                            ),
                          ),
                        ),
                        SizedBox(height: context.hp(2).clamp(10.0, 18.0)),

                        // Submit Button
                        SizedBox(
                          width: double.infinity,
                          height: context.hp(5.5).clamp(44.0, 52.0),
                          child: ElevatedButton(
                            onPressed: () async {
                              final comment = commentController.text.trim();
                              if (comment.isEmpty) {
                                ScaffoldMessenger.of(ctx).showSnackBar(
                                  SnackBar(
                                    content:
                                        const Text('Please write a comment'),
                                    backgroundColor: AppColors.warning,
                                    behavior: SnackBarBehavior.floating,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                );
                                return;
                              }

                              Navigator.pop(ctx);

                              await provider.addReview(
                                widget.courseId,
                                selectedRating,
                                comment,
                              );

                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Row(
                                      children: [
                                        Icon(
                                          Icons.check_circle_rounded,
                                          color: Colors.white,
                                          size:
                                              context.wp(4.5).clamp(16.0, 20.0),
                                        ),
                                        SizedBox(
                                            width:
                                                context.wp(2).clamp(6.0, 10.0)),
                                        const Text('Review submitted!'),
                                      ],
                                    ),
                                    backgroundColor: AppColors.success,
                                    behavior: SnackBarBehavior.floating,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    context.wp(3).clamp(10.0, 14.0)),
                              ),
                            ),
                            child: Text(
                              'Submit Review',
                              style: TextStyle(
                                fontSize: context.sp(13.5).clamp(11.0, 17.0),
                                fontWeight: FontWeight.w600,
                                fontFamily: 'Poppins',
                                color: Colors.white,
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
          },
        );
      },
    );
  }
}
