// The data for one notification: who did it, which post it is about,
// what happened, and when.

class NotificationData {
  const NotificationData({
    required this.name,
    required this.post,
    required this.description,
    required this.time,
    this.avatar,
  });

  final String name;
  final String post;
  final String description;
  final String time;

  // An asset path or a network URL. Empty or null shows a person icon.
  final String? avatar;
}
