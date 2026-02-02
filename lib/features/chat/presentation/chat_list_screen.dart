import 'package:flutter/material.dart';
import 'package:job_app/core/constants/app_colors.dart';
import 'package:job_app/core/constants/app_sizes.dart';
import 'package:job_app/routes/route_names.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final chats = [
      {
        'name': 'Sarah Johnson',
        'lastMessage': 'Hi! Thanks for applying to our Flutter Developer position...',
        'time': '10:30 AM',
        'unread': true,
        'isEmployer': true,
      },
      {
        'name': 'TechCorp HR',
        'lastMessage': 'Your interview is scheduled for tomorrow at 2 PM',
        'time': 'Yesterday',
        'unread': false,
        'isEmployer': false,
      },
      {
        'name': 'Mike Wilson',
        'lastMessage': 'I have reviewed your resume and would like to discuss...',
        'time': '2 days ago',
        'unread': true,
        'isEmployer': true,
      },
      {
        'name': 'Google Recruiter',
        'lastMessage': 'Congratulations! You have been selected for the next round',
        'time': '1 week ago',
        'unread': false,
        'isEmployer': false,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Messages'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: chats.length,
        padding: const EdgeInsets.all(AppSizes.md),
        itemBuilder: (context, index) {
          final chat = chats[index];
          return Card(
            margin: const EdgeInsets.only(bottom: AppSizes.md),
            child: ListTile(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  RouteNames.chat,
                  arguments: chat['name'],
                );
              },
              leading: CircleAvatar(
                backgroundColor: chat['isEmployer'] as bool
                    ? AppColors.primary.withOpacity(0.1)
                    : AppColors.secondary.withOpacity(0.1),
                child: Text(
                  chat['name']!.toString().substring(0, 1),
                  style: TextStyle(
                    color: chat['isEmployer'] as bool
                        ? AppColors.primary
                        : AppColors.secondary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Row(
                children: [
                  Expanded(
                    child: Text(
                      chat['name']!.toString(),
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ),
                  Text(
                    chat['time']!.toString(),
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
              subtitle: Row(
                children: [
                  Expanded(
                    child: Text(
                      chat['lastMessage']!.toString(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: chat['unread'] as bool
                            ? AppColors.textPrimary
                            : AppColors.textSecondary,
                        fontWeight: chat['unread'] as bool
                            ? FontWeight.w500
                            : FontWeight.normal,
                      ),
                    ),
                  ),
                  if (chat['unread'] as bool)
                    Container(
                      width: 8,
                      height: 8,
                      margin: const EdgeInsets.only(left: 8),
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}