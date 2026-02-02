import 'package:flutter/material.dart';
import 'package:job_app/core/constants/app_colors.dart';
import 'package:job_app/core/constants/app_sizes.dart';
import 'package:job_app/models/job_model.dart';
import 'package:job_app/routes/route_names.dart';
import 'package:job_app/shared/widgets/cards/job_card.dart';

class JobFeedScreen extends StatelessWidget {
  const JobFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Job Feed'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, RouteNames.chatList);
            },
            icon: const Icon(Icons.chat_outlined),
          ),
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, RouteNames.notifications);
            },
            icon: const Icon(Icons.notifications_outlined),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Section
              Container(
                padding: const EdgeInsets.all(AppSizes.lg),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(AppSizes.cardRadius),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hello, John!',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textInverse,
                            ),
                          ),
                          const SizedBox(height: AppSizes.sm),
                          Text(
                            'Find your dream job today',
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.textInverse.withOpacity(0.9),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSizes.lg),
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Icon(
                        Icons.person,
                        size: 32,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSizes.xl),
              // Featured Jobs
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Featured Jobs',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text('See All'),
                  ),
                ],
              ),
              const SizedBox(height: AppSizes.md),
              // Job Cards
              ...JobModel.demoJobs.map(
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
              const SizedBox(height: AppSizes.xl),
              // Popular Companies
              Text(
                'Popular Companies',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: AppSizes.md),
              SizedBox(
                height: 100,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildCompanyCard('Google', 'assets/logos/google.png'),
                    _buildCompanyCard('Apple', 'assets/logos/apple.png'),
                    _buildCompanyCard('Microsoft', 'assets/logos/microsoft.png'),
                    _buildCompanyCard('Amazon', 'assets/logos/amazon.png'),
                    _buildCompanyCard('Facebook', 'assets/logos/facebook.png'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCompanyCard(String name, String logo) {
    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: AppSizes.md),
      padding: const EdgeInsets.all(AppSizes.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            logo,
            width: 40,
            height: 40,
          ),
          const SizedBox(height: AppSizes.sm),
          Text(
            name,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}