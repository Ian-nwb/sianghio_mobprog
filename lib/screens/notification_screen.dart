import 'package:flutter/material.dart';
import '../widgets/notification.dart';

// The Notifications tab: 20 notifications built from a list
// with ListView.builder.

class NotificationData {
  const NotificationData({
    required this.name,
    required this.post,
    required this.description,
    this.avatarAsset,
  });

  final String name;
  final String post;
  final String description;
  final String? avatarAsset;
}

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  // 20 notifications
  static final List<NotificationData> _notifications = List.generate(
    20,
    (index) => const NotificationData(
      name: 'John Paul Dela Cruz',
      post: 'New Profile Picture! What do you think?',
      description: 'John Paul Dela Cruz shared a new post.',
      avatarAsset: 'assets/images/avatar2.png',
    ),
  );

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _notifications.length,
      itemBuilder: (context, index) {
        final notification = _notifications[index];
        return NotificationItem(
          name: notification.name,
          post: notification.post,
          description: notification.description,
          avatarAsset: notification.avatarAsset,
        );
      },
    );
  }
}
