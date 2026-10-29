import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../providers/certificates_provider.dart';

class CertificateDetailScreen extends StatelessWidget {
  final String certificateId;
  const CertificateDetailScreen({super.key, required this.certificateId});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CertificatesProvider>();
    final cert = provider.selectedCertificate;

    if (cert == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: Colors.white,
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
                children: [
                  const AppBackHeader(title: ''),
                  SizedBox(height: context.hp(2).clamp(10.0, 18.0)),
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(context.wp(6).clamp(20.0, 32.0)),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppColors.primary.withValues(alpha: 0.05),
                            Colors.white,
                            AppColors.primary.withValues(alpha: 0.03),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(
                            context.wp(4).clamp(14.0, 20.0)),
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.2),
                          width: 2,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'EVERMONT GLOBAL TECHNOLOGIES',
                            style: TextStyle(
                              fontSize: context.sp(10).clamp(8.0, 13.0),
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Inter',
                              color: AppColors.primary,
                              letterSpacing: 1.5,
                            ),
                          ),
                          SizedBox(height: context.hp(2).clamp(10.0, 18.0)),
                          Text(
                            'Certificate of Completion',
                            style: TextStyle(
                              fontSize: context.sp(20).clamp(16.0, 26.0),
                              fontWeight: FontWeight.w700,
                              fontFamily: 'Poppins',
                              color: AppColors.textDark,
                            ),
                          ),
                          SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
                          Text(
                            'This is to certify that',
                            style: TextStyle(
                              fontSize: context.sp(12).clamp(10.0, 15.0),
                              fontFamily: 'Inter',
                              color: AppColors.textMedium,
                            ),
                          ),
                          SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),
                          Text(
                            cert.studentName ?? 'Student',
                            style: TextStyle(
                              fontSize: context.sp(22).clamp(18.0, 28.0),
                              fontWeight: FontWeight.w700,
                              fontFamily: 'Poppins',
                              color: AppColors.primary,
                            ),
                          ),
                          SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
                          Text(
                            'has successfully completed',
                            style: TextStyle(
                              fontSize: context.sp(12).clamp(10.0, 15.0),
                              fontFamily: 'Inter',
                              color: AppColors.textMedium,
                            ),
                          ),
                          SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
                          Text(
                            cert.courseTitle,
                            style: TextStyle(
                              fontSize: context.sp(16).clamp(14.0, 22.0),
                              fontWeight: FontWeight.w700,
                              fontFamily: 'Poppins',
                              color: AppColors.textDark,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: context.hp(3).clamp(16.0, 28.0)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Column(
                                children: [
                                  Text(
                                    'Duration',
                                    style: TextStyle(
                                      fontSize: context.sp(10).clamp(8.0, 13.0),
                                      fontFamily: 'Inter',
                                      color: AppColors.textLight,
                                    ),
                                  ),
                                  Text(
                                    cert.duration ?? '-',
                                    style: TextStyle(
                                      fontSize:
                                          context.sp(12).clamp(10.0, 15.0),
                                      fontWeight: FontWeight.w600,
                                      fontFamily: 'Inter',
                                      color: AppColors.textDark,
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  Text(
                                    'Date',
                                    style: TextStyle(
                                      fontSize: context.sp(10).clamp(8.0, 13.0),
                                      fontFamily: 'Inter',
                                      color: AppColors.textLight,
                                    ),
                                  ),
                                  Text(
                                    cert.issueDate != null
                                        ? '${cert.issueDate!.day} October ${cert.issueDate!.year}'
                                        : '-',
                                    style: TextStyle(
                                      fontSize:
                                          context.sp(12).clamp(10.0, 15.0),
                                      fontWeight: FontWeight.w600,
                                      fontFamily: 'Inter',
                                      color: AppColors.textDark,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),
                          Text(
                            'Certificate ID: ${cert.certificateId}',
                            style: TextStyle(
                              fontSize: context.sp(10).clamp(8.0, 13.0),
                              fontFamily: 'Inter',
                              color: AppColors.textLight,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: context.hp(2).clamp(10.0, 18.0)),
                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: context.hp(6).clamp(46.0, 56.0),
                          child: OutlinedButton(
                            onPressed: () {
                              // TODO(API): Download PDF
                            },
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: AppColors.primary),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    context.wp(3).clamp(10.0, 14.0)),
                              ),
                            ),
                            child: Text(
                              'Download PDF',
                              style: TextStyle(
                                fontSize: context.sp(13).clamp(11.0, 16.0),
                                fontWeight: FontWeight.w600,
                                fontFamily: 'Poppins',
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: context.wp(3).clamp(8.0, 14.0)),
                      Expanded(
                        child: SizedBox(
                          height: context.hp(6).clamp(46.0, 56.0),
                          child: ElevatedButton(
                            onPressed: () {
                              // TODO(API): Share certificate
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    context.wp(3).clamp(10.0, 14.0)),
                              ),
                            ),
                            child: Text(
                              'Share',
                              style: TextStyle(
                                fontSize: context.sp(13).clamp(11.0, 16.0),
                                fontWeight: FontWeight.w600,
                                fontFamily: 'Poppins',
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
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
