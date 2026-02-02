import 'package:job_app/models/job_model.dart';
import 'package:job_app/models/application_model.dart';
import 'package:job_app/models/user_model.dart';

class DemoDataService {
  // Demo Jobs
  static List<JobModel> get demoJobs => [
    JobModel(
      id: '1',
      title: 'Senior Flutter Developer',
      company: 'TechCorp Inc.',
      location: 'San Francisco, CA',
      type: 'full_time',
      tags: ['Flutter', 'Dart', 'Mobile', 'Firebase', 'Provider'],
      salary: 120000,
      currency: 'USD',
      description: 'We are looking for an experienced Flutter Developer to join our mobile team. You will be responsible for building and maintaining our flagship mobile applications.',
      requirements: [
        '3+ years of Flutter experience',
        'Strong understanding of Dart',
        'Experience with Firebase',
        'Knowledge of state management (Provider/Bloc)',
        'Experience with REST APIs',
        'Familiarity with Git',
      ],
      benefits: [
        'Health insurance',
        'Remote work options',
        'Stock options',
        'Learning budget',
        'Flexible hours',
        'Annual bonus',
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
      tags: ['Figma', 'Adobe XD', 'Prototyping', 'User Research', 'Wireframing'],
      salary: 95000,
      currency: 'USD',
      description: 'Join our design team to create amazing user experiences for our clients. You will work on web and mobile applications.',
      requirements: [
        '2+ years of UI/UX experience',
        'Proficient in Figma',
        'Portfolio required',
        'Understanding of design systems',
        'Experience with user testing',
      ],
      benefits: [
        'Flexible hours',
        'Creative freedom',
        'Conference budget',
        'Team retreats',
        'Latest hardware',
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
      tags: ['SEO', 'SEM', 'Social Media', 'Analytics', 'Content Marketing'],
      salary: 85000,
      currency: 'USD',
      description: 'Lead our digital marketing efforts and drive user acquisition through various channels.',
      requirements: [
        '4+ years of digital marketing experience',
        'Experience with Google Analytics',
        'SEO/SEM expertise',
        'Team management skills',
        'Content strategy experience',
      ],
      benefits: [
        'Full remote work',
        'Performance bonuses',
        'Marketing budget',
        'Professional development',
        'Quarterly bonuses',
      ],
      postedDate: DateTime.now().subtract(const Duration(days: 1)),
      companyLogo: 'assets/logos/microsoft.png',
      isRemote: true,
      experienceLevel: 'mid',
      category: 'marketing',
    ),
    JobModel(
      id: '4',
      title: 'Backend Developer',
      company: 'Cloud Systems',
      location: 'Austin, TX',
      type: 'full_time',
      tags: ['Node.js', 'Python', 'AWS', 'MongoDB', 'Docker'],
      salary: 110000,
      currency: 'USD',
      description: 'Build scalable backend systems and APIs for our cloud platform.',
      requirements: [
        '3+ years of backend development',
        'Experience with Node.js/Python',
        'Knowledge of AWS services',
        'Database design experience',
        'API development skills',
      ],
      benefits: [
        'Stock options',
        'Health insurance',
        'Remote work options',
        'Conference attendance',
        'Gym membership',
      ],
      postedDate: DateTime.now().subtract(const Duration(days: 3)),
      companyLogo: 'assets/logos/amazon.png',
      isRemote: true,
      experienceLevel: 'senior',
      category: 'tech',
    ),
    JobModel(
      id: '5',
      title: 'Product Manager',
      company: 'Innovation Labs',
      location: 'Boston, MA',
      type: 'full_time',
      tags: ['Product Strategy', 'Roadmapping', 'Agile', 'User Research', 'Analytics'],
      salary: 130000,
      currency: 'USD',
      description: 'Lead product development from conception to launch, working with cross-functional teams.',
      requirements: [
        '5+ years of product management',
        'Experience with Agile methodologies',
        'Strong analytical skills',
        'User research experience',
        'Team leadership',
      ],
      benefits: [
        'Competitive salary',
        'Equity package',
        'Health benefits',
        'Learning stipend',
        'Flexible PTO',
      ],
      postedDate: DateTime.now().subtract(const Duration(days: 7)),
      companyLogo: 'assets/logos/facebook.png',
      isRemote: false,
      experienceLevel: 'senior',
      category: 'management',
    ),
  ];

  // Demo Applications
  static List<ApplicationModel> get demoApplications => [
    ApplicationModel(
      id: '1',
      jobId: '1',
      jobTitle: 'Senior Flutter Developer',
      company: 'TechCorp Inc.',
      appliedDate: DateTime.now().subtract(const Duration(days: 5)),
      status: 'interview',
      interviewDate: DateTime.now().add(const Duration(days: 2)),
      notes: 'Technical interview scheduled',
    ),
    ApplicationModel(
      id: '2',
      jobId: '2',
      jobTitle: 'UI/UX Designer',
      company: 'Creative Agency',
      appliedDate: DateTime.now().subtract(const Duration(days: 10)),
      status: 'shortlisted',
      notes: 'Portfolio review completed',
    ),
    ApplicationModel(
      id: '3',
      jobId: '3',
      jobTitle: 'Digital Marketing Manager',
      company: 'Growth Hackers',
      appliedDate: DateTime.now().subtract(const Duration(days: 3)),
      status: 'review',
      notes: 'Application under review',
    ),
    ApplicationModel(
      id: '4',
      jobId: '4',
      jobTitle: 'Backend Developer',
      company: 'Cloud Systems',
      appliedDate: DateTime.now().subtract(const Duration(days: 15)),
      status: 'rejected',
      notes: 'Position filled internally',
    ),
    ApplicationModel(
      id: '5',
      jobId: '5',
      jobTitle: 'Product Manager',
      company: 'Innovation Labs',
      appliedDate: DateTime.now().subtract(const Duration(days: 20)),
      status: 'hired',
      notes: 'Offer accepted, starting next month',
    ),
  ];

  // Demo User Profile
  static UserModel get demoUser => UserModel(
    id: '1',
    email: 'john.doe@example.com',
    fullName: 'John Doe',
    role: 'job_seeker',
    profileImage: null,
    isEmailVerified: true,
    createdAt: DateTime(2024, 1, 1),
  );

  // Demo Skills
  static List<String> get demoSkills => [
    'Flutter',
    'Dart',
    'Firebase',
    'REST APIs',
    'Git',
    'Mobile Development',
    'UI/UX Design',
    'Agile Methodologies',
    'Problem Solving',
    'Team Collaboration',
  ];

  // Demo Education
  static List<Education> get demoEducation => [
    Education(
      id: '1',
      institution: 'Stanford University',
      degree: 'Master of Computer Science',
      field: 'Computer Science',
      startDate: DateTime(2018, 9),
      endDate: DateTime(2020, 6),
      gpa: '3.8',
      description: 'Specialized in Mobile Development and AI',
    ),
    Education(
      id: '2',
      institution: 'MIT',
      degree: 'Bachelor of Science',
      field: 'Software Engineering',
      startDate: DateTime(2014, 9),
      endDate: DateTime(2018, 6),
      gpa: '3.9',
      description: 'Graduated with Honors',
    ),
  ];

  // Demo Experience
  static List<Experience> get demoExperience => [
    Experience(
      id: '1',
      company: 'TechCorp Inc.',
      position: 'Senior Mobile Developer',
      startDate: DateTime(2021, 3),
      endDate: null,
      currentlyWorking: true,
      description: 'Led mobile team, developed Flutter applications with 100k+ users',
    ),
    Experience(
      id: '2',
      company: 'StartupX',
      position: 'Flutter Developer',
      startDate: DateTime(2020, 7),
      endDate: DateTime(2021, 2),
      currentlyWorking: false,
      description: 'Built mobile apps from scratch, worked on 3 successful projects',
    ),
  ];
}

// Education Model
class Education {
  final String id;
  final String institution;
  final String degree;
  final String field;
  final DateTime startDate;
  final DateTime? endDate;
  final String? gpa;
  final String? description;

  Education({
    required this.id,
    required this.institution,
    required this.degree,
    required this.field,
    required this.startDate,
    this.endDate,
    this.gpa,
    this.description,
  });
}

// Experience Model
class Experience {
  final String id;
  final String company;
  final String position;
  final DateTime startDate;
  final DateTime? endDate;
  final bool currentlyWorking;
  final String description;

  Experience({
    required this.id,
    required this.company,
    required this.position,
    required this.startDate,
    this.endDate,
    required this.currentlyWorking,
    required this.description,
  });
}