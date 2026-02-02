class ApplicationModel {
  final String id;
  final String jobId;
  final String jobTitle;
  final String company;
  final DateTime appliedDate;
  final String status; // 'review', 'shortlisted', 'interview', 'rejected', 'hired'
  final DateTime? interviewDate;
  final String? notes;

  ApplicationModel({
    required this.id,
    required this.jobId,
    required this.jobTitle,
    required this.company,
    required this.appliedDate,
    required this.status,
    this.interviewDate,
    this.notes,
  });

  String get statusText {
    switch (status) {
      case 'review':
        return 'In Review';
      case 'shortlisted':
        return 'Shortlisted';
      case 'interview':
        return 'Interview';
      case 'rejected':
        return 'Rejected';
      case 'hired':
        return 'Hired';
      default:
        return 'Pending';
    }
  }
}