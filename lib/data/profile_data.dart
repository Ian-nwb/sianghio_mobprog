import 'package:flutter/material.dart';
import '../models/profile.dart';

// My profile. Values in [brackets] are placeholders to fill in.

const Profile myProfile = Profile(
  // Enhancement 1: the profile name is my name.
  name: 'Ian Kenneth Sianghio',
  bio: 'Creator of Sianghio Larpbook · [Your short bio]',
  avatar: 'assets/images/avatar.jpg',
  // A network image for the cover photo.
  cover: 'https://picsum.photos/seed/larpbook-cover/900/450',
  // Enhancement 2: my own number of followers and following.
  followers: 1248,
  following: 312,
  // Enhancement 4: the About tab.
  about: [
    AboutItem(
      icon: Icons.school,
      label: 'Education',
      value: 'Studies [Your Course] at [Your School]',
    ),
    AboutItem(
      icon: Icons.work,
      label: 'Work',
      value: 'Creator of Sianghio Larpbook',
    ),
    AboutItem(
      icon: Icons.home,
      label: 'Lives in',
      value: '[City], Philippines',
    ),
    AboutItem(
      icon: Icons.location_on,
      label: 'From',
      value: '[Hometown]',
    ),
    AboutItem(
      icon: Icons.cake,
      label: 'Birthday',
      value: '[Month Day]',
    ),
    AboutItem(
      icon: Icons.favorite,
      label: 'Relationship',
      value: '[Relationship status]',
    ),
    AboutItem(
      icon: Icons.interests,
      label: 'Hobbies',
      value: '[Your hobbies]',
    ),
    AboutItem(
      icon: Icons.access_time,
      label: 'Joined',
      value: 'November 2026',
    ),
  ],
  // Enhancement 5: the photos for the GridView, a mix of asset and
  // network images.
  photos: [
    'assets/images/avatar.jpg',
    'assets/images/post_image.png',
    'https://picsum.photos/seed/larpbook-1/400',
    'https://picsum.photos/seed/larpbook-2/400',
    'https://picsum.photos/seed/larpbook-3/400',
    'https://picsum.photos/seed/larpbook-4/400',
    'https://picsum.photos/seed/larpbook-5/400',
    'https://picsum.photos/seed/larpbook-6/400',
    'https://picsum.photos/seed/larpbook-7/400',
    'https://picsum.photos/seed/larpbook-8/400',
    'https://picsum.photos/seed/larpbook-9/400',
    'https://picsum.photos/seed/larpbook-10/400',
  ],
);
