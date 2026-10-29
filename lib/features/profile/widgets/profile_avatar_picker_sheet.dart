import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';

class ProfileAvatarPickerSheet extends StatelessWidget {
  final Function(XFile? file, bool isRemoved) onImageSelected;

  const ProfileAvatarPickerSheet({super.key, required this.onImageSelected});

  static Future<void> show(BuildContext context, Function(XFile? file, bool isRemoved) onImageSelected) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => ProfileAvatarPickerSheet(onImageSelected: onImageSelected),
    );
  }

 Future<void> _pick(ImageSource source, BuildContext context) async {
  try {
    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(
      source: source,
      maxWidth: 800,
      maxHeight: 800,
      imageQuality: 85,
    );
    if (context.mounted) {
      Navigator.pop(context);
      onImageSelected(image, false);
    }
  } catch (e) {
    if (context.mounted) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to pick image: $e')),
      );
    }
  }
}

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(context.wp(5).clamp(16.0, 24.0)),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Text(
              'Profile Photo',
              style: TextStyle(
                fontSize: context.sp(16).clamp(14.0, 20.0),
                fontWeight: FontWeight.bold,
                fontFamily: 'Poppins',
                color: AppColors.textDark,
              ),
            ),
            SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
            ListTile(
              tileColor: AppColors.surface,
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.camera_alt_outlined, color: AppColors.primary),
              ),
              title: const Text('Take Photo', style: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w500)),
              onTap: () => _pick(ImageSource.camera, context),
            ),
            ListTile(
              tileColor: AppColors.surface,
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.photo_library_outlined, color: AppColors.primary),
              ),
              title: const Text('Choose from Gallery', style: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w500)),
              onTap: () => _pick(ImageSource.gallery, context),
            ),
            ListTile(
              tileColor: AppColors.surface,
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.error.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.delete_outline, color: AppColors.error),
              ),
              title: const Text('Remove Photo', style: TextStyle(fontFamily: 'Inter', color: AppColors.error, fontWeight: FontWeight.w500)),
              onTap: () {
                Navigator.pop(context);
                onImageSelected(null, true);
              },
            ),
          ],
        ),
      ),
    );
  }
}