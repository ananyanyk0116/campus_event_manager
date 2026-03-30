
# campus_event_manager

Project Overview:

Campus Event Manager is a simple Flutter application used to manage college events.

The app allows users to:

Add new events with title, date, and description
View all events in a list
See details of each event
Delete events easily

It uses:

Flutter UI widgets for design
StatefulWidget & setState() for updating data
OOP (Event class) to store event information
Form validation to ensure correct input


## Features


Show list of events
Add new event
Delete event
View event details
Show total number of events
Loading screen (2 sec delay)
Form validation (no empty fields)
Uses Event class (OOP)
Updates UI using setState()



## Project Structure

```
campus_event_manager/
├── lib/
│   ├── main.dart              ← App entry point
│   ├── home_screen.dart       ← Event list with delete & count (StatefulWidget)
│   ├── add_event_screen.dart  ← Add event form with validation (StatefulWidget)
│   ├── event_detail_screen.dart ← Event detail view (StatelessWidget)
│   └── event_model.dart       ← Event OOP model class
├── pubspec.yaml
└── README.md
```


## How to Run

```bash
cd campus_event_manager
flutter pub get
flutter run
```

---

## App Flow

1. App opens 
2. Home screen shows list of 4 preloaded events
3. Tap any event → opens Event Detail screen
4. Tap delete icon → removes event 
5. Tap "Add Event"  → opens form
6. Fill title, date, description → tap "Add Event"
7. event added to list
8. Event count in header updates automatically











## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


