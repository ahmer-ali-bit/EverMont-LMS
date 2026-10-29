import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../providers/projects_provider.dart';

class TaskSubmissionScreen extends StatefulWidget {
  final String projectId;
  final String taskId;
  const TaskSubmissionScreen({super.key, required this.projectId, required this.taskId});

  @override
  State<TaskSubmissionScreen> createState() => _TaskSubmissionScreenState();
}

class _TaskSubmissionScreenState extends State<TaskSubmissionScreen> {
  final TextEditingController _notesCtrl = TextEditingController();

  @override
  void dispose() {
    _notesCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProjectsProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: context.wp(5).clamp(16.0, 24.0), vertical: context.hp(1).clamp(8.0, 16.0)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppBackHeader(title: 'Submit Task'),
              SizedBox(height: context.hp(2.5)),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Upload Your Work', style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600, fontSize: context.sp(16), color: AppColors.textDark)),
                      SizedBox(height: context.hp(0.5)),
                      Text('Attach your files or project link', style: TextStyle(fontFamily: 'Inter', fontSize: context.sp(12), color: AppColors.textLight)),
                      SizedBox(height: context.hp(1.5)),

                      // ── REAL FILE UPLOAD AREA ──
                      GestureDetector(
                        onTap: () async {
                          if (provider.attachedFileName == null) {
                            await provider.pickTaskAttachment();
                          }
                        },
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(vertical: context.hp(5).clamp(32.0, 50.0)),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.04),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.primary.withValues(alpha: 0.3), width: 1.5),
                          ),
                          child: Column(
                            children: [
                              Icon(Icons.cloud_upload_outlined, size: context.sp(40), color: AppColors.primary),
                              SizedBox(height: context.hp(1)),
                              Text(provider.attachedFileName ?? 'Tap to select file from device', style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600, fontSize: context.sp(13), color: AppColors.textDark)),
                              SizedBox(height: context.hp(0.5)),
                              Text('PDF, ZIP, Images (Max 20MB)', style: TextStyle(fontFamily: 'Inter', fontSize: context.sp(11), color: AppColors.textLight)),
                            ],
                          ),
                        ),
                      ),

                      if (provider.attachedFileName != null) ...[
                        SizedBox(height: context.hp(1.2)),
                        Container(
                          padding: EdgeInsets.all(context.wp(3)),
                          decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(10)),
                          child: Row(
                            children: [
                              Icon(Icons.check_circle_rounded, color: AppColors.success, size: context.sp(20)),
                              SizedBox(width: context.wp(2)),
                              Expanded(child: Text(provider.attachedFileName!, style: TextStyle(fontFamily: 'Inter', fontSize: context.sp(12), color: AppColors.textDark))),
                              GestureDetector(onTap: provider.removeFile, child: Icon(Icons.close_rounded, color: AppColors.error, size: context.sp(20))),
                            ],
                          ),
                        ),
                      ],
                      SizedBox(height: context.hp(3)),

                      Text('Submission Notes (Optional)', style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600, fontSize: context.sp(14), color: AppColors.textDark)),
                      SizedBox(height: context.hp(1)),
                      TextField(
                        controller: _notesCtrl, maxLines: 5,
                        decoration: InputDecoration(
                          hintText: 'Add any notes...', filled: true, fillColor: AppColors.surface,
                          hintStyle: TextStyle(fontFamily: 'Inter', fontSize: context.sp(13), color: AppColors.textLight),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.border)),
                          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.border)),
                          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.primary)),
                        ),
                        style: TextStyle(fontFamily: 'Inter', fontSize: context.sp(13), color: AppColors.textDark),
                      ),
                      SizedBox(height: context.hp(3)),
                    ],
                  ),
                ),
              ),

              SizedBox(
                width: double.infinity, height: context.hp(6).clamp(48.0, 56.0),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                  onPressed: provider.isLoading ? null : () async {
                    await provider.submitTask();
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Task submitted successfully!'), backgroundColor: AppColors.success));
                      context.pop();
                    }
                  },
                  child: provider.isLoading
                      ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5))
                      : Text('Submit Task', style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600, fontSize: context.sp(14), color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}