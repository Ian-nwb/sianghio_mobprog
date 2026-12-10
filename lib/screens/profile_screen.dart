import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../constants.dart';
import 'newsfeed_screen.dart';

// The Profile tab: cover photo, profile photo, name, followers and
// following, Follow and Message buttons, and a tab bar with
// Posts, About, and Photos.
//
// NestedScrollView lets the header scroll away while the tab bar
// stays pinned at the top. The SliverOverlapAbsorber/Injector pair
// keeps the pinned tab bar from covering the top of each tab.

// My profile.
const String _bio = 'I am Ian, hello!';
const String _profileImageUrl = AppImages.ianAvatar;
// A network image for the cover photo.
const String _coverImageUrl =
    'https://picsum.photos/seed/larpbook-cover/900/450';

// Enhancement 2: my own number of followers and following.
const int _followers = 1248;
const int _following = 312;

// Enhancement 5: the photos for the GridView, a mix of asset and
// network images.
const List<String> _photoUrls = [
  AppImages.ianAvatar,
  'https://picsum.photos/seed/larpbook-11/400',
  'https://picsum.photos/seed/larpbook-1/400',
  'https://picsum.photos/seed/larpbook-2/400',
  'https://picsum.photos/seed/larpbook-3/400',
  'https://picsum.photos/seed/larpbook-4/400',
  'https://picsum.photos/seed/larpbook-5/400',
  'https://picsum.photos/seed/larpbook-6/400',
  'https://picsum.photos/seed/larpbook-7/400',
  'https://picsum.photos/seed/larpbook-8/400',
  'https://picsum.photos/seed/larpbook-9/400',
  'https://picsum.photos/seed/larpbook-10/400',
];

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isFollowing = false;

  void _toggleFollow() {
    setState(() {
      _isFollowing = !_isFollowing;
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverToBoxAdapter(child: _header()),
          SliverOverlapAbsorber(
            handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
            sliver: SliverPersistentHeader(
              pinned: true,
              delegate: _TabBarDelegate(
                TabBar(
                  labelColor: AppColors.primary,
                  unselectedLabelColor: AppColors.grey,
                  indicatorColor: AppColors.primary,
                  labelStyle: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.bold,
                  ),
                  tabs: const [
                    Tab(text: 'Posts'),
                    Tab(text: 'About'),
                    Tab(text: 'Photos'),
                  ],
                ),
              ),
            ),
          ),
        ],
        body: TabBarView(children: [_posts(), _about(), _photos()]),
      ),
    );
  }

  // Cover photo with the profile photo on top, then the name,
  // followers and following, and the buttons.
  Widget _header() {
    final coverHeight = 170.h;
    final avatarRadius = 52.r;
    final followers = _followers + (_isFollowing ? 1 : 0);

    return Container(
      color: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // The Stack is taller than the cover so the profile photo
          // can hang over its bottom edge.
          SizedBox(
            height: coverHeight + avatarRadius,
            child: Stack(
              children: [
                AppImage(
                  source: _coverImageUrl,
                  width: double.infinity,
                  height: coverHeight,
                ),
                Positioned(
                  left: 16.w,
                  bottom: 0,
                  child: Stack(
                    children: [
                      Container(
                        padding: EdgeInsets.all(4.r),
                        decoration: const BoxDecoration(
                          color: AppColors.white,
                          shape: BoxShape.circle,
                        ),
                        child: AppAvatar(
                          source: _profileImageUrl,
                          radius: avatarRadius,
                        ),
                      ),
                      // Camera badge on the profile photo.
                      Positioned(
                        right: 4.r,
                        bottom: 4.r,
                        child: CircleAvatar(
                          radius: 15.r,
                          backgroundColor: AppColors.lightGrey,
                          child: Icon(
                            Icons.camera_alt,
                            size: 16.r,
                            color: AppColors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 12.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Enhancement 1: my name.
                const CustomText(
                  text: AppStrings.profileName,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(height: 4.h),
                const CustomText(text: _bio, color: AppColors.grey),
                SizedBox(height: 8.h),
                // Wrap moves "following" to the next line on very
                // narrow screens instead of overflowing.
                Wrap(
                  spacing: 16.w,
                  runSpacing: 4.h,
                  children: [
                    _count(followers, 'followers'),
                    _count(_following, 'following'),
                  ],
                ),
                SizedBox(height: 12.h),
                Row(
                  children: [
                    Expanded(
                      child: _isFollowing
                          ? CustomButton(
                              buttonName: 'Following',
                              buttonType: 'outlined',
                              icon: Icons.check,
                              fontColor: AppColors.black,
                              onPressed: _toggleFollow,
                            )
                          : CustomButton(
                              buttonName: 'Follow',
                              icon: Icons.person_add,
                              onPressed: _toggleFollow,
                            ),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: CustomButton(
                        buttonName: 'Message',
                        buttonType: 'outlined',
                        icon: Icons.message,
                        fontColor: AppColors.black,
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // "1,248 followers": the number in bold, the label in grey.
  Widget _count(int value, String label) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: _formatCount(value),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.black,
            ),
          ),
          TextSpan(
            text: ' $label',
            style: const TextStyle(color: AppColors.grey),
          ),
        ],
      ),
      style: TextStyle(fontSize: 15.sp),
    );
  }

  // Enhancement 3: the wall posts reuse PostCard (the former
  // newsfeed_card) with only my own posts from the shared post list.
  Widget _posts() {
    return ListenableBuilder(
      listenable: postStore,
      builder: (context, _) {
        final posts = postStore.postsBy(AppStrings.profileName);
        return _TabScrollView(
          storageKey: 'posts',
          slivers: [
            SliverList.builder(
              itemCount: posts.length,
              itemBuilder: (context, index) => buildPostCard(posts[index]),
            ),
          ],
        );
      },
    );
  }

  // Enhancement 4: the About tab, built from CustomInfo rows.
  Widget _about() {
    return _TabScrollView(
      storageKey: 'about',
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 4.h),
            child: const CustomText(
              text: 'About',
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SliverList.list(
          children: const [
            CustomInfo(
              icon: Icons.school,
              name: 'Studies at',
              post: 'National University',
              description: 'BSIT MWA',
            ),
            CustomInfo(icon: Icons.home, name: 'Lives in', post: 'Malabon'),
            CustomInfo(
              icon: Icons.cake,
              name: 'Birthday',
              post: 'December 9, 2003',
            ),
            CustomInfo(
              icon: Icons.favorite,
              name: 'Relationship',
              post: 'Married',
            ),
            CustomInfo(
              icon: Icons.interests,
              name: 'Interests',
              post: 'System analysis, vibe coding, and backend',
            ),
            CustomInfo(
              icon: Icons.work,
              name: 'Works',
              post: AppStrings.appName,
              description: 'Creator',
            ),
          ],
        ),
      ],
    );
  }

  // Enhancement 5: the Photos tab uses GridView.builder.
  // shrinkWrap lets the grid sit inside the tab's scroll view, and the
  // outer scroll view does the scrolling.
  Widget _photos() {
    return _TabScrollView(
      storageKey: 'photos',
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 8.h),
            child: CustomText(
              text: 'Photos (${_photoUrls.length})',
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            itemCount: _photoUrls.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 4.w,
              crossAxisSpacing: 4.w,
            ),
            itemBuilder: (context, index) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(4.r),
                child: AppImage(source: _photoUrls[index]),
              );
            },
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: 16.h)),
      ],
    );
  }
}

// Formats a count with commas, like 1,248.
String _formatCount(int value) {
  final digits = value.toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(',');
    buffer.write(digits[i]);
  }
  return buffer.toString();
}

// Keeps the tab bar pinned under the app bar while scrolling.
class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  _TabBarDelegate(this.tabBar);

  final TabBar tabBar;

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(color: AppColors.white, child: tabBar);
  }

  @override
  bool shouldRebuild(covariant _TabBarDelegate oldDelegate) =>
      tabBar != oldDelegate.tabBar;
}

// The scroll view used by each tab. The SliverOverlapInjector leaves
// room for the pinned tab bar, and the PageStorageKey remembers each
// tab's scroll position.
class _TabScrollView extends StatelessWidget {
  const _TabScrollView({required this.storageKey, required this.slivers});

  final String storageKey;
  final List<Widget> slivers;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      key: PageStorageKey<String>(storageKey),
      slivers: [
        SliverOverlapInjector(
          handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
        ),
        ...slivers,
      ],
    );
  }
}
