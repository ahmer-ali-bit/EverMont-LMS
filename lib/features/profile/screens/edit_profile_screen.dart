import 'dart:io';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../providers/profile_provider.dart';
import '../widgets/profile_avatar_picker_sheet.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProfileProvider>().initEditForm();
    });
  }

  void _openAvatarPicker() {
    ProfileAvatarPickerSheet.show(context, (file, isRemoved) {
      if (isRemoved) {
        context.read<ProfileProvider>().updateAvatar('');
      } else if (file != null) {
        context.read<ProfileProvider>().updateAvatar(file.path);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProfileProvider>();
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
                  const AppBackHeader(title: 'Edit Profile'),
                  SizedBox(height: context.hp(3).clamp(16.0, 28.0)),
                  Center(
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: context.wp(12).clamp(45.0, 60.0),
                          backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                          backgroundImage: provider.profile?.avatarUrl != null && provider.profile!.avatarUrl!.isNotEmpty
                              ? (provider.profile!.avatarUrl!.startsWith('http')
                                  ? NetworkImage(provider.profile!.avatarUrl!) as ImageProvider
                                  : FileImage(File(provider.profile!.avatarUrl!)))
                              : null,
                          child: (provider.profile?.avatarUrl == null || provider.profile!.avatarUrl!.isEmpty)
                              ? Icon(Icons.person, size: context.wp(10).clamp(36.0, 48.0), color: AppColors.primary)
                              : null,
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: GestureDetector(
                            onTap: _openAvatarPicker,
                            child: Container(
                              padding: EdgeInsets.all(context.wp(1.5).clamp(4.0, 8.0)),
                              decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                              child: Icon(Icons.camera_alt, color: Colors.white, size: context.wp(4).clamp(14.0, 18.0)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: context.hp(4).clamp(24.0, 36.0)),
                  _buildField('Full Name', provider.nameController, context),
                  _buildField('Email', provider.emailController, context),
                  _buildField('Phone', provider.phoneController, context),
                  _buildField('Bio', provider.bioController, context, maxLines: 3),
                  _buildField('Location', provider.locationController, context, trailing: Icons.chevron_right),
                  SizedBox(height: context.hp(4).clamp(24.0, 36.0)),
                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(46.0, 56.0),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: provider.isLoading
                          ? null
                          : () async {
                              await provider.saveProfile();
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profile updated!')));
                                context.pop();
                              }
                            },
                      child: provider.isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : Text('Save Changes',
                              style: TextStyle(
                                  fontSize: context.sp(14).clamp(12.0, 18.0),
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white)),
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

  Widget _buildField(String label, TextEditingController controller, BuildContext context, {int maxLines = 1, IconData? trailing}) {
    return Padding(
      padding: EdgeInsets.only(bottom: context.hp(2).clamp(12.0, 20.0)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontSize: context.sp(13).clamp(11.0, 15.0), fontFamily: 'Inter', color: AppColors.textDark, fontWeight: FontWeight.w500)),
          SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
          TextFormField(
            controller: controller,
            maxLines: maxLines,
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.surface,
              suffixIcon: trailing != null ? Icon(trailing, color: AppColors.textLight) : null,
              contentPadding: EdgeInsets.symmetric(horizontal: context.wp(4).clamp(14.0, 20.0), vertical: context.hp(1.5).clamp(12.0, 16.0)),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.border)),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.primary)),
            ),
          ),
        ],
      ),
    );
  }
}