import 'package:flutter/material.dart';
import 'package:job_app/core/constants/app_colors.dart';
import 'package:job_app/core/constants/app_sizes.dart';
import 'package:job_app/shared/services/employer_demo_data.dart';
import 'package:job_app/shared/widgets/buttons/primary_button.dart';
import 'package:job_app/shared/widgets/buttons/secondary_button.dart';
import 'package:job_app/shared/widgets/inputs/custom_textfield.dart';

class EditJobScreen extends StatefulWidget {
  final String jobId;

  const EditJobScreen({super.key, required this.jobId});

  @override
  State<EditJobScreen> createState() => _EditJobScreenState();
}

class _EditJobScreenState extends State<EditJobScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _locationController = TextEditingController();
  final _salaryController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _requirementsController = TextEditingController();
  final _benefitsController = TextEditingController();

  String selectedJobType = 'full_time';
  String selectedExperience = 'mid';
  List<String> selectedTags = [];
  bool isRemote = false;
  bool isActive = true;

  final List<Map<String, String>> jobTypes = [
    {'value': 'full_time', 'label': 'Full Time'},
    {'value': 'part_time', 'label': 'Part Time'},
    {'value': 'contract', 'label': 'Contract'},
    {'value': 'internship', 'label': 'Internship'},
    {'value': 'remote', 'label': 'Remote'},
  ];

  final List<Map<String, String>> experienceLevels = [
    {'value': 'entry', 'label': 'Entry Level'},
    {'value': 'mid', 'label': 'Mid Level'},
    {'value': 'senior', 'label': 'Senior Level'},
    {'value': 'executive', 'label': 'Executive'},
  ];

  final List<String> availableTags = [
    'Flutter',
    'Dart',
    'Mobile',
    'Firebase',
    'UI/UX',
    'Design',
    'Marketing',
    'SEO',
    'Management',
    'Leadership',
    'Agile',
    'Scrum',
  ];

  @override
  void initState() {
    super.initState();
    _loadJobData();
  }

  void _loadJobData() {
    final job = EmployerDemoData.postedJobs.firstWhere(
      (job) => job.id == widget.jobId,
      orElse: () => EmployerDemoData.postedJobs.first,
    );

    _titleController.text = job.title;
    _locationController.text = job.location;
    _salaryController.text = job.salary.toString();
    _descriptionController.text = job.description;
    _requirementsController.text = job.requirements.join('\n');
    _benefitsController.text = job.benefits.join('\n');
    selectedJobType = job.type;
    selectedExperience = job.experienceLevel;
    isRemote = job.isRemote;
    selectedTags = job.tags;
  }

  void _updateJob() async {
    if (!_formKey.currentState!.validate()) return;

    // Show loading
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Row(
          children: [
            CircularProgressIndicator(color: Colors.white),
            SizedBox(width: AppSizes.md),
            Text('Updating job...'),
          ],
        ),
        duration: Duration(seconds: 2),
      ),
    );

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Job updated successfully!'),
        backgroundColor: AppColors.success,
      ),
    );

    // Navigate back
    Navigator.pop(context);
  }

  void _deleteJob() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Job'),
        content: const Text('Are you sure you want to delete this job posting? All applications will be lost.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              // Delete job
              Navigator.pop(context);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Job deleted successfully'),
                  backgroundColor: AppColors.success,
                ),
              );
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  void _toggleJobStatus() async {
    setState(() => isActive = !isActive);

    final status = isActive ? 'activated' : 'deactivated';
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Job $status successfully!'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Job'),
        actions: [
          PopupMenuButton(
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'delete',
                child: Text(
                  'Delete Job',
                  style: TextStyle(color: AppColors.error),
                ),
              ),
            ],
            onSelected: (value) {
              if (value == 'delete') {
                _deleteJob();
              }
            },
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSizes.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Status Toggle
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.md),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isActive ? 'Active' : 'Inactive',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: isActive ? AppColors.success : AppColors.error,
                            ),
                          ),
                          Text(
                            isActive
                                ? 'This job is visible to candidates'
                                : 'This job is not visible to candidates',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      Switch(
                        value: isActive,
                        onChanged: (value) => _toggleJobStatus(),
                        activeColor: AppColors.success,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSizes.xl),
              // Basic Information
              const Text(
                'Basic Information',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppSizes.lg),
              CustomTextField(
                label: 'Job Title',
                controller: _titleController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter job title';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSizes.lg),
              CustomTextField(
                label: 'Location',
                controller: _locationController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter location';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSizes.lg),
              // Job Type
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Job Type',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppSizes.xs),
                  Wrap(
                    spacing: AppSizes.sm,
                    runSpacing: AppSizes.sm,
                    children: jobTypes
                        .map(
                          (type) => ChoiceChip(
                            label: Text(type['label']!),
                            selected: selectedJobType == type['value'],
                            onSelected: (selected) {
                              setState(() {
                                selectedJobType = type['value']!;
                              });
                            },
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
              const SizedBox(height: AppSizes.lg),
              // Remote Work
              SwitchListTile(
                title: const Text('Remote Work Available'),
                value: isRemote,
                onChanged: (value) {
                  setState(() => isRemote = value);
                },
              ),
              const SizedBox(height: AppSizes.xl),
              // Salary & Experience
              const Text(
                'Salary & Experience',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppSizes.lg),
              CustomTextField(
                label: 'Salary',
                controller: _salaryController,
                keyboardType: TextInputType.number,
                prefixIcon: const Text('\$'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter salary';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Please enter a valid number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSizes.lg),
              // Experience Level
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Experience Level',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppSizes.xs),
                  Wrap(
                    spacing: AppSizes.sm,
                    runSpacing: AppSizes.sm,
                    children: experienceLevels
                        .map(
                          (exp) => ChoiceChip(
                            label: Text(exp['label']!),
                            selected: selectedExperience == exp['value'],
                            onSelected: (selected) {
                              setState(() {
                                selectedExperience = exp['value']!;
                              });
                            },
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
              const SizedBox(height: AppSizes.xl),
              // Job Description
              const Text(
                'Job Description',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppSizes.lg),
              CustomTextField(
                label: 'Job Description',
                controller: _descriptionController,
                maxLines: 6,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter job description';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSizes.lg),
              CustomTextField(
                label: 'Requirements',
                controller: _requirementsController,
                maxLines: 4,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter job requirements';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSizes.lg),
              CustomTextField(
                label: 'Benefits',
                controller: _benefitsController,
                maxLines: 4,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter job benefits';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSizes.xl),
              // Tags/Skills
              const Text(
                'Tags & Skills',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppSizes.lg),
              Wrap(
                spacing: AppSizes.sm,
                runSpacing: AppSizes.sm,
                children: availableTags
                    .map(
                      (tag) => FilterChip(
                        label: Text(tag),
                        selected: selectedTags.contains(tag),
                        onSelected: (selected) {
                          setState(() {
                            if (selected) {
                              selectedTags.add(tag);
                            } else {
                              selectedTags.remove(tag);
                            }
                          });
                        },
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: AppSizes.xl),
              // Stats
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Job Statistics',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppSizes.md),
                      Row(
                        children: [
                          _buildStat('Applications', '12'),
                          _buildStat('Views', '245'),
                          _buildStat('Shortlisted', '3'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSizes.xl),
              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: SecondaryButton(
                      text: 'Cancel',
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  const SizedBox(width: AppSizes.md),
                  Expanded(
                    child: PrimaryButton(
                      text: 'Update Job',
                      onPressed: _updateJob,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSizes.xl),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStat(String label, String value) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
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
}