// The data for one post.
// The UI (PostCard) only displays these values, so adding or
// changing a post never means touching widget code.

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    required this.comments,
    required this.shares,
    this.image,
    this.avatar,
  });

  final String authorName;
  final DateTime date;
  final String text;
  int likes;
  final int comments;
  final int shares;

  // An asset path or a network URL. Empty or null means the post has
  // no image, so the card skips the image area.
  final String? image;

  // An asset path or a network URL. Empty or null shows a person icon.
  final String? avatar;
}
