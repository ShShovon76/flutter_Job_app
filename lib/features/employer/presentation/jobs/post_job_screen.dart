import 'package:flutter/material.dart';
import 'package:job_app/core/constants/app_colors.dart';
import 'package:job_app/core/constants/app_sizes.dart';
import 'package:job_app/shared/widgets/buttons/primary_button.dart';
import 'package:job_app/shared/widgets/buttons/secondary_button.dart';
import 'package:job_app/shared/widgets/inputs/custom_textfield.dart';

class PostJobScreen extends StatefulWidget {
  const PostJobScreen({super.key});

  @override
  State<PostJobScreen> createState() => _PostJobScreenState();
}

class _PostJobScreenState extends State<PostJobScreen> {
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
  bool isDraft = false;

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
    _loadDraftData();
  }

  void _loadDraftData() {
    // For demo, pre-fill some data
    _titleController.text = 'Senior Mobile Developer';
    _locationController.text = 'San Francisco, CA';
    _salaryController.text = '120000';
    _descriptionController.text = 'We are looking for an experienced mobile developer to join our team. You will be responsible for building and maintaining our mobile applications.\n\nResponsibilities:\n• Develop and maintain mobile applications\n• Collaborate with cross-functional teams\n• Write clean, maintainable code\n• Participate in code reviews';
    _requirementsController.text = '• 3+ years of mobile development experience\n• Strong knowledge of Flutter/Dart\n• Experience with state management\n• Published apps on app stores';
    _benefitsController.text = '• Competitive salary\n• Health insurance\n• Remote work options\n• Learning budget\n• Flexible hours';
  }

  void _postJob() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isDraft = false);

    // Show loading
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Row(
          children: [
            CircularProgressIndicator(color: Colors.white),
            SizedBox(width: AppSizes.md),
            Text('Posting job...'),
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
        content: Text('Job posted successfully!'),
        backgroundColor: AppColors.success,
      ),
    );

    // Navigate back
    Navigator.pop(context);
  }

  void _saveAsDraft() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isDraft = true);

    // Show loading
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Row(
          children: [
            CircularProgressIndicator(color: Colors.white),
            SizedBox(width: AppSizes.md),
            Text('Saving as draft...'),
          ],
        ),
        duration: Duration(seconds: 1),
      ),
    );

    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Draft saved successfully!'),
        backgroundColor: AppColors.success,
      ),
    );

    // Navigate back
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Post New Job'),
        actions: [
          TextButton(
            onPressed: _saveAsDraft,
            child: const Text('Save Draft'),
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
                hintText: 'e.g., Senior Flutter Developer',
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
                hintText: 'e.g., San Francisco, CA or Remote',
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
                subtitle: const Text('This job can be done remotely'),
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
                hintText: 'e.g., 120000',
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
                hintText: 'Describe the job responsibilities and requirements...',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter job description';
                  }
                  if (value.length < 50) {
                    return 'Description should be at least 50 characters';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSizes.lg),
              CustomTextField(
                label: 'Requirements',
                controller: _requirementsController,
                maxLines: 4,
                hintText: 'List the requirements for this position...',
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
                hintText: 'List the benefits for this position...',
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
              const Text(
                'Select relevant tags to help candidates find your job',
                style: TextStyle(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSizes.md),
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
              // Preview Section
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Job Preview',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppSizes.md),
                      Text(
                        'Title: ${_titleController.text}',
                        style: const TextStyle(fontSize: 14),
                      ),
                      Text(
                        'Location: ${_locationController.text}',
                        style: const TextStyle(fontSize: 14),
                      ),
                      Text(
                        'Type: ${jobTypes.firstWhere((t) => t['value'] == selectedJobType)['label']}',
                        style: const TextStyle(fontSize: 14),
                      ),
                      Text(
                        'Experience: ${experienceLevels.firstWhere((e) => e['value'] == selectedExperience)['label']}',
                        style: const TextStyle(fontSize: 14),
                      ),
                      Text(
                        'Remote: ${isRemote ? 'Yes' : 'No'}',
                        style: const TextStyle(fontSize: 14),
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
                      text: 'Post Job',
                      onPressed: _postJob,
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
}