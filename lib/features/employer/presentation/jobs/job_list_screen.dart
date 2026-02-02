import 'package:flutter/material.dart';
import 'package:job_app/core/constants/app_colors.dart';
import 'package:job_app/core/constants/app_sizes.dart';
import 'package:job_app/models/job_model.dart';
import 'package:job_app/routes/route_names.dart';
import 'package:job_app/shared/services/employer_demo_data.dart';
import 'package:job_app/shared/widgets/buttons/primary_button.dart';
import 'package:job_app/shared/widgets/buttons/secondary_button.dart';

class JobListScreen extends StatefulWidget {
  const JobListScreen({super.key});

  @override
  State<JobListScreen> createState() => _JobListScreenState();
}

class _JobListScreenState extends State<JobListScreen> {
  String selectedFilter = 'all';

  final Map<String, String> filters = {
    'all': 'All Jobs',
    'active': 'Active',
    'draft': 'Draft',
    'expired': 'Expired',
    'archived': 'Archived',
  };

  List<JobModel> get filteredJobs {
    // For demo, just return all posted jobs
    return EmployerDemoData.postedJobs;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Jobs'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, RouteNames.postJob);
            },
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: Column(
        children: [
          // Stats Summary
          Container(
            padding: const EdgeInsets.all(AppSizes.md),
            color: AppColors.background,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStat('Active', '3'),
                _buildStat('Applications', '45'),
                _buildStat('Interviews', '8'),
                _buildStat('Hired', '3'),
              ],
            ),
          ),
          // Filter Tabs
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
          // Job List
          Expanded(
            child: filteredJobs.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(AppSizes.md),
                    itemCount: filteredJobs.length,
                    itemBuilder: (context, index) {
                      final job = filteredJobs[index];
                      return _buildJobCard(job);
                    },
                  ),
          ),
        ],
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
    );
  }

  Widget _buildJobCard(JobModel job) {
    final applicantCount = EmployerDemoData.applicants
        .where((app) => app['jobId'] == job.id)
        .length;

    return Card(
      margin: const EdgeInsets.only(bottom: AppSizes.md),
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    job.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.sm,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.success.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppSizes.radiusXs),
                  ),
                  child: const Text(
                    'Active',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.success,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSizes.sm),
            Text(
              '${job.location} • ${job.type.replaceAll('_', ' ').toUpperCase()}',
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSizes.md),
            Row(
              children: [
                _buildJobStat(Icons.people_outline, '$applicantCount applicants'),
                const SizedBox(width: AppSizes.lg),
                _buildJobStat(Icons.visibility_outlined, '245 views'),
                const SizedBox(width: AppSizes.lg),
                _buildJobStat(
                  Icons.access_time_outlined,
                  'Posted ${_formatDate(job.postedDate)}',
                ),
              ],
            ),
            const SizedBox(height: AppSizes.md),
            Row(
              children: [
                Expanded(
                  child: SecondaryButton(
                    text: 'Edit',
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        RouteNames.editJob,
                        arguments: job.id,
                      );
                    },
                  ),
                ),
                const SizedBox(width: AppSizes.md),
                Expanded(
                  child: PrimaryButton(
                    text: 'View Applicants',
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        RouteNames.applicantsList,
                        arguments: job.id,
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildJobStat(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.textSecondary),
        const SizedBox(width: AppSizes.xs),
        Text(
          text,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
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
            Icons.work_outline,
            size: 80,
            color: AppColors.textDisabled.withOpacity(0.5),
          ),
          const SizedBox(height: AppSizes.xl),
          Text(
            selectedFilter == 'all'
                ? 'No Jobs Posted Yet'
                : 'No ${filters[selectedFilter]!.toLowerCase()} jobs',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSizes.sm),
          const Text(
            'Start posting jobs to find the right candidates',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSizes.xl),
          PrimaryButton(
            text: 'Post Your First Job',
            onPressed: () {
              Navigator.pushNamed(context, RouteNames.postJob);
            },
            width: 200,
          ),
        ],
      ),
    );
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