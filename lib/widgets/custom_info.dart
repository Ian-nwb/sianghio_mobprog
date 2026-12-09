import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'app_image.dart';
import 'custom_text.dart';

// One row of information: a picture or an icon, a title, up to two
// lines under it, and an optional text on the right.
// Formerly notification.dart. It shows each notification, and it is
// reused for the rows of the About tab on the Profile screen.

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.title,
    this.subtitle,
    this.detail,
    this.image,
    this.icon,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final String? detail;

  // An asset path or network URL for the picture on the left.
  // Ignored when an icon is given.
  final String? image;
  final IconData? icon;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    final subtitle = this.subtitle;
    final detail = this.detail;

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
            : AppAvatar(source: image, radius: 22.r),
        title: CustomText(text: title, fontWeight: FontWeight.bold),
        subtitle: subtitle == null && detail == null
            ? null
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (subtitle != null)
                    Text(
                      subtitle,
                      maxLines: detail == null ? 3 : 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.black,
                      ),
                    ),
                  if (detail != null)
                    CustomText(
                      text: detail,
                      fontSize: 13,
                      color: AppColors.grey,
                    ),
                ],
              ),
        trailing: trailing == null
            ? null
            : CustomText(text: trailing!, fontSize: 12, color: AppColors.grey),
        isThreeLine: subtitle != null && detail != null,
      ),
    );
  }
}
