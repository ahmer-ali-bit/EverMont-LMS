import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../models/project_models.dart';
import '../providers/projects_provider.dart';

class ProjectFilesScreen extends StatelessWidget {
  final String projectId;
  const ProjectFilesScreen({super.key, required this.projectId});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProjectsProvider>();
    final files = provider.filteredFiles;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: context.wp(5).clamp(16.0, 24.0), vertical: context.hp(1).clamp(8.0, 16.0)),
          child: Column(
            children: [
              const AppBackHeader(title: 'Project Files'),
              SizedBox(height: context.hp(2)),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
                child: Row(
                  children: [
                    _tabBtn(context, 'All Files', provider.filesTabIndex == 0, () => provider.setFilesTabIndex(0)),
                    _tabBtn(context, 'My Files', provider.filesTabIndex == 1, () => provider.setFilesTabIndex(1)),
                  ],
                ),
              ),
              SizedBox(height: context.hp(2)),
              Expanded(
                child: files.isEmpty
                    ? const Center(child: Text('No files uploaded yet', style: TextStyle(color: AppColors.textMedium)))
                    : ListView.builder(
                        itemCount: files.length,
                        itemBuilder: (ctx, index) => _FileCard(file: files[index]),
                      ),
              ),
              SizedBox(height: context.hp(1.5)),
              SizedBox(
                width: double.infinity, height: context.hp(6).clamp(48.0, 56.0),
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                  onPressed: () async {
                    await provider.pickAndUploadProjectFile();
                    if (context.mounted && provider.selectedProject != null) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('File uploaded successfully!'), backgroundColor: AppColors.success));
                    }
                  },
                  icon: const Icon(Icons.upload_rounded, color: Colors.white),
                  label: Text('Upload File', style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600, fontSize: context.sp(14), color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tabBtn(BuildContext context, String title, bool isSelected, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: context.hp(1.3)),
          decoration: BoxDecoration(color: isSelected ? AppColors.primary : Colors.transparent, borderRadius: BorderRadius.circular(10)),
          alignment: Alignment.center,
          child: Text(title, style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600, fontSize: context.sp(13), color: isSelected ? Colors.white : AppColors.textMedium)),
        ),
      ),
    );
  }
}

class _FileCard extends StatelessWidget {
  final ProjectFile file;
  const _FileCard({required this.file});

  @override
  Widget build(BuildContext context) {
    IconData icon = Icons.insert_drive_file; Color color = AppColors.primary;
    if (file.type == ProjectFileType.pdf) { icon = Icons.picture_as_pdf; color = AppColors.error; }
    else if (file.type == ProjectFileType.zip) { icon = Icons.folder_zip; color = Colors.orange; }
    else if (file.type == ProjectFileType.json) { icon = Icons.data_object; color = AppColors.warning; }
    else if (file.type == ProjectFileType.image) { icon = Icons.image; color = AppColors.teal; }

    return Container(
      margin: EdgeInsets.only(bottom: context.hp(1.5)),
      padding: EdgeInsets.all(context.wp(3.5)),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
      child: Row(
        children: [
          Container(padding: EdgeInsets.all(context.wp(2.5)), decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)), child: Icon(icon, color: color, size: context.sp(22))),
          SizedBox(width: context.wp(3)),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(file.fileName, style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600, fontSize: context.sp(13), color: AppColors.textDark)),
            Text('${file.sizeMb} MB', style: TextStyle(fontFamily: 'Inter', fontSize: context.sp(11), color: AppColors.textLight)),
          ])),
          const Icon(Icons.download_rounded, color: AppColors.primary),
        ],
      ),
    );
  }
}