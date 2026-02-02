import 'package:flutter/material.dart';
import 'package:job_app/core/constants/app_colors.dart';
import 'package:job_app/core/constants/app_sizes.dart';
import 'package:job_app/shared/services/demo_data_service.dart';
import 'package:job_app/shared/widgets/buttons/primary_button.dart';

class ApplicationStatusScreen extends StatelessWidget {
  final String applicationId;

  const ApplicationStatusScreen({super.key, required this.applicationId});

  @override
  Widget build(BuildContext context) {
    final application = DemoDataService.demoApplications
        .firstWhere((app) => app.id == applicationId);
    final job = DemoDataService.demoJobs
        .firstWhere((job) => job.id == application.jobId);

    final statusSteps = _getStatusSteps(application.status);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Application Status'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Job Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.md),
                child: Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppSizes.radiusSm),
                        color: AppColors.background,
                        image: const DecorationImage(
                          image: AssetImage('assets/logos/google.png'),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSizes.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            job.title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            job.company,
                            style: const TextStyle(
                              fontSize: 14,
                              color: AppColors.textSecondary,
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
            // Status Overview
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.lg),
                child: Column(
                  children: [
                    const Text(
                      'Current Status',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: AppSizes.sm),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSizes.lg,
                        vertical: AppSizes.sm,
                      ),
                      decoration: BoxDecoration(
                        color: _getStatusColor(application.status).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(AppSizes.radiusRound),
                      ),
                      child: Text(
                        application.statusText.toUpperCase(),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: _getStatusColor(application.status),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSizes.md),
                    Text(
                      _getStatusMessage(application.status),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSizes.xl),
            // Timeline
            const Text(
              'Application Timeline',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSizes.lg),
            _buildTimeline(statusSteps),
            const SizedBox(height: AppSizes.xl),
            // Next Steps
            if (application.status == 'interview')
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Interview Details',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppSizes.md),
                      _buildInterviewDetail(
                        Icons.calendar_today_outlined,
                        'Date & Time',
                        application.interviewDate != null
                            ? _formatDateTime(application.interviewDate!)
                            : 'To be scheduled',
                      ),
                      const SizedBox(height: AppSizes.md),
                      _buildInterviewDetail(
                        Icons.video_call_outlined,
                        'Interview Type',
                        'Video Call',
                      ),
                      const SizedBox(height: AppSizes.md),
                      _buildInterviewDetail(
                        Icons.person_outline,
                        'Interviewer',
                        'Sarah Johnson (HR Manager)',
                      ),
                      const SizedBox(height: AppSizes.md),
                      _buildInterviewDetail(
                        Icons.description_outlined,
                        'Preparation',
                        'Review the job description and prepare questions',
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: AppSizes.xl),
            // Actions
            if (application.status == 'interview')
              Column(
                children: [
                  PrimaryButton(
                    text: 'Join Interview',
                    onPressed: () {
                      // Join interview
                    },
                  ),
                  const SizedBox(height: AppSizes.md),
                  OutlinedButton(
                    onPressed: () {
                      // Reschedule interview
                    },
                    child: const Text('Request Reschedule'),
                  ),
                ],
              ),
            const SizedBox(height: AppSizes.xl),
            // Contact Support
            TextButton.icon(
              onPressed: () {
                // Contact support
              },
              icon: const Icon(Icons.help_outline),
              label: const Text('Need help? Contact Support'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeline(List<Map<String, dynamic>> steps) {
    return Column(
      children: steps.asMap().entries.map((entry) {
        final index = entry.key;
        final step = entry.value;
        final isLast = index == steps.length - 1;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Timeline dot
            Column(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: step['completed']
                        ? AppColors.primary
                        : AppColors.border,
                    border: Border.all(
                      color: step['active']
                          ? AppColors.primary
                          : AppColors.border,
                      width: 2,
                    ),
                  ),
                  child: step['completed']
                      ? const Icon(
                          Icons.check,
                          size: 16,
                          color: Colors.white,
                        )
                      : null,
                ),
                if (!isLast)
                  Container(
                    width: 2,
                    height: 60,
                    color: step['completed']
                        ? AppColors.primary
                        : AppColors.border,
                  ),
              ],
            ),
            const SizedBox(width: AppSizes.lg),
            // Step content
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(bottom: isLast ? 0 : AppSizes.xl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      step['title'],
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: step['active'] ? FontWeight.w600 : FontWeight.normal,
                        color: step['active'] ? AppColors.textPrimary : AppColors.textSecondary,
                      ),
                    ),
                    if (step['description'] != null) ...[
                      const SizedBox(height: AppSizes.xs),
                      Text(
                        step['description']!,
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                    if (step['date'] != null) ...[
                      const SizedBox(height: AppSizes.xs),
                      Text(
                        step['date']!,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textDisabled,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildInterviewDetail(IconData icon, String title, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: AppColors.textSecondary),
        const SizedBox(width: AppSizes.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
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
    );
  }

  List<Map<String, dynamic>> _getStatusSteps(String status) {
    final steps = [
      {
        'title': 'Application Submitted',
        'completed': true,
        'active': status == 'review',
        'date': 'Jan 15, 2024',
        'description': 'Your application has been received',
      },
      {
        'title': 'Under Review',
        'completed': ['shortlisted', 'interview', 'hired'].contains(status),
        'active': status == 'review',
        'date': 'Jan 16, 2024',
        'description': 'HR is reviewing your application',
      },
      {
        'title': 'Shortlisted',
        'completed': ['interview', 'hired'].contains(status),
        'active': status == 'shortlisted',
        'date': status == 'shortlisted' ? 'Jan 18, 2024' : null,
        'description': 'Your profile matches our requirements',
      },
      {
        'title': 'Interview',
        'completed': status == 'hired',
        'active': status == 'interview',
        'date': status == 'interview' ? 'Jan 20, 2024' : null,
        'description': 'Technical interview scheduled',
      },
      {
        'title': 'Decision',
        'completed': ['hired', 'rejected'].contains(status),
        'active': ['hired', 'rejected'].contains(status),
        'date': status == 'hired' ? 'Jan 22, 2024' : null,
        'description': status == 'hired' 
            ? 'Congratulations! Offer extended'
            : status == 'rejected'
                ? 'Position filled by another candidate'
                : 'Awaiting decision',
      },
    ];

    return steps;
  }

  String _getStatusMessage(String status) {
    switch (status) {
      case 'review':
        return 'Your application is being reviewed by the HR team. This usually takes 3-5 business days.';
      case 'shortlisted':
        return 'Congratulations! You have been shortlisted for this position. The next step is an interview.';
      case 'interview':
        return 'Great! You have been selected for an interview. Please check the details below.';
      case 'hired':
        return 'Fantastic news! You have been selected for this position. Expect an offer letter soon.';
      case 'rejected':
        return 'Thank you for your interest. Unfortunately, we have chosen to move forward with other candidates.';
      default:
        return 'Your application is being processed.';
    }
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

  String _formatDateTime(DateTime date) {
    return '${date.day}/${date.month}/${date.year} at ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }
}