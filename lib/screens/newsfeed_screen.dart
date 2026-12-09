import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../models/post.dart';
import '../widgets/newsfeed_card.dart';

// The newsfeed: 10 posts built with ListView.builder.

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = samplePosts();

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
          post: post,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}
