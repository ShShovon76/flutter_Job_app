import 'package:flutter/material.dart';
import 'package:job_app/core/constants/app_colors.dart';
import 'package:job_app/core/constants/app_sizes.dart';
import 'package:job_app/routes/route_names.dart';
import 'package:job_app/shared/services/employer_demo_data.dart';
import 'package:job_app/shared/widgets/buttons/primary_button.dart';
import 'package:job_app/shared/widgets/inputs/search_field.dart';

class ApplicantsListScreen extends StatefulWidget {
  final String? jobId;

  const ApplicantsListScreen({super.key, this.jobId});

  @override
  State<ApplicantsListScreen> createState() => _ApplicantsListScreenState();
}

class _ApplicantsListScreenState extends State<ApplicantsListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String selectedStatus = 'all';
  String selectedSort = 'newest';

  final Map<String, String> statusFilters = {
    'all': 'All',
    'review': 'In Review',
    'shortlisted': 'Shortlisted',
    'interview': 'Interview',
    'hired': 'Hired',
    'rejected': 'Rejected',
  };

  final Map<String, String> sortOptions = {
    'newest': 'Newest First',
    'oldest': 'Oldest First',
    'name': 'Name A-Z',
    'experience': 'Experience',
  };

  List<Map<String, dynamic>> get filteredApplicants {
    var applicants = EmployerDemoData.applicants;

    // Filter by job if specified
    if (widget.jobId != null && widget.jobId!.isNotEmpty) {
      applicants = applicants
          .where((app) => app['jobId'] == widget.jobId)
          .toList();
    }

    // Filter by status
    if (selectedStatus != 'all') {
      applicants = applicants
          .where((app) => app['status'] == selectedStatus)
          .toList();
    }

    // Search filter
    if (_searchController.text.isNotEmpty) {
      final searchTerm = _searchController.text.toLowerCase();
      applicants = applicants
          .where(
            (app) =>
                (app['name'] as String?)?.toLowerCase().contains(searchTerm) ==
                    true ||
                (app['email'] as String?)?.toLowerCase().contains(searchTerm) ==
                    true ||
                (app['jobTitle'] as String?)?.toLowerCase().contains(
                      searchTerm,
                    ) ==
                    true,
          )
          .toList();
    }

    // Sort
    switch (selectedSort) {
      case 'oldest':
        applicants.sort(
          (a, b) => (a['appliedDate'] as DateTime).compareTo(
            b['appliedDate'] as DateTime,
          ),
        );
        break;
      case 'name':
        applicants.sort(
          (a, b) => (a['name'] as String).compareTo(b['name'] as String),
        );
        break;
      case 'experience':
        // For demo, sort by experience years
        applicants.sort((a, b) {
          final expAString = a['experience'] as String? ?? '0 years';
          final expBString = b['experience'] as String? ?? '0 years';
          final expA = int.tryParse(expAString.split(' ').first) ?? 0;
          final expB = int.tryParse(expBString.split(' ').first) ?? 0;
          return expB.compareTo(expA);
        });
        break;
      default: // 'newest'
        applicants.sort(
          (a, b) => (b['appliedDate'] as DateTime).compareTo(
            a['appliedDate'] as DateTime,
          ),
        );
        break;
    }

    return applicants;
  }

  String? get _jobTitle {
    if (widget.jobId == null || widget.jobId!.isEmpty) return null;

    try {
      final job = EmployerDemoData.postedJobs.firstWhere(
        (job) => job.id == widget.jobId,
      );
      return job.title;
    } catch (e) {
      print('Job not found with ID: ${widget.jobId}');
      return null;
    }
  }

  @override
  void initState() {
    super.initState();
    // Debug information
    WidgetsBinding.instance.addPostFrameCallback((_) {
      print('=== ApplicantsListScreen Debug Info ===');
      print('widget.jobId: ${widget.jobId}');
      print('Total applicants: ${EmployerDemoData.applicants.length}');
      print('Total posted jobs: ${EmployerDemoData.postedJobs.length}');
      print('First job ID: ${EmployerDemoData.postedJobs.firstOrNull?.id}');
      print('Filtered applicants: ${filteredApplicants.length}');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _jobTitle != null
            ? Text('Applicants: $_jobTitle')
            : const Text('All Applicants'),
      ),
      body: Column(
        children: [
          // Search and Filters
          Padding(
            padding: const EdgeInsets.all(AppSizes.md),
            child: Column(
              children: [
                SearchField(
                  controller: _searchController,
                  hintText: 'Search applicants...',
                  onChanged: (value) => setState(() {}),
                ),
                const SizedBox(height: AppSizes.md),
                Row(
                  children: [
                    Expanded(
                      child: _buildFilterDropdown(
                        'Status',
                        statusFilters,
                        selectedStatus,
                        (value) => setState(() => selectedStatus = value),
                      ),
                    ),
                    const SizedBox(width: AppSizes.md),
                    Expanded(
                      child: _buildFilterDropdown(
                        'Sort',
                        sortOptions,
                        selectedSort,
                        (value) => setState(() => selectedSort = value),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Stats Summary
          Container(
            padding: const EdgeInsets.all(AppSizes.md),
            color: AppColors.background,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStat('Total', filteredApplicants.length.toString()),
                _buildStat(
                  'Review',
                  filteredApplicants
                      .where((app) => (app['status'] as String?) == 'review')
                      .length
                      .toString(),
                ),
                _buildStat(
                  'Shortlisted',
                  filteredApplicants
                      .where(
                        (app) => (app['status'] as String?) == 'shortlisted',
                      )
                      .length
                      .toString(),
                ),
                _buildStat(
                  'Interview',
                  filteredApplicants
                      .where((app) => (app['status'] as String?) == 'interview')
                      .length
                      .toString(),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          // Applicants List
          Expanded(
            child: filteredApplicants.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(AppSizes.md),
                    itemCount: filteredApplicants.length,
                    itemBuilder: (context, index) {
                      final applicant = filteredApplicants[index];
                      return _buildApplicantCard(applicant);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterDropdown(
    String label,
    Map<String, String> options,
    String selectedValue,
    ValueChanged<String> onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
        ),
        const SizedBox(height: AppSizes.xs),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: AppSizes.md),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(AppSizes.inputRadius),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selectedValue,
              isExpanded: true,
              items: options.entries
                  .map(
                    (entry) => DropdownMenuItem(
                      value: entry.key,
                      child: Text(entry.value),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) onChanged(value);
              },
            ),
          ),
        ),
      ],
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
          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
        ),
      ],
    );
  }

  Widget _buildApplicantCard(Map<String, dynamic> applicant) {
    final name = applicant['name'] as String? ?? 'Unknown';
    final email = applicant['email'] as String? ?? 'No email';
    final experience = applicant['experience'] as String? ?? '0 years';
    final location = applicant['location'] as String? ?? 'Unknown';
    final jobTitle = applicant['jobTitle'] as String? ?? 'Unknown Position';
    final appliedDate = applicant['appliedDate'] as DateTime? ?? DateTime.now();
    final status = applicant['status'] as String? ?? 'review';

    return Card(
      margin: const EdgeInsets.only(bottom: AppSizes.md),
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.primary.withOpacity(0.1),
                  child: Text(
                    name.isNotEmpty ? name.substring(0, 1) : '?',
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: AppSizes.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        email,
                        style: const TextStyle(
                          fontSize: 12,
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
                    color: _getStatusColor(status).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppSizes.radiusXs),
                  ),
                  child: Text(
                    _getStatusText(status),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: _getStatusColor(status),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSizes.md),
            // Experience
            Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.work_outline,
                  size: 16,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(width: AppSizes.xs),
                Expanded(
                  child: Text(
                    experience,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSizes.sm),
            // Location
            Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 16,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(width: AppSizes.xs),
                Expanded(
                  child: Text(
                    location,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSizes.sm),
            // Job Title
            Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.description_outlined,
                  size: 16,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(width: AppSizes.xs),
                Expanded(
                  child: Text(
                    'Applied for: $jobTitle',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSizes.sm),
            // Applied Date
            Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.calendar_today_outlined,
                  size: 16,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(width: AppSizes.xs),
                Expanded(
                  child: Text(
                    'Applied: ${_formatDate(appliedDate)}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSizes.md),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      final id = applicant['id'] as String? ?? '1';
                      Navigator.pushNamed(
                        context,
                        RouteNames.candidateProfile,
                        arguments: id,
                      );
                    },
                    child: const Text('View Profile'),
                  ),
                ),
                const SizedBox(width: AppSizes.md),
                Expanded(
                  child: PrimaryButton(
                    text: _getActionText(status),
                    onPressed: () {
                      final id = applicant['id'] as String? ?? '1';
                      _updateApplicantStatus(id);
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

  Widget _buildDetailItem(IconData icon, String text) {
    return SizedBox(
      width: double.infinity, // Give it a width constraint
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: AppColors.textSecondary),
          const SizedBox(width: AppSizes.xs),
          Expanded(
            // This Expanded is now inside a SizedBox with width
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.people_outline,
            size: 80,
            color: AppColors.textDisabled.withOpacity(0.5),
          ),
          const SizedBox(height: AppSizes.xl),
          const Text(
            'No Applicants Found',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: AppSizes.sm),
          const Text(
            'Try changing your filters or check back later',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary),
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

  String _getActionText(String status) {
    switch (status) {
      case 'review':
        return 'Shortlist';
      case 'shortlisted':
        return 'Schedule Interview';
      case 'interview':
        return 'Make Offer';
      case 'hired':
        return 'Hired';
      case 'rejected':
        return 'Rejected';
      default:
        return 'Review';
    }
  }

  void _updateApplicantStatus(String applicantId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Update Status'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: statusFilters.entries
              .map(
                (entry) => ListTile(
                  title: Text(entry.value),
                  onTap: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Applicant status updated'),
                        backgroundColor: AppColors.success,
                      ),
                    );
                  },
                ),
              )
              .toList(),
        ),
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
