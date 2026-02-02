class JobModel {
  final String id;
  final String title;
  final String company;
  final String location;
  final String type; // 'full_time', 'part_time', 'contract', 'remote', 'hybrid'
  final List<String> tags;
  final double salary;
  final String currency;
  final String description;
  final List<String> requirements;
  final List<String> benefits;
  final DateTime postedDate;
  final String companyLogo;
  final bool isRemote;
  final String experienceLevel; // 'entry', 'mid', 'senior', 'executive'
  final String
  category; // 'tech', 'design', 'marketing', 'finance', 'hr', 'sales'

  JobModel({
    required this.id,
    required this.title,
    required this.company,
    required this.location,
    required this.type,
    required this.tags,
    required this.salary,
    required this.currency,
    required this.description,
    required this.requirements,
    required this.benefits,
    required this.postedDate,
    required this.companyLogo,
    required this.isRemote,
    required this.experienceLevel,
    required this.category,
  });

  // Demo job data
  static List<JobModel> get demoJobs => [
    JobModel(
      id: '1',
      title: 'Senior Flutter Developer',
      company: 'TechCorp Inc.',
      location: 'San Francisco, CA',
      type: 'full_time',
      tags: ['Flutter', 'Dart', 'Mobile', 'Firebase'],
      salary: 120000,
      currency: 'USD',
      description:
          'We are looking for an experienced Flutter Developer to join our mobile team...',
      requirements: [
        '3+ years of Flutter experience',
        'Strong understanding of Dart',
        'Experience with Firebase',
        'Knowledge of state management',
      ],
      benefits: [
        'Health insurance',
        'Remote work options',
        'Stock options',
        'Learning budget',
      ],
      postedDate: DateTime.now().subtract(const Duration(days: 2)),
      companyLogo: 'assets/logos/google.png',
      isRemote: true,
      experienceLevel: 'senior',
      category: 'tech',
    ),
    JobModel(
      id: '2',
      title: 'UI/UX Designer',
      company: 'Creative Agency',
      location: 'New York, NY',
      type: 'full_time',
      tags: ['Figma', 'Adobe XD', 'Prototyping', 'User Research'],
      salary: 95000,
      currency: 'USD',
      description: 'Join our design team to create amazing user experiences...',
      requirements: [
        '2+ years of UI/UX experience',
        'Proficient in Figma',
        'Portfolio required',
        'Understanding of design systems',
      ],
      benefits: [
        'Flexible hours',
        'Creative freedom',
        'Conference budget',
        'Team retreats',
      ],
      postedDate: DateTime.now().subtract(const Duration(days: 5)),
      companyLogo: 'assets/logos/apple.png',
      isRemote: false,
      experienceLevel: 'mid',
      category: 'design',
    ),
    JobModel(
      id: '3',
      title: 'Digital Marketing Manager',
      company: 'Growth Hackers',
      location: 'Remote',
      type: 'full_time',
      tags: ['SEO', 'SEM', 'Social Media', 'Analytics'],
      salary: 85000,
      currency: 'USD',
      description:
          'Lead our digital marketing efforts and drive user acquisition...',
      requirements: [
        '4+ years of digital marketing experience',
        'Experience with Google Analytics',
        'SEO/SEM expertise',
        'Team management skills',
      ],
      benefits: [
        'Full remote work',
        'Performance bonuses',
        'Marketing budget',
        'Professional development',
      ],
      postedDate: DateTime.now().subtract(const Duration(days: 1)),
      companyLogo: 'assets/logos/microsoft.png',
      isRemote: true,
      experienceLevel: 'mid',
      category: 'marketing',
    ),
  ];
}
