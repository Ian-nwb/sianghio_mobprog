import 'package:flutter/widgets.dart';

// The data shown on the Profile screen.

class AboutItem {
  const AboutItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;
}

class Profile {
  const Profile({
    required this.name,
    required this.bio,
    required this.avatar,
    required this.cover,
    required this.followers,
    required this.following,
    required this.about,
    required this.photos,
  });

  final String name;
  final String bio;
  final String avatar;
  final String cover;
  final int followers;
  final int following;
  final List<AboutItem> about;

  // Asset paths or network URLs for the Photos tab.
  final List<String> photos;
}
