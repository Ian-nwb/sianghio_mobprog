import 'package:flutter/foundation.dart';
import '../models/post.dart';
import 'sample_data.dart';

// One shared list of posts for the whole app.
// The newsfeed and the profile wall both read from here, so liking a
// post on one screen also updates it on the other.

class PostStore extends ChangeNotifier {
  final List<Post> posts = samplePosts();

  List<Post> postsBy(String authorName) =>
      posts.where((post) => post.authorName == authorName).toList();

  void like(Post post) {
    post.likes += 1;
    notifyListeners();
  }
}

final PostStore postStore = PostStore();
