# Lab 3A Boilerplate: File Structuring | Design Pattern

Starter code for Laboratory Activity 1A. Copy these files into your
Flutter project (folder `surname_mobprog`), replacing `surname` with
your own surname.

## Lab Discussion
For this laboratory activity I integrated the widgets to the profile screen by reusing the ones I already made instead of making new ones, the post_card (the old newsfeed_card) is used again for the wall posts in the Posts tab and it only shows my own posts from the same list as the newsfeed so when I like a post in the newsfeed it also updates in my profile. The custom_info (the old notification widget) is used for the notifications and also for the About tab, I made a custom_button for the Follow and Message buttons and the Photos tab uses a GridView. For the images I made an AppImage widget in the constants.dart that checks if the image is a network image or an asset image and shows a fallback icon when the value is empty or the image does not load.

The challenges I faced were the renaming of the files because the imports broke after renaming so I had to update the imports in the screens. The tab bar was also covering the top of the posts when scrolling so I used a NestedScrollView with a SliverOverlapAbsorber to fix it, and the GridView would not scroll inside the tab so I used shrinkWrap on it so the tab scrolls it instead. The followers and following row also overflowed on small screens so I changed it to a Wrap.

## Run it

```
flutter pub get
flutter run
```

## Submit

Follow the Requirements for Submission in the activity file: the
discussion answer in README.md, screenshots before and after the
enhancement, and the link to your GitHub project repository.
