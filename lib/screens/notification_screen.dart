import 'package:flutter/material.dart';
import '../constants.dart';
import '../widgets/custom_info.dart';

// The Notifications tab: 20 notifications built from a list
// with ListView.builder.

// The data for one notification: who did it, which post it is about,
// what happened, and when.
class NotificationData {
  const NotificationData({
    required this.name,
    required this.post,
    required this.description,
    required this.time,
    this.imageUrl,
  });

  final String name;
  final String post;
  final String description;
  final String time;

  // An asset path or a network URL. Empty or null shows a person icon.
  final String? imageUrl;
}

// 20 notifications, newest first.
const List<NotificationData> sampleNotifications = [
  NotificationData(
    name: 'John Paul Dela Cruz',
    post: 'Good morning everyone! Have a great day ahead.',
    description: 'liked your post.',
    time: '5m',
    imageUrl: AppImages.johnPaulAvatar,
  ),
  NotificationData(
    name: 'Trisha Neverio',
    imageUrl: AppImages.trishaAvatar,
    post: 'Good morning everyone! Have a great day ahead.',
    description: 'commented: "Good morning too!"',
    time: '12m',
  ),
  NotificationData(
    name: 'Yagoda Maratas',
    imageUrl: AppImages.yagodaAvatar,
    post: 'Good morning everyone! Have a great day ahead.',
    description: 'shared your post.',
    time: '30m',
  ),
  NotificationData(
    name: 'John Paul Dela Cruz',
    post: 'New Profile Picture! What do you think?',
    description: 'added a new photo.',
    time: '8h',
    imageUrl: AppImages.johnPaulAvatar,
  ),
  NotificationData(
    name: 'Angelique Tenoso',
    imageUrl: AppImages.angeliqueAvatar,
    post: 'New Profile Picture! What do you think?',
    description: 'commented: "Looking good, JP!"',
    time: '8h',
  ),
  NotificationData(
    name: 'Trisha Neverio',
    imageUrl: AppImages.trishaAvatar,
    post: 'Can\'t sleep. Anyone else still up?',
    description: 'posted a new status.',
    time: '21h',
  ),
  NotificationData(
    name: 'Mika Manimbo',
    imageUrl: AppImages.mikaAvatar,
    post: 'May Larper sa baba!',
    description: 'reacted to your post.',
    time: '1d',
  ),
  NotificationData(
    name: 'Nessy Lagudgud',
    imageUrl: AppImages.nessyAvatar,
    post: 'May Larper sa baba!',
    description: 'commented: "Sino yan? Haha"',
    time: '1d',
  ),
  NotificationData(
    name: 'John Paul Dela Cruz',
    post: 'May Larper sa baba!',
    description: 'tagged you in a comment.',
    time: '1d',
    imageUrl: AppImages.johnPaulAvatar,
  ),
  NotificationData(
    name: 'Yagoda Maratas',
    imageUrl: AppImages.yagodaAvatar,
    post: 'Movie night this Friday! Who wants to join?',
    description: 'invited you to movie night.',
    time: '2d',
  ),
  NotificationData(
    name: 'Trisha Neverio',
    imageUrl: AppImages.trishaAvatar,
    post: 'Movie night this Friday! Who wants to join?',
    description: 'is going to movie night.',
    time: '2d',
  ),
  NotificationData(
    name: 'Ceejhay Caponga',
    imageUrl: AppImages.ceejhayAvatar,
    post: 'Coffee first, then everything else. Have a good week!',
    description: 'posted a new photo.',
    time: '2d',
  ),
  NotificationData(
    name: 'Eunich John Sese',
    imageUrl: AppImages.eunichAvatar,
    post: 'Coffee first, then everything else. Have a good week!',
    description: 'liked a post you commented on.',
    time: '2d',
  ),
  NotificationData(
    name: 'Ivan Alonsagay',
    post: 'Enjoying the long weekend. Rest well everyone!',
    description: 'posted a new status.',
    time: '3d',
    imageUrl: AppImages.ivanAvatar,
  ),
  NotificationData(
    name: 'Angelique Tenoso',
    imageUrl: AppImages.angeliqueAvatar,
    post: 'Enjoying the long weekend. Rest well everyone!',
    description: 'shared Ivan\'s post.',
    time: '3d',
  ),
  NotificationData(
    name: 'Eunich John Sese',
    imageUrl: AppImages.eunichAvatar,
    post: 'Finally finished everything on my to-do list!',
    description: 'posted a new status.',
    time: '4d',
  ),
  NotificationData(
    name: 'Yagoda Maratas',
    imageUrl: AppImages.yagodaAvatar,
    post: 'Finally finished everything on my to-do list!',
    description: 'commented: "Nice! Time to relax."',
    time: '4d',
  ),
  NotificationData(
    name: 'Nessy Lagudgud',
    imageUrl: AppImages.nessyAvatar,
    post: 'Weekend road trip photos coming soon.',
    description: 'posted a new photo.',
    time: '5d',
  ),
  NotificationData(
    name: 'Mika Manimbo',
    imageUrl: AppImages.mikaAvatar,
    post: 'Hello everyone! This is my first post.',
    description: 'liked your post.',
    time: '6d',
  ),
  NotificationData(
    name: 'Angelique Tenoso',
    imageUrl: AppImages.angeliqueAvatar,
    post: 'Hello everyone! This is my first post.',
    description: 'sent you a friend request.',
    time: '6d',
  ),
];

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: sampleNotifications.length,
      itemBuilder: (context, index) {
        final notification = sampleNotifications[index];
        return CustomInfo(
          name: notification.name,
          post: 'Posted: ${notification.post}',
          description: notification.description,
          imageUrl: notification.imageUrl,
          time: notification.time,
        );
      },
    );
  }
}
