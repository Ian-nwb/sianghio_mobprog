import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../widgets/custom_info.dart';

// The Notifications tab: 20 notifications built from a list
// with ListView.builder.

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: sampleNotifications.length,
      itemBuilder: (context, index) {
        final notification = sampleNotifications[index];
        return CustomInfo(
          image: notification.avatar,
          title: notification.name,
          subtitle: 'Posted: ${notification.post}',
          detail: notification.description,
          trailing: notification.time,
        );
      },
    );
  }
}
