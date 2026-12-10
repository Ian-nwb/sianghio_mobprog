import 'package:flutter/material.dart';
import '../constants.dart';
import '../widgets/post_card.dart';

// The newsfeed: 10 posts built with ListView.builder.

// The data for one post. PostCard only displays these values, so adding
// or changing a post never means touching widget code.
class Post {
  Post({
    required this.userName,
    required this.date,
    required this.postContent,
    required this.numOfLikes,
    required this.numOfComments,
    required this.numOfShares,
    this.imageUrl,
    this.profileImageUrl,
  });

  final String userName;
  final DateTime date;
  final String postContent;
  int numOfLikes;
  final int numOfComments;
  final int numOfShares;

  // An asset path or a network URL. Empty or null means the post has
  // no image, so the card skips the image area.
  final String? imageUrl;

  // An asset path or a network URL. Empty or null shows a person icon.
  final String? profileImageUrl;
}

// 10 posts, newest first. Each one has its own values and date.
// Only some posts have an image (imageUrl is null for the rest).
// A function is used instead of a const list because the like count
// of a post changes while the app runs.
List<Post> samplePosts() => [
  Post(
    userName: AppStrings.profileName,
    date: DateTime(2026, 12, 3, 17, 15),
    postContent: 'Good morning everyone! Have a great day ahead.',
    numOfLikes: 128,
    numOfComments: 24,
    numOfShares: 3,
    profileImageUrl: AppImages.ianAvatar,
  ),
  Post(
    userName: 'John Paul Dela Cruz',
    date: DateTime(2026, 12, 3, 9, 40),
    postContent: 'New Profile Picture! What do you think?',
    numOfLikes: 214,
    numOfComments: 57,
    numOfShares: 6,
    imageUrl: AppImages.postImage,
    profileImageUrl: AppImages.johnPaulAvatar,
  ),
  Post(
    userName: 'Trisha Neverio',
    profileImageUrl: AppImages.trishaAvatar,
    date: DateTime(2026, 12, 2, 20, 5),
    postContent: 'Can\'t sleep. Anyone else still up?',
    numOfLikes: 45,
    numOfComments: 18,
    numOfShares: 1,
  ),
  Post(
    userName: AppStrings.profileName,
    date: DateTime(2026, 12, 2, 13, 30),
    postContent: 'May Larper sa baba!',
    numOfLikes: 100,
    numOfComments: 42,
    numOfShares: 5,
    imageUrl: AppImages.postImage,
    profileImageUrl: AppImages.ianAvatar,
  ),
  Post(
    userName: 'Yagoda Maratas',
    profileImageUrl: AppImages.yagodaAvatar,
    date: DateTime(2026, 12, 1, 18, 45),
    postContent: 'Movie night this Friday! Who wants to join?',
    numOfLikes: 32,
    numOfComments: 9,
    numOfShares: 2,
  ),
  Post(
    userName: 'Ceejhay Caponga',
    profileImageUrl: AppImages.ceejhayAvatar,
    date: DateTime(2026, 12, 1, 8, 20),
    postContent: 'Coffee first, then everything else. Have a good week!',
    numOfLikes: 76,
    numOfComments: 11,
    numOfShares: 0,
    imageUrl: AppImages.coffeeImage,
  ),
  Post(
    userName: 'Ivan Alonsagay',
    date: DateTime(2026, 11, 30, 15, 0),
    postContent: 'Enjoying the long weekend. Rest well everyone!',
    numOfLikes: 189,
    numOfComments: 23,
    numOfShares: 14,
    profileImageUrl: AppImages.ivanAvatar,
  ),
  Post(
    userName: 'Eunich John Sese',
    profileImageUrl: AppImages.eunichAvatar,
    date: DateTime(2026, 11, 29, 21, 10),
    postContent: 'Finally finished everything on my to-do list!',
    numOfLikes: 58,
    numOfComments: 15,
    numOfShares: 1,
  ),
  Post(
    userName: 'Nessy Lagudgud',
    profileImageUrl: AppImages.nessyAvatar,
    date: DateTime(2026, 11, 28, 11, 25),
    postContent: 'Weekend road trip photos coming soon.',
    numOfLikes: 97,
    numOfComments: 20,
    numOfShares: 4,
    imageUrl: AppImages.roadTripImage,
  ),
  Post(
    userName: AppStrings.profileName,
    date: DateTime(2026, 11, 27, 19, 0),
    postContent: 'Hello everyone! This is my first post.',
    numOfLikes: 150,
    numOfComments: 36,
    numOfShares: 8,
    profileImageUrl: AppImages.ianAvatar,
  ),
];

// One shared list of posts for the whole app.
// The newsfeed and the profile wall both read from here, so liking a
// post on one screen also updates it on the other.
class PostStore extends ChangeNotifier {
  final List<Post> posts = samplePosts();

  List<Post> postsBy(String userName) =>
      posts.where((post) => post.userName == userName).toList();

  void like(Post post) {
    post.numOfLikes += 1;
    notifyListeners();
  }
}

final PostStore postStore = PostStore();

// Builds a PostCard from a Post. Used by the newsfeed and the
// profile wall.
PostCard buildPostCard(Post post) {
  return PostCard(
    userName: post.userName,
    postContent: post.postContent,
    date: post.date,
    numOfLikes: post.numOfLikes,
    numOfComments: post.numOfComments,
    numOfShares: post.numOfShares,
    imageUrl: post.imageUrl,
    profileImageUrl: post.profileImageUrl,
    onLike: () => postStore.like(post),
  );
}

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ListenableBuilder rebuilds the list when a post is liked.
    return ListenableBuilder(
      listenable: postStore,
      builder: (context, _) {
        final posts = postStore.posts;
        return ListView.builder(
          itemCount: posts.length,
          itemBuilder: (context, index) => buildPostCard(posts[index]),
        );
      },
    );
  }
}
