import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../widgets/notification.dart';

// The Notifications tab: 20 notifications built from a list
// with ListView.builder.

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: sampleNotifications.length,
      itemBuilder: (context, index) {
        return NotificationItem(notification: sampleNotifications[index]);
      },
    );
  }
}
