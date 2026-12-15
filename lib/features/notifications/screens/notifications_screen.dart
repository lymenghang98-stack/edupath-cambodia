import 'package:flutter/material.dart';
import 'package:mobile_app/features/notifications/widgets/notification_card.dart';
import 'package:mobile_app/features/notifications/widgets/notification_header.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> notifications = [
      {
        'category': 'New Scholarship',
        'title': 'Techo Digital Talent 2026 Open',
        'description': 'Applications for 100% tuition grants at CADT are now open until May 15.',
        'time': '2 hours ago',
        'icon': Icons.workspace_premium_outlined,
        'color': const Color(0xFF22C55E),
        'unread': true,
      },
      {
        'category': 'Deadline Reminder',
        'title': 'ITC Entrance Exam Registration',
        'description':
            'Submit your BacII transcript before Friday to confirm your seat.',
        'time': 'Yesterday',
        'icon': Icons.access_time,
        'color': const Color(0xFFF59E0B),
        'unread': true,
      },
      {
        'category': 'Application Update',
        'title': 'RUPP Inquiry Received',
        'description': 'Admissions office will reply within 2 business days.',
        'time': '3 days ago',
        'icon': Icons.assignment_turned_in_outlined,
        'color': const Color(0xFF6366F1),
        'unread': false,
      },
      {
        'category': 'New TVET Program',
        'title': 'Free Solar & Electrical Cohort',
        'description': 'NPIC opened 40 new seats in Phnom Penh for May 2026.',
        'time': '1 week ago',
        'icon': Icons.construction_outlined,
        'color': const Color(0xFF8B5CF6),
        'unread': false,
      },
    ];

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const NotificationHeader(),
              const SizedBox(height: 20),

              Expanded(
                child: ListView.separated(
                  itemCount: notifications.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final item = notifications[index];

                    return NotificationCard(
                      category: item['category'],
                      title: item['title'],
                      description: item['description'],
                      time: item['time'],
                      icon: item['icon'],
                      color: item['color'],
                      unread: item['unread'],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
