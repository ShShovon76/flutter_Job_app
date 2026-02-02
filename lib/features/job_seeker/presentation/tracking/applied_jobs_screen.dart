import 'package:flutter/material.dart';
import 'package:job_app/core/constants/app_colors.dart';
import 'package:job_app/core/constants/app_sizes.dart';
import 'package:job_app/models/application_model.dart';
import 'package:job_app/routes/route_names.dart';
import 'package:job_app/shared/services/demo_data_service.dart';
import 'package:job_app/shared/widgets/buttons/secondary_button.dart';

class AppliedJobsScreen extends StatefulWidget {
  const AppliedJobsScreen({super.key});

  @override
  State<AppliedJobsScreen> createState() => _AppliedJobsScreenState();
}

class _AppliedJobsScreenState extends State<AppliedJobsScreen> {
  String selectedFilter = 'all';

  final Map<String, String> filters = {
    'all': 'All',
    'review': 'In Review',
    'shortlisted': 'Shortlisted',
    'interview': 'Interview',
    'hired': 'Hired',
    'rejected': 'Rejected',
  };

  List<String> get filteredApplicationIds {
    if (selectedFilter == 'all') {
      return DemoDataService.demoApplications.map((app) => app.id).toList();
    }
    return DemoDataService.demoApplications
        .where((app) => app.status == selectedFilter)
        .map((app) => app.id)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Applications')),
      body: Column(
        children: [
          // Filter Chips
          SizedBox(
            height: 60,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.md,
                vertical: AppSizes.sm,
              ),
              children: filters.entries
                  .map(
                    (entry) => Padding(
                      padding: const EdgeInsets.only(right: AppSizes.sm),
                      child: ChoiceChip(
                        label: Text(entry.value),
                        selected: selectedFilter == entry.key,
                        onSelected: (selected) {
                          setState(() {
                            selectedFilter = entry.key;
                          });
                        },
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: filteredApplicationIds.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(AppSizes.md),
                    itemCount: filteredApplicationIds.length,
                    itemBuilder: (context, index) {
                      final application = DemoDataService.demoApplications
                          .firstWhere(
                            (app) => app.id == filteredApplicationIds[index],
                          );
                      return _buildApplicationCard(application);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildApplicationCard(ApplicationModel application) {
    final job = DemoDataService.demoJobs.firstWhere(
      (job) => job.id == application.jobId,
    );

    return Card(
      margin: const EdgeInsets.only(bottom: AppSizes.md),
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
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
                const SizedBox(width: AppSizes.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        application.jobTitle,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        application.company,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.sm,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _getStatusColor(application.status).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppSizes.radiusXs),
                  ),
                  child: Text(
                    application.statusText,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: _getStatusColor(application.status),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSizes.md),
            Row(
              children: [
                _buildDetailItem(
                  Icons.calendar_today_outlined,
                  'Applied: ${_formatDate(application.appliedDate)}',
                ),
                const SizedBox(width: AppSizes.lg),
                if (application.interviewDate != null)
                  _buildDetailItem(
                    Icons.access_time_outlined,
                    'Interview: ${_formatDate(application.interviewDate!)}',
                  ),
              ],
            ),
            if (application.notes != null) ...[
              const SizedBox(height: AppSizes.md),
              Text(
                'Note: ${application.notes!}',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
            const SizedBox(height: AppSizes.md),
            Row(
              children: [
                Expanded(
                  child: SecondaryButton(
                    text: 'View Details',
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        RouteNames.applicationStatus,
                        arguments: application.id,
                      );
                    },
                  ),
                ),
                const SizedBox(width: AppSizes.md),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        RouteNames.jobDetails,
                        arguments: application.jobId,
                      );
                    },
                    child: const Text('View Job'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.textSecondary),
        const SizedBox(width: AppSizes.xs),
        Text(
          text,
          style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.description_outlined,
            size: 80,
            color: AppColors.textDisabled.withOpacity(0.5),
          ),
          const SizedBox(height: AppSizes.xl),
          Text(
            selectedFilter == 'all'
                ? 'No applications yet'
                : 'No ${filters[selectedFilter]!.toLowerCase()} applications',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: AppSizes.sm),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSizes.xl),
            child: Text(
              selectedFilter == 'all'
                  ? 'Start applying to jobs to see them here'
                  : 'You don\'t have any ${filters[selectedFilter]!.toLowerCase()} applications',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
            ),
          ),
          const SizedBox(height: AppSizes.xl),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, RouteNames.jobFeed);
            },
            child: const Text('Browse Jobs'),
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

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else if (difference.inDays < 30) {
      return '${(difference.inDays / 7).floor()}w ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}
