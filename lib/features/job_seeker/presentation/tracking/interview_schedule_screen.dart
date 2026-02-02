import 'package:flutter/material.dart';
import 'package:job_app/core/constants/app_colors.dart';
import 'package:job_app/core/constants/app_sizes.dart';
import 'package:job_app/shared/widgets/buttons/primary_button.dart';

class InterviewScheduleScreen extends StatelessWidget {
  const InterviewScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final interviews = [
      {
        'id': '1',
        'jobTitle': 'Senior Flutter Developer',
        'company': 'TechCorp Inc.',
        'date': DateTime.now().add(const Duration(days: 2)),
        'time': '2:00 PM - 3:00 PM',
        'type': 'Technical Interview',
        'interviewer': 'Sarah Johnson',
        'platform': 'Google Meet',
        'status': 'upcoming',
        'link': 'https://meet.google.com/abc-defg-hij',
      },
      {
        'id': '2',
        'jobTitle': 'UI/UX Designer',
        'company': 'Creative Agency',
        'date': DateTime.now().subtract(const Duration(days: 5)),
        'time': '11:00 AM - 12:00 PM',
        'type': 'Design Review',
        'interviewer': 'Mike Wilson',
        'platform': 'Zoom',
        'status': 'completed',
        'link': 'Completed',
      },
      {
        'id': '3',
        'jobTitle': 'Product Manager',
        'company': 'Innovation Labs',
        'date': DateTime.now().add(const Duration(days: 7)),
        'time': '10:00 AM - 11:30 AM',
        'type': 'Behavioral Interview',
        'interviewer': 'Emily Chen',
        'platform': 'Microsoft Teams',
        'status': 'upcoming',
        'link': 'https://teams.microsoft.com/l/meetup-join',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Interview Schedule'),
        actions: [
          IconButton(
            onPressed: () {
              // Add to calendar
            },
            icon: const Icon(Icons.calendar_today),
          ),
        ],
      ),
      body: Column(
        children: [
          // Summary Card
          Card(
            margin: const EdgeInsets.all(AppSizes.md),
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.lg),
              child: Row(
                children: [
                  const Icon(
                    Icons.calendar_month,
                    size: 32,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: AppSizes.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Interview Schedule',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: AppSizes.xs),
                        Text(
                          '${interviews.where((i) => i['status'] == 'upcoming').length} upcoming, ${interviews.where((i) => i['status'] == 'completed').length} completed',
                          style: TextStyle(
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
          // Filter Tabs
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSizes.md),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Upcoming'),
                  ),
                ),
                const SizedBox(width: AppSizes.sm),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    child: const Text('Completed'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSizes.md),
          const Divider(),
          // Interview List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(AppSizes.md),
              itemCount: interviews.length,
              itemBuilder: (context, index) {
                final interview = interviews[index];
                return _buildInterviewCard(interview);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInterviewCard(Map<String, dynamic> interview) {
    final isUpcoming = interview['status'] == 'upcoming';
    final date = interview['date'] as DateTime;
    
    return Card(
      margin: const EdgeInsets.only(bottom: AppSizes.md),
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppSizes.radiusSm),
                    color: AppColors.primary.withOpacity(0.1),
                  ),
                  child: Icon(
                    isUpcoming ? Icons.video_call : Icons.check_circle,
                    color: isUpcoming ? AppColors.primary : AppColors.success,
                  ),
                ),
                const SizedBox(width: AppSizes.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        interview['jobTitle'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        interview['company'],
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
                    color: isUpcoming
                        ? AppColors.primary.withOpacity(0.1)
                        : AppColors.success.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppSizes.radiusXs),
                  ),
                  child: Text(
                    isUpcoming ? 'Upcoming' : 'Completed',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: isUpcoming ? AppColors.primary : AppColors.success,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSizes.md),
            // Interview Details
            _buildDetailRow(
              Icons.calendar_today_outlined,
              'Date',
              '${date.day}/${date.month}/${date.year}',
            ),
            const SizedBox(height: AppSizes.sm),
            _buildDetailRow(
              Icons.access_time_outlined,
              'Time',
              interview['time'],
            ),
            const SizedBox(height: AppSizes.sm),
            _buildDetailRow(
              Icons.category_outlined,
              'Type',
              interview['type'],
            ),
            const SizedBox(height: AppSizes.sm),
            _buildDetailRow(
              Icons.person_outline,
              'Interviewer',
              interview['interviewer'],
            ),
            const SizedBox(height: AppSizes.sm),
            _buildDetailRow(
              Icons.videocam_outlined,
              'Platform',
              interview['platform'],
            ),
            const SizedBox(height: AppSizes.lg),
            // Actions
            if (isUpcoming)
              Column(
                children: [
                  PrimaryButton(
                    text: 'Join Interview',
                    onPressed: () {
                      // Join interview
                    },
                  ),
                  const SizedBox(height: AppSizes.sm),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            // Add to calendar
                          },
                          icon: const Icon(Icons.calendar_today, size: 16),
                          label: const Text('Add to Calendar'),
                        ),
                      ),
                      const SizedBox(width: AppSizes.sm),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            // Reschedule
                          },
                          icon: const Icon(Icons.schedule, size: 16),
                          label: const Text('Reschedule'),
                        ),
                      ),
                    ],
                  ),
                ],
              )
            else
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        // View feedback
                      },
                      icon: const Icon(Icons.feedback_outlined, size: 16),
                      label: const Text('View Feedback'),
                    ),
                  ),
                  const SizedBox(width: AppSizes.sm),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        // View notes
                      },
                      icon: const Icon(Icons.notes_outlined, size: 16),
                      label: const Text('View Notes'),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.textSecondary),
        const SizedBox(width: AppSizes.sm),
        SizedBox(
          width: 80,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}