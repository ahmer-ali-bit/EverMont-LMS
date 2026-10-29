import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  Future<void> _launchEmail() async {
    final Uri emailLaunchUri = Uri(scheme: 'mailto', path: 'support@evermont.com');
    if (await canLaunchUrl(emailLaunchUri)) {
      await launchUrl(emailLaunchUri);
    }
  }

  void _showReportDialog(BuildContext context) {
    final categoryCtrl = TextEditingController(text: 'Bug Report');
    final descCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
        child: Container(
          padding: EdgeInsets.all(context.wp(5).clamp(16.0, 24.0)),
          decoration: const BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Report a Problem',
                style: TextStyle(
                  fontSize: context.sp(18).clamp(16.0, 22.0),
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Poppins',
                  color: AppColors.textDark,
                ),
              ),
              SizedBox(height: context.hp(2).clamp(10.0, 16.0)),
              DropdownButtonFormField<String>(
                initialValue: categoryCtrl.text,
                items: const [
                  DropdownMenuItem(value: 'Bug Report', child: Text('Bug Report')),
                  DropdownMenuItem(value: 'Video Playback Issue', child: Text('Video Playback Issue')),
                  DropdownMenuItem(value: 'Account Problem', child: Text('Account Problem')),
                  DropdownMenuItem(value: 'Other', child: Text('Other')),
                ],
                onChanged: (v) => categoryCtrl.text = v!,
                decoration: InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              SizedBox(height: context.hp(1.5).clamp(10.0, 16.0)),
              TextFormField(
                controller: descCtrl,
                maxLines: 4,
                decoration: InputDecoration(
                  labelText: 'Describe the issue...',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              SizedBox(height: context.hp(2.5).clamp(14.0, 20.0)),
              SizedBox(
                width: double.infinity,
                height: context.hp(5.5).clamp(44.0, 52.0),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    Navigator.pop(ctx);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Support ticket submitted successfully!')),
                    );
                  },
                  child: const Text('Submit Ticket', style: TextStyle(color: Colors.white, fontFamily: 'Poppins')),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
                  const AppBackHeader(title: 'Help & Support'),
                  SizedBox(height: context.hp(3).clamp(16.0, 28.0)),
                  Text(
                    'Need Help?',
                    style: TextStyle(
                      fontSize: context.sp(18).clamp(16.0, 24.0),
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  Text(
                    "We're here for you. Get quick support for any issue.",
                    style: TextStyle(
                      fontSize: context.sp(13).clamp(11.0, 16.0),
                      fontFamily: 'Inter',
                      color: AppColors.textMedium,
                    ),
                  ),
                  SizedBox(height: context.hp(3).clamp(16.0, 28.0)),
                  _SupportItem(
                    icon: Icons.help_outline,
                    title: 'FAQs',
                    subtitle: 'Find answers to common questions',
                    onTap: () {},
                  ),
                  _SupportItem(
                    icon: Icons.chat_bubble_outline,
                    title: 'Contact Support',
                    subtitle: 'Chat with our team',
                    onTap: () {},
                  ),
                  _SupportItem(
                    icon: Icons.support_agent,
                    title: 'Live Chat',
                    subtitle: 'Chat with support (Online)',
                    isOnline: true,
                    onTap: () {},
                  ),
                  _SupportItem(
                    icon: Icons.report_problem_outlined,
                    title: 'Report a Problem',
                    subtitle: 'Let us know about any issue',
                    onTap: () => _showReportDialog(context),
                  ),
                  SizedBox(height: context.hp(4).clamp(24.0, 40.0)),
                  InkWell(
                    onTap: _launchEmail,
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(context.wp(4).clamp(14.0, 20.0)),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.email_outlined, color: Colors.white, size: 28),
                          SizedBox(width: context.wp(3).clamp(10.0, 16.0)),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Still need help?',
                                style: TextStyle(
                                  fontSize: context.sp(14).clamp(12.0, 16.0),
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                'Email us at support@evermont.com',
                                style: TextStyle(
                                  fontSize: context.sp(12).clamp(10.0, 14.0),
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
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
}

class _SupportItem extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  final bool isOnline;
  final VoidCallback onTap;
  const _SupportItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.isOnline = false,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: context.hp(1.5).clamp(8.0, 12.0)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(
          title,
          style: TextStyle(
            fontSize: context.sp(14).clamp(12.0, 16.0),
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            fontSize: context.sp(12).clamp(10.0, 14.0),
            color: AppColors.textMedium,
          ),
        ),
        trailing: isOnline
            ? Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.success.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'Online',
                  style: TextStyle(color: AppColors.success, fontSize: 10, fontWeight: FontWeight.bold),
                ),
              )
            : const Icon(Icons.chevron_right, color: AppColors.textLight),
        onTap: onTap,
      ),
    );
  }
}