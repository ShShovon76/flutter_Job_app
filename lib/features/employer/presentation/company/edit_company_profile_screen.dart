import 'package:flutter/material.dart';
import 'package:job_app/core/constants/app_colors.dart';
import 'package:job_app/core/constants/app_sizes.dart';
import 'package:job_app/shared/services/employer_demo_data.dart';
import 'package:job_app/shared/widgets/buttons/primary_button.dart';
import 'package:job_app/shared/widgets/buttons/secondary_button.dart';
import 'package:job_app/shared/widgets/inputs/custom_textfield.dart';

class EditCompanyProfileScreen extends StatefulWidget {
  const EditCompanyProfileScreen({super.key});

  @override
  State<EditCompanyProfileScreen> createState() =>
      _EditCompanyProfileScreenState();
}

class _EditCompanyProfileScreenState extends State<EditCompanyProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _websiteController = TextEditingController();
  final _foundedController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _missionController = TextEditingController();

  String selectedSize = '100-500';
  String selectedIndustry = 'Technology';
  List<String> selectedValues = [];
  List<String> selectedBenefits = [];

  final List<String> companySizes = [
    '1-10',
    '11-50',
    '51-100',
    '101-500',
    '501-1000',
    '1000+',
  ];

  final List<String> industries = [
    'Technology',
    'Finance',
    'Healthcare',
    'Education',
    'Retail',
    'Manufacturing',
    'Marketing',
    'Consulting',
  ];

  final List<String> companyValues = [
    'Innovation',
    'Integrity',
    'Collaboration',
    'Excellence',
    'Diversity',
    'Sustainability',
    'Customer Focus',
    'Teamwork',
  ];

  final List<String> commonBenefits = [
    'Health insurance',
    'Dental insurance',
    'Vision insurance',
    '401(k) matching',
    'Remote work options',
    'Flexible hours',
    'Paid time off',
    'Parental leave',
    'Stock options',
    'Learning budget',
    'Gym membership',
    'Free snacks',
  ];

  @override
  void initState() {
    super.initState();
    _loadCompanyData();
  }

  void _loadCompanyData() {
    final company = EmployerDemoData.companyProfile;
    
    _nameController.text = company['name'];
    _emailController.text = company['email'];
    _phoneController.text = company['phone'];
    _websiteController.text = company['website'];
    _foundedController.text = company['founded'].toString();
    _descriptionController.text = company['description'];
    _missionController.text = company['mission'];
    selectedSize = company['size'];
    selectedIndustry = company['industry'];
    selectedValues = List<String>.from(company['values']);
    selectedBenefits = List<String>.from(company['benefits']);
  }

  void _saveCompanyProfile() async {
    if (!_formKey.currentState!.validate()) return;

    // Show loading
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Row(
          children: [
            CircularProgressIndicator(color: Colors.white),
            SizedBox(width: AppSizes.md),
            Text('Saving company profile...'),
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
        content: Text('Company profile updated successfully!'),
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
        title: const Text('Edit Company Profile'),
        actions: [
          TextButton(
            onPressed: _saveCompanyProfile,
            child: const Text('Save'),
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
              // Company Logo
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.lg),
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(AppSizes.radiusLg),
                              color: AppColors.primary.withOpacity(0.1),
                              image: const DecorationImage(
                                image: AssetImage('assets/logos/google.png'),
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.primary,
                                border:
                                    Border.all(color: Colors.white, width: 2),
                              ),
                              child: const Icon(
                                Icons.camera_alt,
                                size: 16,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSizes.md),
                      const Text(
                        'Company Logo',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: AppSizes.xs),
                      Text(
                        'Recommended: 300x300px, JPG or PNG',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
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
                label: 'Company Name',
                controller: _nameController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter company name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSizes.lg),
              CustomTextField(
                label: 'Email',
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter email';
                  }
                  if (!value.contains('@')) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSizes.lg),
              CustomTextField(
                label: 'Phone',
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter phone number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSizes.lg),
              CustomTextField(
                label: 'Website',
                controller: _websiteController,
                keyboardType: TextInputType.url,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter website';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSizes.lg),
              // Company Size
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Company Size',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppSizes.xs),
                  Wrap(
                    spacing: AppSizes.sm,
                    runSpacing: AppSizes.sm,
                    children: companySizes
                        .map(
                          (size) => ChoiceChip(
                            label: Text(size),
                            selected: selectedSize == size,
                            onSelected: (selected) {
                              setState(() {
                                selectedSize = size;
                              });
                            },
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
              const SizedBox(height: AppSizes.lg),
              // Industry
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Industry',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppSizes.xs),
                  Wrap(
                    spacing: AppSizes.sm,
                    runSpacing: AppSizes.sm,
                    children: industries
                        .map(
                          (industry) => ChoiceChip(
                            label: Text(industry),
                            selected: selectedIndustry == industry,
                            onSelected: (selected) {
                              setState(() {
                                selectedIndustry = industry;
                              });
                            },
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
              const SizedBox(height: AppSizes.lg),
              CustomTextField(
                label: 'Year Founded',
                controller: _foundedController,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter year founded';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Please enter a valid year';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSizes.xl),
              // About Company
              const Text(
                'About Company',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppSizes.lg),
              CustomTextField(
                label: 'Description',
                controller: _descriptionController,
                maxLines: 6,
                hintText: 'Describe your company...',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter company description';
                  }
                  if (value.length < 50) {
                    return 'Description should be at least 50 characters';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSizes.lg),
              CustomTextField(
                label: 'Mission Statement',
                controller: _missionController,
                maxLines: 3,
                hintText: 'Your company mission...',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter mission statement';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSizes.xl),
              // Company Values
              const Text(
                'Company Values',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppSizes.lg),
              const Text(
                'Select your company values',
                style: TextStyle(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSizes.md),
              Wrap(
                spacing: AppSizes.sm,
                runSpacing: AppSizes.sm,
                children: companyValues
                    .map(
                      (value) => FilterChip(
                        label: Text(value),
                        selected: selectedValues.contains(value),
                        onSelected: (selected) {
                          setState(() {
                            if (selected) {
                              selectedValues.add(value);
                            } else {
                              selectedValues.remove(value);
                            }
                          });
                        },
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: AppSizes.xl),
              // Employee Benefits
              const Text(
                'Employee Benefits',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppSizes.lg),
              const Text(
                'Select benefits you offer',
                style: TextStyle(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSizes.md),
              Wrap(
                spacing: AppSizes.sm,
                runSpacing: AppSizes.sm,
                children: commonBenefits
                    .map(
                      (benefit) => FilterChip(
                        label: Text(benefit),
                        selected: selectedBenefits.contains(benefit),
                        onSelected: (selected) {
                          setState(() {
                            if (selected) {
                              selectedBenefits.add(benefit);
                            } else {
                              selectedBenefits.remove(benefit);
                            }
                          });
                        },
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: AppSizes.xl),
              // Social Links
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Social Media Links',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppSizes.md),
                      _buildSocialLink('LinkedIn', 'linkedin.com/company/techcorp'),
                      const SizedBox(height: AppSizes.md),
                      _buildSocialLink('Twitter', 'twitter.com/techcorp'),
                      const SizedBox(height: AppSizes.md),
                      _buildSocialLink('Facebook', 'facebook.com/techcorp'),
                      const SizedBox(height: AppSizes.md),
                      _buildSocialLink('Instagram', 'instagram.com/techcorp'),
                      const SizedBox(height: AppSizes.md),
                      TextButton.icon(
                        onPressed: () {
                          // Add more social links
                        },
                        icon: const Icon(Icons.add),
                        label: const Text('Add Another Link'),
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
                      text: 'Save Changes',
                      onPressed: _saveCompanyProfile,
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

  Widget _buildSocialLink(String platform, String url) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(AppSizes.radiusSm),
          ),
          child: Icon(
            _getPlatformIcon(platform),
            size: 20,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(width: AppSizes.md),
        Expanded(
          child: Text(
            url,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        IconButton(
          onPressed: () {
            // Edit link
          },
          icon: const Icon(Icons.edit, size: 18),
        ),
      ],
    );
  }

  IconData _getPlatformIcon(String platform) {
    switch (platform.toLowerCase()) {
      case 'linkedin':
        return Icons.business;
      case 'twitter':
        return Icons.chat_bubble_outline;
      case 'facebook':
        return Icons.thumb_up_outlined;
      case 'instagram':
        return Icons.camera_alt_outlined;
      default:
        return Icons.link;
    }
  }
}