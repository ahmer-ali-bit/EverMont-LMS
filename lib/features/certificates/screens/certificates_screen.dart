import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../../shared/widgets/custom_tab_bar.dart';
import '../models/certificate_models.dart';
import '../providers/certificates_provider.dart';

class CertificatesScreen extends StatefulWidget {
  const CertificatesScreen({super.key});
  @override
  State<CertificatesScreen> createState() => _CertificatesScreenState();
}

class _CertificatesScreenState extends State<CertificatesScreen> {
  int _tabIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CertificatesProvider>().loadCertificates();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CertificatesProvider>();
    final filtered = provider.certificates.where((c) => _tabIndex == 0 ? c.status == CertificateStatus.completed : c.status == CertificateStatus.inProgress).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: provider.isLoading
            ? const Center(child: CircularProgressIndicator())
            : Padding(
                padding: EdgeInsets.symmetric(horizontal: context.wp(5).clamp(16.0, 24.0), vertical: context.hp(1).clamp(8.0, 16.0)),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 460),
                    child: Column(
                      children: [
                        const AppBackHeader(title: 'My Certificates'),
                        SizedBox(height: context.hp(2).clamp(10.0, 18.0)),
                        CustomTabBar(tabs: const ['Earned', 'Available'], selectedIndex: _tabIndex, onTabChanged: (i) => setState(() => _tabIndex = i)),
                        SizedBox(height: context.hp(2).clamp(10.0, 18.0)),
                        Expanded(
                          child: filtered.isEmpty 
                            ? Center(child: Text(_tabIndex == 0 ? 'No certificates earned yet.' : 'No certificates available.'))
                            : ListView.builder(
                                itemCount: filtered.length,
                                itemBuilder: (ctx, index) => _CertificateItem(certificate: filtered[index]),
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

class _CertificateItem extends StatelessWidget {
  final Certificate certificate;
  const _CertificateItem({required this.certificate});

  @override
  Widget build(BuildContext context) {
    final isCompleted = certificate.status == CertificateStatus.completed;

    return Container(
      margin: EdgeInsets.only(bottom: context.hp(1.5).clamp(8.0, 14.0)),
      padding: EdgeInsets.all(context.wp(4).clamp(14.0, 20.0)),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
      child: Column(
        children: [
          Row(
            children: [
              Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: (isCompleted ? AppColors.primary : Colors.grey).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)), child: Icon(Icons.workspace_premium, color: isCompleted ? AppColors.primary : Colors.grey)),
              SizedBox(width: context.wp(3).clamp(10.0, 14.0)),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(certificate.courseTitle, style: TextStyle(fontSize: context.sp(14).clamp(12.0, 16.0), fontWeight: FontWeight.bold, color: isCompleted ? AppColors.textDark : AppColors.textMedium)),
                const SizedBox(height: 4),
                if (isCompleted) Text('Completed on ${certificate.issueDate?.day}/${certificate.issueDate?.month}/${certificate.issueDate?.year}', style: TextStyle(fontSize: context.sp(12).clamp(10.0, 14.0), color: AppColors.textLight))
                else Text('Complete the course to earn this certificate.', style: TextStyle(fontSize: context.sp(12).clamp(10.0, 14.0), color: AppColors.warning)),
              ])),
            ],
          ),
          if (isCompleted) ...[
            SizedBox(height: context.hp(1.5).clamp(10.0, 16.0)),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                onPressed: () {
                  context.read<CertificatesProvider>().selectCertificate(certificate.id);
                  context.push('/certificates/${certificate.id}');
                },
                child: const Text('Download', style: TextStyle(color: Colors.white)),
              ),
            ),
          ]
        ],
      ),
    );
  }
}