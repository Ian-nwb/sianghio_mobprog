import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

// The newsfeed: a list of 10 posts.
// TODO: Post 1 is YOUR post. Replace 'Your Name' with your own name
// and write your own post text.
// TODO: Post 2 is by a CLASSMATE you pick. Replace "Classmate's Name"
// with their name and write their post text.

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.imageAsset,
    this.avatarAsset,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final String? imageAsset;
  final String? avatarAsset;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = List.generate(
    10,
    (index) => index.isEven
        ? Post(
            authorName: 'Ian Kenneth Sianghio',
            date: 'December ${10 - index}',
            text: 'May Larper sa baba!',
            likes: 100,
            imageAsset: null,
            avatarAsset: 'assets/images/avatar.jpg',
          )
        : Post(
            authorName: 'John Paul Dela Cruz',
            date: 'December ${10 - index}',
            text: 'New Profile Picture! What do you think? (${(index + 1) ~/ 2})',
            likes: 200,
            imageAsset: 'assets/images/post_image.png',
            avatarAsset: 'assets/images/avatar2.png',
          ),
  );

  void _likePost(int index) {
    setState(() {
      _posts[index].likes += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          likes: post.likes,
          imageAsset: post.imageAsset,
          avatarAsset: post.avatarAsset,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}
