# Lab 3A Boilerplate: File Structuring | Design Pattern

Starter code for Laboratory Activity 1A. Copy these files into your
Flutter project (folder `surname_mobprog`), replacing `surname` with
your own surname.

## Lab Discussion
For this laboratory activity I integrated the widgets to the profile screen by reusing the ones I already made.

The challenges I faced were the renaming of the files because the imports broke after renaming so I had to update the imports in the screens. The tab bar was also covering the top of the posts when scrolling so I used a NestedScrollView with a SliverOverlapAbsorber to fix it, and the GridView would not scroll inside the tab so I used shrinkWrap on it so the tab scrolls it instead. The followers and following row also overflowed on small screens so I changed it to a Wrap.
.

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
