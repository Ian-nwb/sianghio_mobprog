import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

// One post: profile picture, name, date, post text, an image only when
// the post has one, and the like, comment, and share row.
// Formerly newsfeed_card.dart. It is used in the newsfeed and,
// for Enhancement 3, again as the wall posts on the Profile screen.

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.numOfComments = 0,
    this.numOfShares = 0,
    this.imageUrl,
    this.profileImageUrl,
    this.onLike,
  });

  final String userName;
  final String postContent;
  final DateTime date;
  final int numOfLikes;
  final int numOfComments;
  final int numOfShares;

  // Asset paths or network URLs (Enhancement 1).
  final String? imageUrl;
  final String? profileImageUrl;

  final VoidCallback? onLike;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      color: AppColors.white,
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile picture, name, and date.
            Row(
              children: [
                AppAvatar(source: profileImageUrl, radius: 20.r),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(text: userName, fontWeight: FontWeight.bold),
                      CustomText(
                        text: formatPostDate(date),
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
            CustomText(text: postContent),
            // Post image (asset or network), shown only when the post
            // has one. If it fails to load, a placeholder shows instead.
            if (hasImage(imageUrl)) ...[
              SizedBox(height: 10.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: AppImage(
                  source: imageUrl,
                  width: double.infinity,
                  height: 200.h,
                ),
              ),
            ],
            SizedBox(height: 10.h),
            // Likes, comments, and shares.
            Row(
              children: [
                const Icon(Icons.thumb_up, color: AppColors.primary, size: 18),
                SizedBox(width: 4.w),
                CustomText(text: '$numOfLikes'),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    '$numOfComments Comments   $numOfShares Shares',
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
                    onTap: onLike ?? () {},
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

// Formats a post date like "Dec 3, 2026 · 5:15 PM".
String formatPostDate(DateTime date) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  final hour = date.hour % 12 == 0 ? 12 : date.hour % 12;
  final minute = date.minute.toString().padLeft(2, '0');
  final period = date.hour < 12 ? 'AM' : 'PM';
  return '${months[date.month - 1]} ${date.day}, ${date.year} · '
      '$hour:$minute $period';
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
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.r)),
      ),
      icon: Icon(icon, color: color, size: 20),
      label: FittedBox(
        fit: BoxFit.scaleDown,
        child: CustomText(text: label, color: color),
      ),
    );
  }
}
