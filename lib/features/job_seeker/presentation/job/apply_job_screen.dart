import 'package:flutter/material.dart';
import 'package:job_app/core/constants/app_colors.dart';
import 'package:job_app/core/constants/app_sizes.dart';
import 'package:job_app/models/job_model.dart';
import 'package:job_app/shared/services/demo_data_service.dart';
import 'package:job_app/shared/widgets/buttons/primary_button.dart';
import 'package:job_app/shared/widgets/inputs/custom_textfield.dart';

class ApplyJobScreen extends StatefulWidget {
  final String jobId;

  const ApplyJobScreen({super.key, required this.jobId});

  @override
  State<ApplyJobScreen> createState() => _ApplyJobScreenState();
}

class _ApplyJobScreenState extends State<ApplyJobScreen> {
  final _formKey = GlobalKey<FormState>();
  final _coverLetterController = TextEditingController();
  bool _isLoading = false;
  late JobModel _job;

  @override
  void initState() {
    super.initState();
    _job = DemoDataService.demoJobs.firstWhere(
      (job) => job.id == widget.jobId,
      orElse: () => DemoDataService.demoJobs.first,
    );
    _coverLetterController.text = '''
Dear Hiring Manager,

I am writing to express my interest in the ${_job.title} position at ${_job.company}. With my experience in ${_job.tags.take(2).join(', ')}, I am confident in my ability to contribute to your team.

My qualifications include:
- Experience with relevant technologies
- Strong problem-solving skills
- Excellent communication abilities

I am excited about the opportunity to contribute to ${_job.company} and believe my skills align well with your requirements.

Thank you for considering my application.

Sincerely,
John Doe
''';
  }

  void _handleApply() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    setState(() => _isLoading = false);

    // Show success dialog
    _showSuccessDialog();
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: AppColors.success),
            SizedBox(width: AppSizes.sm),
            Text('Application Submitted'),
          ],
        ),
        content: const Text('Your application has been successfully submitted. The employer will review your profile and contact you if shortlisted.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              Navigator.pop(context); // Go back to job details
            },
            child: const Text('View Application'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              Navigator.pop(context); // Go back
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Apply for Job'),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSizes.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Job Summary
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.md),
                  child: Row(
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
                              _job.title,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              _job.company,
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
              // Application Form Title
              const Text(
                'Application Details',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppSizes.lg),
              // Personal Information
              const Text(
                'Personal Information',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: AppSizes.md),
              // Name
              CustomTextField(
                label: 'Full Name',
                initialValue: 'John Doe',
                readOnly: true,
              ),
              const SizedBox(height: AppSizes.lg),
              // Email
              CustomTextField(
                label: 'Email',
                initialValue: 'john.doe@example.com',
                readOnly: true,
              ),
              const SizedBox(height: AppSizes.lg),
              // Phone
              CustomTextField(
                label: 'Phone Number',
                initialValue: '+1 (555) 123-4567',
                readOnly: true,
              ),
              const SizedBox(height: AppSizes.xl),
              // Resume
              const Text(
                'Resume',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: AppSizes.md),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.md),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.description,
                        color: AppColors.primary,
                        size: 32,
                      ),
                      const SizedBox(width: AppSizes.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'John_Doe_Resume.pdf',
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              'Uploaded on Jan 15, 2024',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          // Change resume
                        },
                        icon: const Icon(Icons.edit),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSizes.xl),
              // Cover Letter
              const Text(
                'Cover Letter',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: AppSizes.md),
              CustomTextField(
                label: 'Write your cover letter',
                controller: _coverLetterController,
                maxLines: 8,
                minLines: 8,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please write a cover letter';
                  }
                  if (value.length < 50) {
                    return 'Cover letter should be at least 50 characters';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSizes.md),
              Text(
                'Tip: Customize your cover letter for this specific position',
                style: TextStyle(
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSizes.xl),
              // Questions (if any)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Additional Questions',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: AppSizes.md),
                      CustomTextField(
                        label: 'Why are you interested in this position?',
                        maxLines: 3,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please answer this question';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: AppSizes.lg),
                      CustomTextField(
                        label: 'What relevant experience do you have?',
                        maxLines: 3,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please answer this question';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSizes.xxl),
              // Apply Button
              PrimaryButton(
                text: 'Submit Application',
                onPressed: _handleApply,
                isLoading: _isLoading,
              ),
              const SizedBox(height: AppSizes.xl),
            ],
          ),
        ),
      ),
    );
  }
}