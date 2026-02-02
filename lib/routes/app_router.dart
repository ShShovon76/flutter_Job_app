import 'package:flutter/material.dart';
import 'package:job_app/features/auth/presentation/splash_screen.dart';
import 'package:job_app/features/auth/presentation/login_screen.dart';
import 'package:job_app/features/auth/presentation/register_screen.dart';
import 'package:job_app/features/auth/presentation/role_selection_screen.dart';
import 'package:job_app/features/auth/presentation/forgot_password_screen.dart';
import 'package:job_app/features/employer/presentation/settings/employer_notifications_screen.dart';
import 'package:job_app/features/employer/presentation/settings/employer_settings_screen.dart';
import 'package:job_app/features/employer/presentation/settings/subscription_screen.dart';
import 'package:job_app/features/job_seeker/presentation/shell/job_seeker_shell.dart';
import 'package:job_app/features/job_seeker/presentation/home/job_feed_screen.dart';
import 'package:job_app/features/job_seeker/presentation/job/job_details_screen.dart';
import 'package:job_app/features/job_seeker/presentation/profile/profile_screen.dart';
import 'package:job_app/features/employer/presentation/shell/employer_shell.dart';
import 'package:job_app/features/employer/presentation/dashboard/employer_dashboard_screen.dart';
import 'package:job_app/features/chat/presentation/chat_list_screen.dart';
import 'package:job_app/features/job_seeker/presentation/search/job_search_screen.dart';
import 'package:job_app/features/job_seeker/presentation/search/filter_screen.dart';
import 'package:job_app/features/job_seeker/presentation/job/saved_jobs_screen.dart';
import 'package:job_app/features/job_seeker/presentation/job/apply_job_screen.dart';
import 'package:job_app/features/job_seeker/presentation/tracking/applied_jobs_screen.dart';
import 'package:job_app/features/job_seeker/presentation/tracking/application_status_screen.dart';
import 'package:job_app/features/job_seeker/presentation/tracking/interview_schedule_screen.dart';
import 'package:job_app/features/job_seeker/presentation/profile/edit_profile_screen.dart';
import 'package:job_app/features/job_seeker/presentation/profile/resume_upload_screen.dart';
import 'package:job_app/features/job_seeker/presentation/profile/skills_screen.dart';
import 'package:job_app/features/job_seeker/presentation/profile/education_screen.dart';
import 'package:job_app/features/job_seeker/presentation/profile/experience_screen.dart';
import 'package:job_app/features/job_seeker/presentation/settings/notifications_screen.dart';
import 'package:job_app/features/job_seeker/presentation/settings/settings_screen.dart';

import 'package:job_app/features/employer/presentation/jobs/job_list_screen.dart';
import 'package:job_app/features/employer/presentation/jobs/post_job_screen.dart';
import 'package:job_app/features/employer/presentation/jobs/edit_job_screen.dart';
import 'package:job_app/features/employer/presentation/candidates/applicants_list_screen.dart';
import 'package:job_app/features/employer/presentation/candidates/candidate_profile_screen.dart';
import 'package:job_app/features/employer/presentation/company/company_profile_screen.dart';
import 'package:job_app/features/employer/presentation/company/edit_company_profile_screen.dart';

import 'route_names.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case RouteNames.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case RouteNames.register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());

      case RouteNames.roleSelection:
        return MaterialPageRoute(builder: (_) => const RoleSelectionScreen());

      case RouteNames.forgotPassword:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());

      case RouteNames.jobSeekerShell:
        return MaterialPageRoute(builder: (_) => const JobSeekerShell());

      case RouteNames.jobFeed:
        return MaterialPageRoute(builder: (_) => const JobFeedScreen());

      case RouteNames.jobDetails:
        final jobId = settings.arguments as String?;
        return MaterialPageRoute(
          builder: (_) => JobDetailsScreen(jobId: jobId ?? '1'),
        );

      case RouteNames.profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());

      case RouteNames.employerShell:
        return MaterialPageRoute(builder: (_) => const EmployerShell());

      case RouteNames.employerDashboard:
        return MaterialPageRoute(
          builder: (_) => const EmployerDashboardScreen(),
        );

      case RouteNames.chatList:
        return MaterialPageRoute(builder: (_) => const ChatListScreen());
      case RouteNames.jobSearch:
        return MaterialPageRoute(builder: (_) => const JobSearchScreen());
      case RouteNames.filters:
        return MaterialPageRoute(builder: (_) => const FilterScreen());
      case RouteNames.savedJobs:
        return MaterialPageRoute(builder: (_) => const SavedJobsScreen());
      case RouteNames.applyJob:
        final jobId = settings.arguments as String?;
        return MaterialPageRoute(
          builder: (_) => ApplyJobScreen(jobId: jobId ?? '1'),
        );
      case RouteNames.appliedJobs:
        return MaterialPageRoute(builder: (_) => const AppliedJobsScreen());
      case RouteNames.applicationStatus:
        final applicationId = settings.arguments as String?;
        return MaterialPageRoute(
          builder: (_) =>
              ApplicationStatusScreen(applicationId: applicationId ?? '1'),
        );
      case RouteNames.interviewSchedule:
        return MaterialPageRoute(
          builder: (_) => const InterviewScheduleScreen(),
        );
      case RouteNames.editProfile:
        return MaterialPageRoute(builder: (_) => const EditProfileScreen());
      case RouteNames.resumeUpload:
        return MaterialPageRoute(builder: (_) => const ResumeUploadScreen());
      case RouteNames.skills:
        return MaterialPageRoute(builder: (_) => const SkillsScreen());
      case RouteNames.education:
        return MaterialPageRoute(builder: (_) => const EducationScreen());
      case RouteNames.experience:
        return MaterialPageRoute(builder: (_) => const ExperienceScreen());
      case RouteNames.notifications:
        return MaterialPageRoute(builder: (_) => const NotificationsScreen());
      case RouteNames.settings:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());

        case RouteNames.jobList:
  return MaterialPageRoute(builder: (_) => const JobListScreen());
case RouteNames.postJob:
  return MaterialPageRoute(builder: (_) => const PostJobScreen());
case RouteNames.editJob:
  final jobId = settings.arguments as String?;
  return MaterialPageRoute(
    builder: (_) => EditJobScreen(jobId: jobId ?? '101'),
  );
case RouteNames.applicantsList:
  final jobId = settings.arguments as String?;
  return MaterialPageRoute(
    builder: (_) => ApplicantsListScreen(jobId: jobId),
  );
case RouteNames.candidateProfile:
  final candidateId = settings.arguments as String?;
  return MaterialPageRoute(
    builder: (_) => CandidateProfileScreen(
      candidateId: candidateId ?? '1',
    ),
  );
case RouteNames.companyProfile:
  return MaterialPageRoute(builder: (_) => const CompanyProfileScreen());
case RouteNames.editCompanyProfile:
  return MaterialPageRoute(builder: (_) => const EditCompanyProfileScreen());
case RouteNames.subscription:
  return MaterialPageRoute(builder: (_) => const SubscriptionScreen());
case RouteNames.employerNotifications:
  return MaterialPageRoute(builder: (_) => const EmployerNotificationsScreen());
case RouteNames.employerSettings:
  return MaterialPageRoute(builder: (_) => const EmployerSettingsScreen());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
