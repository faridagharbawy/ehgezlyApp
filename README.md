# Ehgezly ⚽ – Football Court Booking App

Ehgezly (*"book it for me"* in Egyptian Arabic) is a cross-platform mobile app built with **Flutter** that lets players browse football courts in Sheikh Zayed and Maadi, check live slot availability, and reserve a time slot in a few taps. Authentication and data are powered by **Firebase**.

## Screenshots

| Login | Home | Reservation | My Bookings |
|:---:|:---:|:---:|:---:|
| ![Login](screenshots/login.png) | ![Home](screenshots/home.png) | ![Reservation](screenshots/reservation.png) | ![My Bookings](screenshots/my_bookings.png) |

> Add your own screenshots to a `screenshots/` folder and keep the file names above (or update the links).

## Features

- **Authentication** – email/password sign-up and login with validation (empty fields, minimum 8-character password), password reset by email, and logout.
- **Splash screen** – checks the current Firebase user and routes to Home or Login.
- **Court browsing** – list of courts with photo, location and price per hour; filter by area (Maadi / Sheikh Zayed / All).
- **Court details** – description, location and price before booking.
- **Reservation flow** – pick a date (up to 30 days ahead) and a time slot, then confirm in a summary dialog (payment: cash at the field).
- **Live availability** – already-booked slots are read from Firestore in real time and shown as disabled, so users only see free slots.
- **My Bookings** – view all your reservations and cancel any of them.
- **Profile** – view account details and sign out.

## Tech Stack

| Area | Technology |
|---|---|
| Framework / Language | Flutter, Dart |
| State management | `flutter_bloc` (BLoC pattern), `equatable` |
| Authentication | Firebase Authentication |
| Database | Cloud Firestore (real-time streams) |
| Utilities | `intl` |

## Architecture

The project is organised by feature, with a separation between domain and presentation layers:

```
lib/
├── main.dart
├── firebase_options.dart
└── features/
    ├── auth/
    │   └── presentation/pages/      # splash, login, profile
    └── booking/
        ├── domain/entities/         # Court entity
        └── presentation/
            ├── bloc/                # BookingBloc (events, states, logic)
            └── pages/               # home, court details, reservation, my bookings
```

**Firestore structure**

```
users/{userId}/reservations/{reservationId}
    arenaName : String
    dateTime  : String   // "yyyy-MM-dd at h:mm PM"
    timestamp : serverTimestamp
```

## Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart ^3.8.1)
- A Firebase project with **Authentication (Email/Password)** and **Cloud Firestore** enabled

### Setup

```bash
# 1. Clone the repository
git clone https://github.com/faridagharbawy/ehgezly.git
cd ehgezly

# 2. Install dependencies
flutter pub get

# 3. Connect your own Firebase project
dart pub global activate flutterfire_cli
flutterfire configure

# 4. Run the app
flutter run
```

`flutterfire configure` generates `lib/firebase_options.dart` and the platform config files for your own Firebase project. For Android, make sure `android/app/google-services.json` comes from your project (it is not meant to be shared publicly).

## Roadmap

- [ ] Move the court list from local data to Firestore (admin-managed courts)
- [ ] Prevent double bookings with Firestore transactions
- [ ] Store reservations as structured date/time fields instead of strings
- [ ] Online payment integration
- [ ] Push notifications for booking reminders
- [ ] Unit and widget tests for `BookingBloc`

## Author

**Farida Elgharbawy** – Computer Science (AI) student at AASTMT
[LinkedIn](https://linkedin.com/in/farida-elgharbawy) · [GitHub](https://github.com/faridagharbawy)
