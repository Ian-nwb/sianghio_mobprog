// The data for one newsfeed post.
// The UI (NewsFeedCard) only displays these values, so adding or
// changing a post never means touching widget code.

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    required this.comments,
    required this.shares,
    this.imageAsset,
    this.avatarAsset,
  });

  final String authorName;
  final DateTime date;
  final String text;
  int likes;
  final int comments;
  final int shares;

  // Null means the post has no image, so the card skips the image area.
  final String? imageAsset;
  final String? avatarAsset;
}
