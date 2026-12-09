# Sianghio Larpbook

Laboratory Activity 2A: List Widgets (Notifications and Dynamic Newsfeed)

Ian Kenneth Sianghio · sianghio_mobprog

## What was done

### Part A
- Added `lib/screens/notification_screen.dart` and `lib/widgets/notification.dart`.
- The `NotificationItem` widget shows one notification: the name, `Posted: <post>`, and the description.
- The Notifications tab in `home_screen.dart` now opens `NotificationScreen()` instead of the placeholder.

### Part B
- **10 posts** in the newsfeed, each with its own author, text, date, likes, comments, and shares.
- **20 notifications** built from a list with `ListView.builder`.
- Both lists scroll.

### Enhancements
1. **Dynamic posts.** Every post has its own values and a real `DateTime` (shown as e.g. `Dec 3, 2026 · 5:15 PM`). The image area only shows when a post has an `imageAsset`.
2. **Dynamic AppBar title.** The title changes with the selected tab (Sianghio Larpbook, Notifications, Profile, Settings).
3. **More BottomNavigationBarItems.** The bar has Home, Notifications, Profile, and Settings.
4. **App renamed** to **Sianghio Larpbook** (`AppStrings.appName` in `constants.dart`).
5. **New color palette** in `constants.dart`: a red primary with soft red and warm white backgrounds.

## Project structure

```
lib/
├── main.dart
├── constants.dart              # app name and color palette
├── models/
│   ├── post.dart               # Post data class
│   └── notification_data.dart  # NotificationData data class
├── data/
│   └── sample_data.dart        # the 10 posts and 20 notifications
├── utils/
│   └── date_format.dart        # formats a post's DateTime
├── screens/
│   ├── home_screen.dart        # AppBar + BottomNavigationBar
│   ├── newsfeed_screen.dart    # ListView.builder of posts
│   └── notification_screen.dart# ListView.builder of notifications
└── widgets/
    ├── custom_text.dart
    ├── newsfeed_card.dart      # one post
    └── notification.dart       # one notification
```

## Lab Discussion

**How I managed the posts and notifications efficiently**

I kept the data separate from the widgets. Each post is a `Post` object and each notification is a `NotificationData` object (in `lib/models/`). All the sample content is in one file, `lib/data/sample_data.dart`. The screens just take a list and hand each item to one reusable widget: `NewsFeedCard` for posts and `NotificationItem` for notifications. To add, remove, or edit a post or notification, I only change the list. I never have to copy and paste another card into the screen.

Both lists use `ListView.builder` instead of a plain `ListView` with a long `children` list. The builder only creates the cards that are on screen (plus a few near the edges), so the app stays smooth even with more items. It also makes both tabs scrollable.

For the posts, the like count can change, so the newsfeed is a `StatefulWidget` that keeps its own copy of the list. Tapping Like only updates that post's count with `setState`. The notifications never change, so they are a `const` list and the screen is a `StatelessWidget`. The home screen uses an `IndexedStack`, so switching tabs does not reset the feed: the likes and scroll position stay the same when you come back.

**Challenges and how I addressed them**

1. *Every item looked the same.* My first version used `List.generate` to make the 10 posts and 20 notifications. It was short, but every notification was identical and the posts only alternated between two versions, so the list didn't look like a real feed. I replaced it with a hand-written list where every entry has its own values. Each notification also refers to an actual post in the feed.
2. *Dates and optional images.* At first the date was just a string and every card left space for an image. I changed the date to a real `DateTime` and wrote a small `formatPostDate` helper so every post shows a proper date and time. `imageAsset` is nullable, and the card only builds the image when it is not null (`if (image != null) ...[ ... ]`). Posts without a picture don't leave an empty gap. If an image file is missing, the `errorBuilder` shows a placeholder instead of crashing.
3. *Overflow on small screens.* The Like / Comment / Share row and the "Comments · Shares" text had fixed widths and showed the yellow-and-black overflow stripes on narrow screens. I wrapped each button in `Expanded` (with a `FittedBox` for the label) and made the counts text ellipsize, so the row always fits.
4. *Stretching cards when scrolling.* Android's Material 3 stretch overscroll effect made the cards look stretched at the top and bottom of the list. I added a custom `ScrollBehavior` in `main.dart` that turns off the stretch, so the lists scroll cleanly.
5. *Build and emulator issues.* `pubspec.yaml` listed an `assets/icons/` folder that didn't exist, which caused a warning. I removed that entry. The emulator and Gradle also used too much memory on my laptop, so I lowered the Gradle memory settings locally.

## Run it

```
flutter pub get
flutter run
```

## Submit

- Lab 2A submission form with the discussion answer
- Screenshots of the output before and after the enhancements
- Link to this GitHub repository (branch `lab_act2`)
