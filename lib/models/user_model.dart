class UserModel {
  final String id;
  final String email;
  final String fullName;
  final String role; // 'job_seeker', 'employer', 'admin'
  final String? profileImage;
  final bool isEmailVerified;
  final DateTime createdAt;
  
  UserModel({
    required this.id,
    required this.email,
    required this.fullName,
    required this.role,
    this.profileImage,
    required this.isEmailVerified,
    required this.createdAt,
  });
  
  // Demo user data
  static UserModel get demoJobSeeker => UserModel(
    id: '1',
    email: 'john.doe@example.com',
    fullName: 'John Doe',
    role: 'job_seeker',
    profileImage: null,
    isEmailVerified: true,
    createdAt: DateTime(2024, 1, 1),
  );
  
  static UserModel get demoEmployer => UserModel(
    id: '2',
    email: 'recruiter@techcorp.com',
    fullName: 'Sarah Johnson',
    role: 'employer',
    profileImage: null,
    isEmailVerified: true,
    createdAt: DateTime(2024, 1, 1),
  );
}