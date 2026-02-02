import 'package:flutter/material.dart';
import 'package:job_app/core/constants/app_colors.dart';
import 'package:job_app/core/constants/app_sizes.dart';
import 'package:job_app/shared/services/employer_demo_data.dart';
import 'package:job_app/shared/widgets/buttons/primary_button.dart';
import 'package:job_app/shared/widgets/buttons/secondary_button.dart';

class CandidateProfileScreen extends StatelessWidget {
  final String candidateId;

  const CandidateProfileScreen({super.key, required this.candidateId});

  @override
  Widget build(BuildContext context) {
    final candidate = EmployerDemoData.applicants.firstWhere(
      (app) => app['id'] == candidateId,
      orElse: () => EmployerDemoData.applicants.first,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Candidate Profile'),
        actions: [
          IconButton(
            onPressed: () {
              // Share candidate profile
            },
            icon: const Icon(Icons.share),
          ),
          PopupMenuButton(
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'download',
                child: Text('Download Resume'),
              ),
              const PopupMenuItem(value: 'notes', child: Text('Add Notes')),
              const PopupMenuItem(
                value: 'contact',
                child: Text('Contact Candidate'),
              ),
            ],
            onSelected: (value) {
              // Handle menu selection
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Candidate Header
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.lg),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: AppColors.primary.withOpacity(0.1),
                      child: Text(
                        candidate['name'].substring(0, 1),
                        style: const TextStyle(
                          fontSize: 32,
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSizes.lg),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            candidate['name'],
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: AppSizes.sm),
                          Text(
                            candidate['email'],
                            style: const TextStyle(
                              fontSize: 16,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          Text(
                            candidate['phone'],
                            style: const TextStyle(
                              fontSize: 14,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: AppSizes.md),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSizes.md,
                              vertical: AppSizes.xs,
                            ),
                            decoration: BoxDecoration(
                              color: _getStatusColor(
                                candidate['status'],
                              ).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(
                                AppSizes.radiusRound,
                              ),
                            ),
                            child: Text(
                              _getStatusText(candidate['status']),
                              style: TextStyle(
                                color: _getStatusColor(candidate['status']),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSizes.xl),
            // Application Details
            const Text(
              'Application Details',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: AppSizes.md),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailRow('Applied Position', candidate['jobTitle']),
                    const SizedBox(height: AppSizes.sm),
                    _buildDetailRow(
                      'Applied Date',
                      _formatDate(candidate['appliedDate']),
                    ),
                    const SizedBox(height: AppSizes.sm),
                    _buildDetailRow('Experience', candidate['experience']),
                    const SizedBox(height: AppSizes.sm),
                    _buildDetailRow('Location', candidate['location']),
                    const SizedBox(height: AppSizes.sm),
                    _buildDetailRow('Resume', candidate['resume']),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSizes.xl),
            // Notes
            const Text(
              'Notes',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: AppSizes.md),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      candidate['notes'] ?? 'No notes added',
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: AppSizes.md),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        onPressed: () {
                          // Edit notes
                        },
                        icon: const Icon(Icons.edit, size: 16),
                        label: const Text('Edit Notes'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSizes.xl),
            // Skills & Experience
            const Text(
              'Skills & Experience',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: AppSizes.md),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Technical Skills',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: AppSizes.sm),
                    Wrap(
                      spacing: AppSizes.sm,
                      runSpacing: AppSizes.sm,
                      children:
                          [
                                'Flutter',
                                'Dart',
                                'Firebase',
                                'REST APIs',
                                'Git',
                                'Mobile Development',
                                'UI/UX Design',
                                'Agile Methodologies',
                              ]
                              .map(
                                (skill) => Chip(
                                  label: Text(skill),
                                  backgroundColor: AppColors.primary
                                      .withOpacity(0.1),
                                ),
                              )
                              .toList(),
                    ),
                    const SizedBox(height: AppSizes.lg),
                    const Text(
                      'Work Experience',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: AppSizes.sm),
                    _buildExperienceItem(
                      'Senior Mobile Developer',
                      'TechCorp Inc.',
                      '2021 - Present',
                      'Led mobile team, developed Flutter applications',
                    ),
                    _buildExperienceItem(
                      'Flutter Developer',
                      'StartupX',
                      '2020 - 2021',
                      'Built mobile apps from scratch',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSizes.xl),
            // Education
            const Text(
              'Education',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: AppSizes.md),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildEducationItem(
                      'Stanford University',
                      'Master of Computer Science',
                      '2018 - 2020',
                      'Specialized in Mobile Development',
                    ),
                    _buildEducationItem(
                      'MIT',
                      'Bachelor of Science',
                      '2014 - 2018',
                      'Software Engineering',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSizes.xxl),
            // Actions
            Row(
              children: [
                Expanded(
                  child: SecondaryButton(
                    text: 'Download',
                    onPressed: () {
                      // Download resume
                    },
                    prefixIcon: const Icon(Icons.download, size: 20),
                  ),
                ),
                const SizedBox(width: AppSizes.md),
                Expanded(
                  child: PrimaryButton(
                    text: 'Schedule Interview',
                    onPressed: () {
                      // Schedule interview
                    },
                    prefixIcon: const Icon(Icons.calendar_today, size: 20),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSizes.xl),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      // Send message
                    },
                    icon: const Icon(Icons.message, size: 20),
                    label: const Text('Send Message'),
                  ),
                ),
                const SizedBox(width: AppSizes.md),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      // Update status
                    },
                    icon: const Icon(Icons.update, size: 20),
                    label: const Text('Update Status'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSizes.xl),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ),
        const SizedBox(width: AppSizes.md),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(color: AppColors.textSecondary),
          ),
        ),
      ],
    );
  }

  Widget _buildExperienceItem(
    String position,
    String company,
    String period,
    String description,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(position, style: const TextStyle(fontWeight: FontWeight.w600)),
          Text(company, style: const TextStyle(color: AppColors.textSecondary)),
          Text(
            period,
            style: const TextStyle(fontSize: 12, color: AppColors.textDisabled),
          ),
          const SizedBox(height: AppSizes.xs),
          Text(
            description,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEducationItem(
    String institution,
    String degree,
    String period,
    String description,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            institution,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          Text(degree, style: const TextStyle(color: AppColors.textSecondary)),
          Text(
            period,
            style: const TextStyle(fontSize: 12, color: AppColors.textDisabled),
          ),
          const SizedBox(height: AppSizes.xs),
          Text(
            description,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'review':
        return AppColors.info;
      case 'shortlisted':
        return AppColors.warning;
      case 'interview':
        return AppColors.primary;
      case 'hired':
        return AppColors.success;
      case 'rejected':
        return AppColors.error;
      default:
        return AppColors.textSecondary;
    }
  }

  String _getStatusText(String status) {
    switch (status) {
      case 'review':
        return 'In Review';
      case 'shortlisted':
        return 'Shortlisted';
      case 'interview':
        return 'Interview';
      case 'hired':
        return 'Hired';
      case 'rejected':
        return 'Rejected';
      default:
        return 'Pending';
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
