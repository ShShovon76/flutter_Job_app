import 'package:flutter/material.dart';
import 'package:job_app/core/constants/app_colors.dart';
import 'package:job_app/core/constants/app_sizes.dart';
import 'package:job_app/routes/route_names.dart';
import 'package:job_app/shared/services/demo_data_service.dart';
import 'package:job_app/shared/widgets/buttons/primary_button.dart';
import 'package:job_app/shared/widgets/cards/job_card.dart';
import 'package:job_app/shared/widgets/inputs/search_field.dart';

class JobSearchScreen extends StatefulWidget {
  const JobSearchScreen({super.key});

  @override
  State<JobSearchScreen> createState() => _JobSearchScreenState();
}

class _JobSearchScreenState extends State<JobSearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<String> selectedFilters = [];
  List<String> recentSearches = ['Flutter Developer', 'Remote', 'UI Designer'];

  final List<Map<String, dynamic>> filterOptions = [
    {'label': 'Remote', 'value': 'remote'},
    {'label': 'Full Time', 'value': 'full_time'},
    {'label': 'Part Time', 'value': 'part_time'},
    {'label': 'Contract', 'value': 'contract'},
    {'label': 'Entry Level', 'value': 'entry'},
    {'label': 'Senior Level', 'value': 'senior'},
    {'label': 'Tech', 'value': 'tech'},
    {'label': 'Design', 'value': 'design'},
    {'label': 'Marketing', 'value': 'marketing'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Jobs'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, RouteNames.filters);
            },
            icon: const Icon(Icons.filter_list),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(AppSizes.md),
            child: SearchField(
              controller: _searchController,
              hintText: 'Search jobs, companies, or skills',
              onSubmitted: (value) {
                if (value.isNotEmpty) {
                  setState(() {
                    if (!recentSearches.contains(value)) {
                      recentSearches.insert(0, value);
                    }
                  });
                }
              },
            ),
          ),
          // Filters Chips
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.md),
              children: filterOptions
                  .map(
                    (filter) => Padding(
                      padding: const EdgeInsets.only(right: AppSizes.sm),
                      child: FilterChip(
                        label: Text(filter['label']),
                        selected: selectedFilters.contains(filter['value']),
                        onSelected: (selected) {
                          setState(() {
                            if (selected) {
                              selectedFilters.add(filter['value']);
                            } else {
                              selectedFilters.remove(filter['value']);
                            }
                          });
                        },
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          // Clear Filters Button
          if (selectedFilters.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.md,
                vertical: AppSizes.sm,
              ),
              child: Row(
                children: [
                  Text(
                    '${selectedFilters.length} filter(s) applied',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () {
                      setState(() => selectedFilters.clear());
                    },
                    child: const Text('Clear All'),
                  ),
                ],
              ),
            ),
          const Divider(height: 1),
          Expanded(
            child: CustomScrollView(
              slivers: [
                // Recent Searches
                if (recentSearches.isNotEmpty && _searchController.text.isEmpty)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSizes.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Recent Searches',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  setState(() => recentSearches.clear());
                                },
                                child: const Text('Clear All'),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSizes.sm),
                          Wrap(
                            spacing: AppSizes.sm,
                            runSpacing: AppSizes.sm,
                            children: recentSearches
                                .map(
                                  (search) => ActionChip(
                                    label: Text(search),
                                    onPressed: () {
                                      _searchController.text = search;
                                      setState(() {});
                                    },
                                    avatar: const Icon(Icons.history, size: 16),
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                // Popular Categories
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSizes.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Popular Categories',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: AppSizes.md),
                        GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: 3,
                          crossAxisSpacing: AppSizes.sm,
                          mainAxisSpacing: AppSizes.sm,
                          childAspectRatio: 1.2,
                          children: [
                            _buildCategoryCard('Tech', '100+ jobs', Icons.code),
                            _buildCategoryCard(
                              'Design',
                              '50+ jobs',
                              Icons.design_services,
                            ),
                            _buildCategoryCard(
                              'Marketing',
                              '75+ jobs',
                              Icons.analytics,
                            ),
                            _buildCategoryCard(
                              'Finance',
                              '60+ jobs',
                              Icons.attach_money,
                            ),
                            _buildCategoryCard('HR', '40+ jobs', Icons.people),
                            _buildCategoryCard(
                              'Sales',
                              '55+ jobs',
                              Icons.shopping_cart,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                // Job Results
                SliverPadding(
                  padding: const EdgeInsets.all(AppSizes.md),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final job = DemoDataService.demoJobs[index];
                      return JobCard(
                        job: job,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            RouteNames.jobDetails,
                            arguments: job.id,
                          );
                        },
                      );
                    }, childCount: DemoDataService.demoJobs.length),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(String title, String subtitle, IconData icon) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        onTap: () {
          _searchController.text = title;
          setState(() {});
        },
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.sm),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 20, color: AppColors.primary),
              const SizedBox(height: AppSizes.sm),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppSizes.xs),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 10,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
