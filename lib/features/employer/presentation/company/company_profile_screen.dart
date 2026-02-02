import 'package:flutter/material.dart';
import 'package:job_app/core/constants/app_colors.dart';
import 'package:job_app/core/constants/app_sizes.dart';
import 'package:job_app/routes/route_names.dart';
import 'package:job_app/shared/services/employer_demo_data.dart';
import 'package:job_app/shared/widgets/buttons/primary_button.dart';

class CompanyProfileScreen extends StatelessWidget {
  const CompanyProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final company = EmployerDemoData.companyProfile;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Company Profile'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, RouteNames.editCompanyProfile);
            },
            icon: const Icon(Icons.edit),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Company Header
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.lg),
                child: Column(
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                        color: AppColors.primary.withOpacity(0.1),
                        image: const DecorationImage(
                          image: AssetImage('assets/logos/google.png'),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSizes.lg),
                    Text(
                      company['name'],
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: AppSizes.sm),
                    Text(
                      company['industry'],
                      style: const TextStyle(
                        fontSize: 16,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: AppSizes.lg),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildCompanyStat('Founded', '${company['founded']}'),
                        _buildCompanyStat('Size', company['size']),
                        _buildCompanyStat('Jobs', '12'),
                        _buildCompanyStat('Hired', '45'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSizes.xl),
            // About Company
            const Text(
              'About Company',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSizes.md),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.md),
                child: Text(
                  company['description'],
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                    height: 1.6,
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSizes.xl),
            // Mission & Values
            const Text(
              'Mission & Values',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSizes.md),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      company['mission'],
                      style: const TextStyle(
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: AppSizes.lg),
                    const Text(
                      'Our Values:',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: AppSizes.sm),
                    Wrap(
                      spacing: AppSizes.sm,
                      runSpacing: AppSizes.sm,
                      children: (company['values'] as List<dynamic>)
                          .map(
                            (value) => Chip(
                              label: Text(value.toString()),
                              backgroundColor: AppColors.primary.withOpacity(0.1),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSizes.xl),
            // Contact Information
            const Text(
              'Contact Information',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSizes.md),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildContactItem(
                      Icons.email_outlined,
                      'Email',
                      company['email'],
                    ),
                    _buildContactItem(
                      Icons.phone_outlined,
                      'Phone',
                      company['phone'],
                    ),
                    _buildContactItem(
                      Icons.public_outlined,
                      'Website',
                      company['website'],
                      isLink: true,
                    ),
                    const SizedBox(height: AppSizes.md),
                    const Text(
                      'Social Media',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: AppSizes.sm),
                    Row(
                      children: [
                        _buildSocialIcon(Icons.business, 'LinkedIn'),
                        _buildSocialIcon(Icons.chat_bubble_outline, 'Twitter'),
                        _buildSocialIcon(Icons.thumb_up_outlined, 'Facebook'),
                        _buildSocialIcon(Icons.camera_alt_outlined, 'Instagram'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSizes.xl),
            // Benefits
            const Text(
              'Employee Benefits',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSizes.md),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.md),
                child: Wrap(
                  spacing: AppSizes.sm,
                  runSpacing: AppSizes.sm,
                  children: (company['benefits'] as List<dynamic>)
                      .map(
                        (benefit) => Chip(
                          label: Text(benefit.toString()),
                          avatar: const Icon(
                            Icons.check_circle,
                            size: 16,
                            color: AppColors.success,
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
            const SizedBox(height: AppSizes.xl),
            // Recent Jobs
            const Text(
              'Recent Jobs',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSizes.md),
            ...EmployerDemoData.postedJobs.take(2).map(
                  (job) => Card(
                    margin: const EdgeInsets.only(bottom: AppSizes.md),
                    child: ListTile(
                      leading: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(AppSizes.radiusSm),
                          color: AppColors.background,
                          image: const DecorationImage(
                            image: AssetImage('assets/logos/google.png'),
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      title: Text(job.title),
                      subtitle: Text(
                        '${job.location} • ${job.type.replaceAll('_', ' ')}',
                      ),
                      trailing: Text('\$${job.salary.toStringAsFixed(0)}'),
                    ),
                  ),
                ),
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, RouteNames.jobList);
              },
              child: const Text('View All Jobs'),
            ),
            const SizedBox(height: AppSizes.xl),
            // Company Reviews (Placeholder)
            const Text(
              'Company Reviews',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSizes.md),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.lg),
                child: Column(
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 32),
                        SizedBox(width: AppSizes.sm),
                        Text(
                          '4.5',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: AppSizes.sm),
                        Text(
                          '/ 5.0',
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSizes.sm),
                    const Text(
                      'Based on 24 reviews',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: AppSizes.lg),
                    PrimaryButton(
                      text: 'Write a Review',
                      onPressed: () {
                        // Write review
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSizes.xl),
          ],
        ),
      ),
    );
  }

  Widget _buildCompanyStat(String label, String value) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactItem(
    IconData icon,
    String label,
    String value, {
    bool isLink = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: AppColors.textSecondary),
          const SizedBox(width: AppSizes.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 2),
                isLink
                    ? InkWell(
                        onTap: () {
                          // Open link
                        },
                        child: Text(
                          value,
                          style: const TextStyle(
                            color: AppColors.primary,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      )
                    : Text(
                        value,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialIcon(IconData icon, String platform) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            margin: const EdgeInsets.only(bottom: AppSizes.xs),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.background,
            ),
            child: Icon(icon, color: AppColors.textSecondary),
          ),
          Text(
            platform,
            style: const TextStyle(
              fontSize: 10,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}