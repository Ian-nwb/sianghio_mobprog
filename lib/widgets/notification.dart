import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

// One notification: avatar, name, "Posted: <post>", and a description.

class NotificationItem extends StatelessWidget {
  const NotificationItem({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarAsset,
  });

  final String name;
  final String post;
  final String description;
  final String? avatarAsset;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
      color: AppColors.white,
      child: ListTile(
        leading: CircleAvatar(
          radius: 22.r,
          backgroundColor: AppColors.lightGrey,
          backgroundImage:
              avatarAsset != null ? AssetImage(avatarAsset!) : null,
          child: avatarAsset == null
              ? const Icon(Icons.person, color: AppColors.grey)
              : null,
        ),
        title: CustomText(text: name, fontWeight: FontWeight.bold),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(text: 'Posted: $post', fontSize: 14),
            CustomText(text: description, fontSize: 13, color: AppColors.grey),
          ],
        ),
        isThreeLine: true,
      ),
    );
  }
}
