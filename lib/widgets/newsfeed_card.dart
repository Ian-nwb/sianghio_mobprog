import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../models/post.dart';
import '../utils/date_format.dart';
import 'custom_text.dart';

// One post in the newsfeed: avatar, name, date, post text,
// an image only when the post has one, and the like, comment,
// and share row.

class NewsFeedCard extends StatelessWidget {
  const NewsFeedCard({super.key, required this.post, required this.onLike});

  final Post post;
  final VoidCallback onLike;

  @override
  Widget build(BuildContext context) {
    final avatar = post.avatarAsset;
    final image = post.imageAsset;

    return Card(
      margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      color: AppColors.white,
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar, name, and date.
            Row(
              children: [
                CircleAvatar(
                  radius: 20.r,
                  backgroundColor: AppColors.primaryLight,
                  backgroundImage: avatar != null ? AssetImage(avatar) : null,
                  child: avatar == null
                      ? const Icon(Icons.person, color: AppColors.primary)
                      : null,
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: post.authorName,
                        fontWeight: FontWeight.bold,
                      ),
                      CustomText(
                        text: formatPostDate(post.date),
                        fontSize: 13,
                        color: AppColors.grey,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz, color: AppColors.grey),
              ],
            ),
            SizedBox(height: 10.h),
            // Post text.
            CustomText(text: post.text),
            // Post image, shown only when the post has one.
            // If the image file is missing, a placeholder shows instead.
            if (image != null) ...[
              SizedBox(height: 10.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: Image.asset(
                  image,
                  width: double.infinity,
                  height: 200.h,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: double.infinity,
                      height: 200.h,
                      color: AppColors.lightGrey,
                      alignment: Alignment.center,
                      child: const CustomText(
                        text: 'Post image',
                        color: AppColors.grey,
                      ),
                    );
                  },
                ),
              ),
            ],
            SizedBox(height: 10.h),
            // Likes, comments, and shares.
            Row(
              children: [
                const Icon(
                  Icons.thumb_up,
                  color: AppColors.primary,
                  size: 18,
                ),
                SizedBox(width: 4.w),
                CustomText(text: '${post.likes}'),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    '${post.comments} Comments   ${post.shares} Shares',
                    textAlign: TextAlign.right,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13.sp, color: AppColors.grey),
                  ),
                ),
              ],
            ),
            const Divider(),
            // Like, Comment, and Share buttons.
            // Each button takes an equal third of the row so they fit
            // on small screens.
            Row(
              children: [
                Expanded(
                  child: _ActionButton(
                    icon: Icons.thumb_up_outlined,
                    label: 'Like',
                    onTap: onLike,
                    color: AppColors.primary,
                  ),
                ),
                Expanded(
                  child: _ActionButton(
                    icon: Icons.comment_outlined,
                    label: 'Comment',
                    onTap: () {},
                  ),
                ),
                Expanded(
                  child: _ActionButton(
                    icon: Icons.share_outlined,
                    label: 'Share',
                    onTap: () {},
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            // Write a comment field.
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.lightGrey,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: const CustomText(
                text: 'Write a comment...',
                color: AppColors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// A small like, comment, or share button.
class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color = AppColors.grey,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onTap,
      style: TextButton.styleFrom(
        foregroundColor: color,
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 6.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6.r),
        ),
      ),
      icon: Icon(icon, color: color, size: 20),
      label: FittedBox(
        fit: BoxFit.scaleDown,
        child: CustomText(text: label, color: color),
      ),
    );
  }
}
