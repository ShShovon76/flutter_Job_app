import 'package:flutter/material.dart';
import 'package:job_app/core/constants/app_colors.dart';
import 'package:job_app/core/constants/app_sizes.dart';
import 'package:job_app/routes/route_names.dart';
import 'package:job_app/shared/widgets/buttons/primary_button.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, RouteNames.settings);
            },
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Header
            Container(
              padding: const EdgeInsets.all(AppSizes.xl),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
              ),
              child: Column(
                children: [
                  // Profile Image
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      border: Border.all(color: Colors.white, width: 3),
                    ),
                    child: const Icon(
                      Icons.person,
                      size: 48,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: AppSizes.md),
                  // Name
                  const Text(
                    'John Doe',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: AppSizes.xs),
                  // Email
                  const Text(
                    'john.doe@example.com',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: AppSizes.lg),
                  // Stats
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStat('Applied', '12'),
                      _buildStat('Shortlisted', '4'),
                      _buildStat('Interviews', '2'),
                      _buildStat('Offers', '1'),
                    ],
                  ),
                ],
              ),
            ),
            // Profile Sections
            Padding(
              padding: const EdgeInsets.all(AppSizes.md),
              child: Column(
                children: [
                  // Edit Profile
                  _buildProfileSection(
                    context,
                    Icons.edit_outlined,
                    'Edit Profile',
                    'Update your personal information',
                    () {
                      Navigator.pushNamed(context, RouteNames.editProfile);
                    },
                  ),
                  // Resume
                  _buildProfileSection(
                    context,
                    Icons.description_outlined,
                    'My Resume',
                    'Upload and manage your resume',
                    () {
                      Navigator.pushNamed(context, RouteNames.resumeUpload);
                    },
                  ),
                  // Skills
                  _buildProfileSection(
                    context,
                    Icons.star_outline,
                    'Skills',
                    'Add and manage your skills',
                    () {
                      Navigator.pushNamed(context, RouteNames.skills);
                    },
                  ),
                  // Education
                  _buildProfileSection(
                    context,
                    Icons.school_outlined,
                    'Education',
                    'Add your educational background',
                    () {
                      Navigator.pushNamed(context, RouteNames.education);
                    },
                  ),
                  // Experience
                  _buildProfileSection(
                    context,
                    Icons.work_outline,
                    'Experience',
                    'Add your work experience',
                    () {
                      Navigator.pushNamed(context, RouteNames.experience);
                    },
                  ),
                  // Applied Jobs
                  _buildProfileSection(
                    context,
                    Icons.history_outlined,
                    'Applied Jobs',
                    'Track your job applications',
                    () {
                      Navigator.pushNamed(context, RouteNames.appliedJobs);
                    },
                  ),
                  const SizedBox(height: AppSizes.xl),
                  // Logout Button
                  PrimaryButton(
                    text: 'Logout',
                    onPressed: () {
                      _showLogoutDialog(context);
                    },
                    backgroundColor: AppColors.error,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: AppSizes.xs),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.white70,
          ),
        ),
      ],
    );
  }

    Widget _buildProfileSection(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppSizes.md),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppSizes.radiusSm),
          ),
          child: Icon(icon, color: AppColors.primary),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
        ),
        trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
        onTap: onTap,
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, RouteNames.login);
            },
            child: const Text(
              'Logout',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }
}