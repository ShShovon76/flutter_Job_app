import 'package:flutter/material.dart';
import 'package:job_app/core/constants/app_colors.dart';
import 'package:job_app/core/constants/app_sizes.dart';
import 'package:job_app/shared/services/employer_demo_data.dart';
import 'package:job_app/shared/widgets/buttons/primary_button.dart';
import 'package:job_app/shared/widgets/buttons/secondary_button.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  String selectedPlanId = '2'; // Pro plan selected by default
  bool isLoading = false;

  Map<String, dynamic> get currentPlan =>
      EmployerDemoData.subscriptionPlans.firstWhere(
        (plan) => plan['id'] == '2',
        orElse: () => EmployerDemoData.subscriptionPlans.first,
      );

  Map<String, dynamic> get selectedPlan =>
      EmployerDemoData.subscriptionPlans.firstWhere(
        (plan) => plan['id'] == selectedPlanId,
        orElse: () => EmployerDemoData.subscriptionPlans.first,
      );

  void _handleSubscribe() async {
    setState(() => isLoading = true);

    // Show loading
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Row(
          children: [
            CircularProgressIndicator(color: Colors.white),
            SizedBox(width: AppSizes.md),
            Text('Processing subscription...'),
          ],
        ),
      ),
    );

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    setState(() => isLoading = false);

    // Show success message
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: AppColors.success),
            SizedBox(width: AppSizes.sm),
            Text('Subscription Successful!'),
          ],
        ),
        content: Text(
          'You have successfully subscribed to the ${selectedPlan['name']} plan.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Continue'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Subscription Plans'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Current Plan
            Card(
              color: AppColors.primary.withOpacity(0.05),
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Current Plan',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppSizes.md),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                currentPlan['name'],
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                '\$${currentPlan['price']}/${currentPlan['period']}',
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSizes.md,
                            vertical: AppSizes.xs,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.success.withOpacity(0.1),
                            borderRadius:
                                BorderRadius.circular(AppSizes.radiusRound),
                          ),
                          child: const Text(
                            'Active',
                            style: TextStyle(
                              color: AppColors.success,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSizes.md),
                    const Text(
                      'Next billing date: Jan 30, 2024',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSizes.xl),
            // Available Plans
            const Text(
              'Available Plans',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSizes.md),
            ...EmployerDemoData.subscriptionPlans.map((plan) {
              return _buildPlanCard(plan);
            }),
            const SizedBox(height: AppSizes.xl),
            // Features Comparison
            const Text(
              'Features Comparison',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSizes.md),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.md),
                child: DataTable(
                  columns: const [
                    DataColumn(label: Text('Feature')),
                    DataColumn(
                      label: Text('Basic'),
                      numeric: true,
                    ),
                    DataColumn(
                      label: Text('Pro'),
                      numeric: true,
                    ),
                    DataColumn(
                      label: Text('Enterprise'),
                      numeric: true,
                    ),
                  ],
                  rows: [
                    _buildFeatureRow('Job Postings', '3', '10', 'Unlimited'),
                    _buildFeatureRow('Applicant Tracking', '✓', '✓', '✓'),
                    _buildFeatureRow('AI Matching', '✗', '✓', '✓'),
                    _buildFeatureRow('Interview Scheduling', '✗', '✓', '✓'),
                    _buildFeatureRow('Priority Support', '✗', '✓', '✓'),
                    _buildFeatureRow('Analytics', 'Basic', 'Advanced', 'Advanced'),
                    _buildFeatureRow('Team Members', '1', '5', 'Unlimited'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSizes.xl),
            // Payment Information
            const Text(
              'Payment Information',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSizes.md),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Current Payment Method',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: AppSizes.md),
                    ListTile(
                      leading: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(AppSizes.radiusSm),
                        ),
                        child: const Icon(Icons.credit_card, color: AppColors.textSecondary),
                      ),
                      title: const Text('Visa ending in 4242'),
                      subtitle: const Text('Expires 12/25'),
                      trailing: TextButton(
                        onPressed: () {
                          // Change payment method
                        },
                        child: const Text('Change'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSizes.xl),
            // Billing History
            const Text(
              'Billing History',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSizes.md),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.md),
                child: Column(
                  children: [
                    _buildBillingItem('Jan 15, 2024', '\$299.00', 'Pro Plan'),
                    _buildBillingItem('Dec 15, 2023', '\$299.00', 'Pro Plan'),
                    _buildBillingItem('Nov 15, 2023', '\$99.00', 'Basic Plan'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSizes.xl),
            // Subscribe Button
            PrimaryButton(
              text: 'Subscribe to ${selectedPlan['name']} Plan',
              onPressed: _handleSubscribe,
              isLoading: isLoading,
            ),
            const SizedBox(height: AppSizes.md),
            Text(
              'By subscribing, you agree to our Terms of Service and Privacy Policy',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSizes.xl),
          ],
        ),
      ),
    );
  }

  Widget _buildPlanCard(Map<String, dynamic> plan) {
    final isSelected = plan['id'] == selectedPlanId;
    final isCurrent = plan['id'] == currentPlan['id'];

    return Card(
      margin: const EdgeInsets.only(bottom: AppSizes.md),
      color: isSelected ? AppColors.primary.withOpacity(0.05) : null,
      shape: isSelected
          ? RoundedRectangleBorder(
              side: BorderSide(color: AppColors.primary, width: 2),
              borderRadius: BorderRadius.circular(AppSizes.cardRadius),
            )
          : null,
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  plan['name'],
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? AppColors.primary : AppColors.textPrimary,
                  ),
                ),
                if (isCurrent)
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
                      'Current',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.success,
                      ),
                    ),
                  )
                else if (plan['recommended'])
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSizes.sm,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.warning.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(AppSizes.radiusXs),
                    ),
                    child: const Text(
                      'Recommended',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.warning,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: AppSizes.sm),
            Text(
              '\$${plan['price']}/${plan['period']}',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppSizes.lg),
            ...(plan['features'] as List<dynamic>)
                .map(
                  (feature) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSizes.sm),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.check_circle,
                          size: 16,
                          color: AppColors.success,
                        ),
                        const SizedBox(width: AppSizes.sm),
                        Expanded(
                          child: Text(
                            feature.toString(),
                            style: const TextStyle(fontSize: 14),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
            const SizedBox(height: AppSizes.lg),
            if (isCurrent)
              const SecondaryButton(
                text: 'Current Plan',
                onPressed: null,
              )
            else
              PrimaryButton(
                text: 'Select Plan',
                onPressed: () {
                  setState(() => selectedPlanId = plan['id']);
                },
                backgroundColor: isSelected ? AppColors.primary : null,
              ),
          ],
        ),
      ),
    );
  }

  DataRow _buildFeatureRow(String feature, String basic, String pro, String enterprise) {
    return DataRow(
      cells: [
        DataCell(Text(feature)),
        DataCell(Text(basic)),
        DataCell(Text(pro)),
        DataCell(Text(enterprise)),
      ],
    );
  }

  Widget _buildBillingItem(String date, String amount, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.md),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                date,
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              Text(
                description,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          Text(
            amount,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}