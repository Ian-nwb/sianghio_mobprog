import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../data/post_store.dart';
import '../data/profile_data.dart';
import '../utils/number_format.dart';
import '../widgets/app_image.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

// The Profile tab: cover photo, profile photo, name, followers and
// following, Follow and Message buttons, and a tab bar with
// Posts, About, and Photos.
//
// NestedScrollView lets the header scroll away while the tab bar
// stays pinned at the top. The SliverOverlapAbsorber/Injector pair
// keeps the pinned tab bar from covering the top of each tab.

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
          SliverToBoxAdapter(
            child: _ProfileHeader(
              followers: myProfile.followers + (_isFollowing ? 1 : 0),
              isFollowing: _isFollowing,
              onFollow: _toggleFollow,
            ),
          ),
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
        body: const TabBarView(
          children: [_PostsTab(), _AboutTab(), _PhotosTab()],
        ),
      ),
    );
  }
}

// Cover photo with the profile photo on top, then the name,
// followers and following, and the buttons.
class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({
    required this.followers,
    required this.isFollowing,
    required this.onFollow,
  });

  final int followers;
  final bool isFollowing;
  final VoidCallback onFollow;

  @override
  Widget build(BuildContext context) {
    final coverHeight = 170.h;
    final avatarRadius = 52.r;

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
                  source: myProfile.cover,
                  width: double.infinity,
                  height: coverHeight,
                ),
                Positioned(
                  left: 16.w,
                  bottom: 0,
                  child: Container(
                    padding: EdgeInsets.all(4.r),
                    decoration: const BoxDecoration(
                      color: AppColors.white,
                      shape: BoxShape.circle,
                    ),
                    child: AppAvatar(
                      source: myProfile.avatar,
                      radius: avatarRadius,
                    ),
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
                CustomText(
                  text: myProfile.name,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(height: 4.h),
                CustomText(text: myProfile.bio, color: AppColors.grey),
                SizedBox(height: 8.h),
                // Wrap moves "following" to the next line on very
                // narrow screens instead of overflowing.
                Wrap(
                  spacing: 16.w,
                  runSpacing: 4.h,
                  children: [
                    _Count(value: followers, label: 'followers'),
                    _Count(value: myProfile.following, label: 'following'),
                  ],
                ),
                SizedBox(height: 12.h),
                Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        label: isFollowing ? 'Following' : 'Follow',
                        icon: isFollowing ? Icons.check : Icons.person_add,
                        filled: !isFollowing,
                        onPressed: onFollow,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: CustomButton(
                        label: 'Message',
                        icon: Icons.message,
                        filled: false,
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
}

// "1,248 followers": the number in bold, the label in grey.
class _Count extends StatelessWidget {
  const _Count({required this.value, required this.label});

  final int value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: formatCount(value),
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

// Enhancement 3: the wall posts reuse PostCard (the former
// newsfeed_card) with only my own posts from the shared post list.
class _PostsTab extends StatelessWidget {
  const _PostsTab();

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: postStore,
      builder: (context, _) {
        final posts = postStore.postsBy(myProfile.name);
        return _TabScrollView(
          storageKey: 'posts',
          slivers: [
            SliverList.builder(
              itemCount: posts.length,
              itemBuilder: (context, index) {
                final post = posts[index];
                return PostCard(
                  post: post,
                  onLike: () => postStore.like(post),
                );
              },
            ),
          ],
        );
      },
    );
  }
}

// Enhancement 4: the About tab, built from CustomInfo rows.
class _AboutTab extends StatelessWidget {
  const _AboutTab();

  @override
  Widget build(BuildContext context) {
    final items = myProfile.about;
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
        SliverList.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];
            return CustomInfo(
              icon: item.icon,
              title: item.label,
              subtitle: item.value,
            );
          },
        ),
      ],
    );
  }
}

// Enhancement 5: the Photos tab uses GridView.builder.
// shrinkWrap lets the grid sit inside the tab's scroll view, and the
// outer scroll view does the scrolling.
class _PhotosTab extends StatelessWidget {
  const _PhotosTab();

  @override
  Widget build(BuildContext context) {
    final photos = myProfile.photos;
    return _TabScrollView(
      storageKey: 'photos',
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 8.h),
            child: CustomText(
              text: 'Photos (${photos.length})',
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
            itemCount: photos.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 4.w,
              crossAxisSpacing: 4.w,
            ),
            itemBuilder: (context, index) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(4.r),
                child: AppImage(source: photos[index]),
              );
            },
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: 16.h)),
      ],
    );
  }
}
