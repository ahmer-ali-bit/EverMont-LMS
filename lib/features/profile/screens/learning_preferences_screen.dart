import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../models/profile_models.dart';
import '../providers/profile_provider.dart';

class LearningPreferencesScreen extends StatelessWidget {
  const LearningPreferencesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProfileProvider>();
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: context.wp(5).clamp(16.0, 24.0), vertical: context.hp(1).clamp(8.0, 16.0)),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppBackHeader(title: 'Learning Preferences'),
                  SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
                  Text('Preferred Categories', style: TextStyle(fontSize: context.sp(16).clamp(14.0, 20.0), fontFamily: 'Poppins', fontWeight: FontWeight.w600, color: AppColors.textDark)),
                  Text('Select the areas you are most interested in.', style: TextStyle(fontSize: context.sp(12).clamp(10.0, 14.0), fontFamily: 'Inter', color: AppColors.textMedium)),
                  SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
                  ...LearningCategory.values.map((cat) => CheckboxListTile(
                    title: Text(cat.label, style: const TextStyle(fontFamily: 'Inter', color: AppColors.textDark)),
                    value: provider.selectedCategories.contains(cat),
                    onChanged: (_) => provider.toggleCategory(cat),
                    activeColor: AppColors.primary,
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                  )),
                  SizedBox(height: context.hp(3).clamp(16.0, 28.0)),
                  Text('Learning Style', style: TextStyle(fontSize: context.sp(16).clamp(14.0, 20.0), fontFamily: 'Poppins', fontWeight: FontWeight.w600, color: AppColors.textDark)),
                  SizedBox(height: context.hp(1).clamp(8.0, 14.0)),
                  ...LearningStyle.values.map((style) => RadioListTile<LearningStyle>(
                    title: Text(style.label, style: const TextStyle(fontFamily: 'Inter', color: AppColors.textDark)),
                    value: style,
                    groupValue: provider.selectedStyle,
                    onChanged: (val) { if (val != null) provider.setLearningStyle(val); },
                    activeColor: AppColors.primary,
                    contentPadding: EdgeInsets.zero,
                  )),
                  SizedBox(height: context.hp(4).clamp(24.0, 36.0)),
                  SizedBox(
                    width: double.infinity, height: context.hp(6).clamp(46.0, 56.0),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                      onPressed: provider.isLoading ? null : () async {
                        await provider.savePreferences();
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Preferences Saved!')));
                          context.pop();
                        }
                      },
                      child: provider.isLoading ? const CircularProgressIndicator(color: Colors.white) : Text('Save Preferences', style: TextStyle(fontSize: context.sp(14).clamp(12.0, 18.0), fontFamily: 'Poppins', fontWeight: FontWeight.w600, color: Colors.white)),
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