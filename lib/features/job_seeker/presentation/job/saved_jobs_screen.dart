import 'package:flutter/material.dart';
import 'package:job_app/core/constants/app_colors.dart';
import 'package:job_app/core/constants/app_sizes.dart';
import 'package:job_app/routes/route_names.dart';
import 'package:job_app/shared/services/demo_data_service.dart';
import 'package:job_app/shared/widgets/cards/job_card.dart';

class SavedJobsScreen extends StatefulWidget {
  const SavedJobsScreen({super.key});

  @override
  State<SavedJobsScreen> createState() => _SavedJobsScreenState();
}

class _SavedJobsScreenState extends State<SavedJobsScreen> {
  List<String> savedJobIds = ['1', '3']; // Demo saved job IDs

  void _toggleSave(String jobId) {
    setState(() {
      if (savedJobIds.contains(jobId)) {
        savedJobIds.remove(jobId);
      } else {
        savedJobIds.add(jobId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final savedJobs = DemoDataService.demoJobs
        .where((job) => savedJobIds.contains(job.id))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Jobs'),
        actions: [
          if (savedJobs.isNotEmpty)
            TextButton(
              onPressed: () {
                _showClearAllDialog();
              },
              child: const Text('Clear All'),
            ),
        ],
      ),
      body: savedJobs.isEmpty
          ? _buildEmptyState()
          : SingleChildScrollView(
              padding: const EdgeInsets.all(AppSizes.md),
              child: Column(
                children: [
                  // Summary
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSizes.lg),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.bookmark,
                            color: AppColors.primary,
                            size: 32,
                          ),
                          const SizedBox(width: AppSizes.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${savedJobs.length} saved jobs',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: AppSizes.xs),
                                const Text(
                                  'Jobs you want to apply later',
                                  style: TextStyle(
                                    fontSize: 12,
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
                  const SizedBox(height: AppSizes.lg),
                  // Saved Jobs List
                  ...savedJobs.map(
                    (job) => JobCard(
                      job: job,
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          RouteNames.jobDetails,
                          arguments: job.id,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.bookmark_border,
            size: 80,
            color: AppColors.textDisabled.withOpacity(0.5),
          ),
          const SizedBox(height: AppSizes.xl),
          const Text(
            'No saved jobs yet',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSizes.sm),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSizes.xl),
            child: Text(
              'Save jobs you like by tapping the bookmark icon',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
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

  void _showClearAllDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All Saved Jobs'),
        content: const Text('Are you sure you want to remove all saved jobs?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() => savedJobIds.clear());
              Navigator.pop(context);
            },
            child: const Text(
              'Clear All',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }
}