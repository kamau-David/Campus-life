# Campus Life - Meru University

A Flutter student life app for Meru University, built with mock data. It has a login screen and works like a real app: check your timetable, read announcements, pay fees with a simulated M-Pesa prompt, and order from the cafeteria.

> This is a demo project. There is no backend, and all data is local mock data.

## Features

- **Login:** student number and password, a fake loading spinner, and an error message for wrong credentials
- **Home:** greeting, campus banner, fees balance card with hide/show toggle, quick actions, next class and latest news
- **Pay fees:** M-Pesa style bottom sheet with amount validation, a simulated STK push wait, and a live balance update
- **Timetable:** Monday to Friday day chips with animated switching between days
- **Announcements:** category filters (Exams, Fees, Events, Campus) and a Hero transition into the detail screen
- **Cafeteria menu:** food photos, add/remove counters, a cart badge on the nav bar, an order summary and an animated success confirmation
- **Profile:** dark mode and notification switches, an about dialog and logout with confirmation

## Screenshots

| Login | Home | Timetable |
|-------|------|-----------|
| _add screenshot_ | _add screenshot_ | _add screenshot_ |

| News | Menu | Profile |
|------|------|---------|
| _add screenshot_ | _add screenshot_ | _add screenshot_ |

## Tech

- Flutter with Material 3
- Dart, no third-party packages
- State handled with `ChangeNotifier` and `ListenableBuilder`

## Project structure

```
lib/
  main.dart                  App entry, theme and dark mode
  models/                    Student, ClassSession, Announcement, Meal
  data/mock_data.dart        All mock data (timetable, news, menu, student)
  state/app_state.dart       Theme, fees balance and cart state
  utils/format.dart          KES formatter and category helpers
  screens/                   Login, shell, home, timetable, news, menu, profile
  widgets/                   Balance card, class card, announcement card, pay sheet, net image
test/
  widget_test.dart           Login screen smoke test
```

## Getting started

Requirements: Flutter SDK 3.10 or newer and an emulator or device.

```bash
git clone https://github.com/kamau-David/Campus-life.git
cd campus_life
flutter pub get
flutter run
```

Run the tests with:

```bash
flutter test
```

### Demo login

| Field | Value |
|-------|-------|
| Student number | `CT201/123456/25` (pre-filled) |
| Password | `meru2026` |

Any other password shows an error.

## Notes

- Photos load from Unsplash, so the device needs internet access. If an image fails, an icon is shown instead.
- For a release build, add `<uses-permission android:name="android.permission.INTERNET"/>` to `android/app/src/main/AndroidManifest.xml`.
- To customise the content (name, timetable, announcements, meals), edit `lib/data/mock_data.dart`.

## Roadmap

- Real authentication and a backend
- Persistent storage for the cart and settings
- Push notifications for announcements
- Real M-Pesa Daraja integration for fee payments

## License

MIT