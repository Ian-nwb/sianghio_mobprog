# Lab 2A Boilerplate: File Structuring | Design Pattern

Starter code for Laboratory Activity 1A. Copy these files into your
Flutter project (folder `surname_mobprog`), replacing `surname` with
your own surname.

## Lab Discussion
For this laboratory activity I managed the posts and notifications efficiently by keeping the data separate from the widgets. Each post is a `Post` object and each notification is a `NotificationData` object, and all of them are stored in one list file (`lib/data/sample_data.dart`). The newsfeed and notification screens use `ListView.builder` to loop through those lists and build one reusable widget per item (`NewsFeedCard` and `NotificationItem`), so the 10 posts and 20 notifications are scrollable and only the visible ones are built. Every post has its own values and date, and the image only shows when the post has one.

The enhancements I made are dynamic posts with a date on every post, a dynamic AppBar title that follows the selected tab, more BottomNavigationBarItems (Home, Notifications, Profile, Settings), renaming the app to Sianghio Larpbook, and a new red color palette in `constants.dart`.

The challenges I faced were that my first loop made every post and notification look the same, so I changed it to a list where each item has its own values. Posts without a picture still left an empty space, so I made the image show only when `imageAsset` is not null. The like, comment, and share buttons overflowed on small screens, so I wrapped them in `Expanded`. Lastly, the cards stretched when scrolling past the top or bottom, so I turned off the stretch effect with a custom scroll behavior.

## Run it

```
flutter pub get
flutter run
```

## Submit

Follow the Requirements for Submission in the activity file: the
discussion answer in README.md, screenshots before and after the
enhancement, and the link to your GitHub project repository.
