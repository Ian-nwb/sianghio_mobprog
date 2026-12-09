import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../models/notification_data.dart';
import 'custom_text.dart';

// One notification: avatar, name, "Posted: <post>", the description,
// and how long ago it happened.

class NotificationItem extends StatelessWidget {
  const NotificationItem({super.key, required this.notification});

  final NotificationData notification;

  @override
  Widget build(BuildContext context) {
    final avatar = notification.avatarAsset;

    return Card(
      margin: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
      color: AppColors.white,
      child: ListTile(
        leading: CircleAvatar(
          radius: 22.r,
          backgroundColor: AppColors.primaryLight,
          backgroundImage: avatar != null ? AssetImage(avatar) : null,
          child: avatar == null
              ? const Icon(Icons.person, color: AppColors.primary)
              : null,
        ),
        title: CustomText(text: notification.name, fontWeight: FontWeight.bold),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Posted: ${notification.post}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 14.sp, color: AppColors.black),
            ),
            CustomText(
              text: notification.description,
              fontSize: 13,
              color: AppColors.grey,
            ),
          ],
        ),
        trailing: CustomText(
          text: notification.time,
          fontSize: 12,
          color: AppColors.grey,
        ),
        isThreeLine: true,
      ),
    );
  }
}
