# My Library - Static Home Screen

A static Flutter home screen for a simple library app.

Created for PC16 - Mobile Development with Lab, Week 13.

**Author:** Ronin C. Gunday (3.1BSIT)

## Screen Contents

- App bar titled "My Library"
- Welcome banner
- Two summary cards: Borrowed and Available
- List of three featured books
- "Browse All Books" button (display only)

## Widgets Used

`MaterialApp`, `Scaffold`, `AppBar`, `SafeArea`, `SingleChildScrollView`, `Container`, `Column`, `Row`, `Expanded`, `Text`, `Icon`, `SizedBox`

Custom `StatelessWidget` classes: `LibraryApp`, `HomeScreen`, `SummaryCard`, `BookTile`

## How to Run

With the Flutter SDK installed, run these inside the project folder:

```
flutter pub get
flutter run -d chrome
```
