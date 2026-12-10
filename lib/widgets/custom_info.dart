import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

// One row of information: a picture or an icon, the name, the post,
// the description, and an optional time on the right.
// Formerly notification.dart. It shows each notification, and it is
// reused for the rows of the About tab on the Profile screen.

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    this.post,
    this.description,
    this.imageUrl,
    this.icon,
    this.time,
  });

  final String name;
  final String? post;
  final String? description;

  // An asset path or network URL for the picture on the left
  // (Enhancement 1). Ignored when an icon is given.
  final String? imageUrl;
  final IconData? icon;
  final String? time;

  @override
  Widget build(BuildContext context) {
    final post = this.post;
    final description = this.description;
    final time = this.time;

    return Card(
      margin: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
      color: AppColors.white,
      child: ListTile(
        leading: icon != null
            ? CircleAvatar(
                radius: 22.r,
                backgroundColor: AppColors.primaryLight,
                child: Icon(icon, color: AppColors.primary),
              )
            : AppAvatar(source: imageUrl, radius: 22.r),
        title: CustomText(text: name, fontWeight: FontWeight.bold),
        subtitle: post == null && description == null
            ? null
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (post != null)
                    Text(
                      post,
                      maxLines: description == null ? 3 : 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 14.sp, color: AppColors.black),
                    ),
                  if (description != null)
                    CustomText(
                      text: description,
                      fontSize: 13,
                      color: AppColors.grey,
                    ),
                ],
              ),
        trailing: time == null
            ? null
            : CustomText(text: time, fontSize: 12, color: AppColors.grey),
        isThreeLine: post != null && description != null,
      ),
    );
  }
}
