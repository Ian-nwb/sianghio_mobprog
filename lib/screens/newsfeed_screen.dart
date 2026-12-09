import 'package:flutter/material.dart';
import '../data/post_store.dart';
import '../widgets/post_card.dart';

// The newsfeed: all the posts built with ListView.builder.
// The posts come from the shared postStore, and ListenableBuilder
// rebuilds the list when a post is liked.

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: postStore,
      builder: (context, _) {
        final posts = postStore.posts;
        return ListView.builder(
          itemCount: posts.length,
          itemBuilder: (context, index) {
            final post = posts[index];
            return PostCard(post: post, onLike: () => postStore.like(post));
          },
        );
      },
    );
  }
}
