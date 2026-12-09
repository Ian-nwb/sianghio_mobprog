// The data for one notification: who did it, which post it is about,
// what happened, and when.

class NotificationData {
  const NotificationData({
    required this.name,
    required this.post,
    required this.description,
    required this.time,
    this.avatarAsset,
  });

  final String name;
  final String post;
  final String description;
  final String time;
  final String? avatarAsset;
}
