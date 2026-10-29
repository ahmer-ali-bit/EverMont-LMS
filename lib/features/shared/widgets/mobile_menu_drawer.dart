import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/router/app_routes.dart';

class MobileMenuDrawer extends StatelessWidget {
  const MobileMenuDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.primary900,
      child: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(24.0),
              child: Row(
                children: [
                  Icon(Icons.school, color: Colors.white, size: 32),
                  SizedBox(width: 12),
                  Expanded(child: Text('EVERMONT GLOBAL\nTECHNOLOGIES', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold))),
                ],
              ),
            ),
            const Divider(color: Colors.white12),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                children: [
                  _MenuItem(icon: Icons.home_outlined, title: 'Home', onTap: () => context.go(AppRoutes.home)),
                  _MenuItem(icon: Icons.menu_book_outlined, title: 'My Courses', onTap: () => context.go(AppRoutes.courses)),
                  _MenuItem(icon: Icons.folder_outlined, title: 'Projects', onTap: () => context.go(AppRoutes.projects)),
                  _MenuItem(icon: Icons.assignment_outlined, title: 'Assignments', onTap: () => context.push(AppRoutes.assignments)),
                  _MenuItem(icon: Icons.workspace_premium_outlined, title: 'Certificates', onTap: () => context.push(AppRoutes.certificates)),
                  _MenuItem(icon: Icons.notifications_outlined, title: 'Notifications', badge: '3', onTap: () => context.push(AppRoutes.notifications)),
                  _MenuItem(icon: Icons.person_outline, title: 'Profile', onTap: () => context.go(AppRoutes.profile)),
                  _MenuItem(icon: Icons.settings_outlined, title: 'Settings', onTap: () => context.push(AppRoutes.settings)),
                  _MenuItem(icon: Icons.help_outline, title: 'Help & Support', onTap: () => context.push(AppRoutes.profileHelp)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: InkWell(
                onTap: () => context.push(AppRoutes.logout),
                child: Row(
                  children: [
                    Icon(Icons.logout, color: Colors.red[300]),
                    const SizedBox(width: 12),
                    Text('Log Out', style: TextStyle(color: Colors.red[300], fontSize: 16, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon; final String title; final VoidCallback onTap; final String? badge;
  const _MenuItem({required this.icon, required this.title, required this.onTap, this.badge});
  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor: Colors.transparent,
      leading: Icon(icon, color: Colors.white70),
      title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 14)),
      trailing: badge != null ? Container(padding: const EdgeInsets.all(6), decoration: const BoxDecoration(color: AppColors.error, shape: BoxShape.circle), child: Text(badge!, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))) : null,
      onTap: onTap,
    );
  }
}