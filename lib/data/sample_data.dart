import '../models/notification_data.dart';
import '../models/post.dart';

// All the sample content of the app lives here, apart from the screens.
// The screens read these lists and build them with ListView.builder.

const String _ianAvatar = 'assets/images/avatar.jpg';
const String _johnPaulAvatar = 'assets/images/avatar2.png';
const String _postImage = 'assets/images/post_image.png';

// Network images (Enhancement 1): avatars with each person's initials.
// Eunich's avatar is left empty on purpose to show the fallback icon.
const String _trishaAvatar =
    'https://ui-avatars.com/api/?name=Trisha+Neverio&background=FF1900&color=fff&format=png';
const String _yagodaAvatar =
    'https://ui-avatars.com/api/?name=Yagoda+Maratas&background=FF1900&color=fff&format=png';
const String _ceejhayAvatar =
    'https://ui-avatars.com/api/?name=Ceejhay+Caponga&background=FF1900&color=fff&format=png';
const String _ivanAvatar =
    'https://ui-avatars.com/api/?name=Ivan+Alonsagay&background=FF1900&color=fff&format=png';
const String _nessyAvatar =
    'https://ui-avatars.com/api/?name=Nessy+Lagudgud&background=FF1900&color=fff&format=png';
const String _angeliqueAvatar =
    'https://ui-avatars.com/api/?name=Angelique+Tenoso&background=FF1900&color=fff&format=png';
const String _mikaAvatar =
    'https://ui-avatars.com/api/?name=Mika+Manimbo&background=FF1900&color=fff&format=png';
const String _eunichAvatar = '';
const String _coffeeImage =
    'https://picsum.photos/seed/larpbook-coffee/800/500';
const String _roadTripImage =
    'https://picsum.photos/seed/larpbook-roadtrip/800/500';

// 10 posts, newest first. Each one has its own values and date.
// Only some posts have an image (image is null for the rest).
// A function is used instead of a const list because the like count
// of a post changes while the app runs.
List<Post> samplePosts() => [
  Post(
    authorName: 'Ian Kenneth Sianghio',
    date: DateTime(2026, 12, 3, 17, 15),
    text: 'Good morning everyone! Have a great day ahead.',
    likes: 128,
    comments: 24,
    shares: 3,
    avatar: _ianAvatar,
  ),
  Post(
    authorName: 'John Paul Dela Cruz',
    date: DateTime(2026, 12, 3, 9, 40),
    text: 'New Profile Picture! What do you think?',
    likes: 214,
    comments: 57,
    shares: 6,
    image: _postImage,
    avatar: _johnPaulAvatar,
  ),
  Post(
    authorName: 'Trisha Neverio',
    avatar: _trishaAvatar,
    date: DateTime(2026, 12, 2, 20, 5),
    text: 'Can\'t sleep. Anyone else still up?',
    likes: 45,
    comments: 18,
    shares: 1,
  ),
  Post(
    authorName: 'Ian Kenneth Sianghio',
    date: DateTime(2026, 12, 2, 13, 30),
    text: 'May Larper sa baba!',
    likes: 100,
    comments: 42,
    shares: 5,
    image: _postImage,
    avatar: _ianAvatar,
  ),
  Post(
    authorName: 'Yagoda Maratas',
    avatar: _yagodaAvatar,
    date: DateTime(2026, 12, 1, 18, 45),
    text: 'Movie night this Friday! Who wants to join?',
    likes: 32,
    comments: 9,
    shares: 2,
  ),
  Post(
    authorName: 'Ceejhay Caponga',
    avatar: _ceejhayAvatar,
    date: DateTime(2026, 12, 1, 8, 20),
    text: 'Coffee first, then everything else. Have a good week!',
    likes: 76,
    comments: 11,
    shares: 0,
    image: _coffeeImage,
  ),
  Post(
    authorName: 'Ivan Alonsagay',
    date: DateTime(2026, 11, 30, 15, 0),
    text: 'Enjoying the long weekend. Rest well everyone!',
    likes: 189,
    comments: 23,
    shares: 14,
    avatar: _ivanAvatar,
  ),
  Post(
    authorName: 'Eunich John Sese',
    avatar: _eunichAvatar,
    date: DateTime(2026, 11, 29, 21, 10),
    text: 'Finally finished everything on my to-do list!',
    likes: 58,
    comments: 15,
    shares: 1,
  ),
  Post(
    authorName: 'Nessy Lagudgud',
    avatar: _nessyAvatar,
    date: DateTime(2026, 11, 28, 11, 25),
    text: 'Weekend road trip photos coming soon.',
    likes: 97,
    comments: 20,
    shares: 4,
    image: _roadTripImage,
  ),
  Post(
    authorName: 'Ian Kenneth Sianghio',
    date: DateTime(2026, 11, 27, 19, 0),
    text: 'Hello everyone! This is my first post.',
    likes: 150,
    comments: 36,
    shares: 8,
    avatar: _ianAvatar,
  ),
];

// 20 notifications, newest first.
const List<NotificationData> sampleNotifications = [
  NotificationData(
    name: 'John Paul Dela Cruz',
    post: 'Good morning everyone! Have a great day ahead.',
    description: 'liked your post.',
    time: '5m',
    avatar: _johnPaulAvatar,
  ),
  NotificationData(
    name: 'Trisha Neverio',
    avatar: _trishaAvatar,
    post: 'Good morning everyone! Have a great day ahead.',
    description: 'commented: "Good morning too!"',
    time: '12m',
  ),
  NotificationData(
    name: 'Yagoda Maratas',
    avatar: _yagodaAvatar,
    post: 'Good morning everyone! Have a great day ahead.',
    description: 'shared your post.',
    time: '30m',
  ),
  NotificationData(
    name: 'John Paul Dela Cruz',
    post: 'New Profile Picture! What do you think?',
    description: 'added a new photo.',
    time: '8h',
    avatar: _johnPaulAvatar,
  ),
  NotificationData(
    name: 'Angelique Tenoso',
    avatar: _angeliqueAvatar,
    post: 'New Profile Picture! What do you think?',
    description: 'commented: "Looking good, JP!"',
    time: '8h',
  ),
  NotificationData(
    name: 'Trisha Neverio',
    avatar: _trishaAvatar,
    post: 'Can\'t sleep. Anyone else still up?',
    description: 'posted a new status.',
    time: '21h',
  ),
  NotificationData(
    name: 'Mika Manimbo',
    avatar: _mikaAvatar,
    post: 'May Larper sa baba!',
    description: 'reacted to your post.',
    time: '1d',
  ),
  NotificationData(
    name: 'Nessy Lagudgud',
    avatar: _nessyAvatar,
    post: 'May Larper sa baba!',
    description: 'commented: "Sino yan? Haha"',
    time: '1d',
  ),
  NotificationData(
    name: 'John Paul Dela Cruz',
    post: 'May Larper sa baba!',
    description: 'tagged you in a comment.',
    time: '1d',
    avatar: _johnPaulAvatar,
  ),
  NotificationData(
    name: 'Yagoda Maratas',
    avatar: _yagodaAvatar,
    post: 'Movie night this Friday! Who wants to join?',
    description: 'invited you to movie night.',
    time: '2d',
  ),
  NotificationData(
    name: 'Trisha Neverio',
    avatar: _trishaAvatar,
    post: 'Movie night this Friday! Who wants to join?',
    description: 'is going to movie night.',
    time: '2d',
  ),
  NotificationData(
    name: 'Ceejhay Caponga',
    avatar: _ceejhayAvatar,
    post: 'Coffee first, then everything else. Have a good week!',
    description: 'posted a new photo.',
    time: '2d',
  ),
  NotificationData(
    name: 'Eunich John Sese',
    avatar: _eunichAvatar,
    post: 'Coffee first, then everything else. Have a good week!',
    description: 'liked a post you commented on.',
    time: '2d',
  ),
  NotificationData(
    name: 'Ivan Alonsagay',
    post: 'Enjoying the long weekend. Rest well everyone!',
    description: 'posted a new status.',
    time: '3d',
    avatar: _ivanAvatar,
  ),
  NotificationData(
    name: 'Angelique Tenoso',
    avatar: _angeliqueAvatar,
    post: 'Enjoying the long weekend. Rest well everyone!',
    description: 'shared Ivan\'s post.',
    time: '3d',
  ),
  NotificationData(
    name: 'Eunich John Sese',
    avatar: _eunichAvatar,
    post: 'Finally finished everything on my to-do list!',
    description: 'posted a new status.',
    time: '4d',
  ),
  NotificationData(
    name: 'Yagoda Maratas',
    avatar: _yagodaAvatar,
    post: 'Finally finished everything on my to-do list!',
    description: 'commented: "Nice! Time to relax."',
    time: '4d',
  ),
  NotificationData(
    name: 'Nessy Lagudgud',
    avatar: _nessyAvatar,
    post: 'Weekend road trip photos coming soon.',
    description: 'posted a new photo.',
    time: '5d',
  ),
  NotificationData(
    name: 'Mika Manimbo',
    avatar: _mikaAvatar,
    post: 'Hello everyone! This is my first post.',
    description: 'liked your post.',
    time: '6d',
  ),
  NotificationData(
    name: 'Angelique Tenoso',
    avatar: _angeliqueAvatar,
    post: 'Hello everyone! This is my first post.',
    description: 'sent you a friend request.',
    time: '6d',
  ),
];
