# Evently

A Flutter event discovery app that lets users browse events, save favorites, view them on a map, and manage their profile. Built with Firebase and Google Maps.
Demo: (https://youtu.be/D5KACzZ3YMY?si=O-LP9yoXP1iWBAUt)
## Features

- **Authentication** – Email/password sign up & login, Google Sign-in, forgot password
- **Events** – Browse events, view details, add and edit events with location picker
- **Favorites** – Save and manage favorite events
- **Map** – View events on Google Maps with location support
- **Profile** – User profile, theme (light/dark), language (English/Arabic)
- **Onboarding** – Intro screens for first-time users
- **Localization** – Arabic and English (RTL support)

## Tech Stack

- **Flutter** (SDK ^3.10.4)
- **Firebase** – Auth, Cloud Firestore, Storage
- **Provider** – State management
- **Google Maps** – Map display and location
- **introduction_screen** – Onboarding
- **shared_preferences** – Local preferences

## Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (^3.10.4)
- Firebase project with Auth and Firestore
- Google Maps API key (for map features)
- For Android: `google-services.json` in `android/app/`
- For iOS: GoogleService-Info.plist configured

## Getting Started

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd evently
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase**
   - Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
   - Enable Authentication (Email/Password and Google)
   - Add your Android/iOS apps and place config files as above
   - Run `flutterfire configure` if using FlutterFire CLI

4. **Run the app**
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── main.dart              # App entry point
├── auth_wrapper.dart      # Auth flow (login vs main app)
├── root_wrapper.dart      # Root layout (tabs)
├── models/                # Data models (event, user)
├── provider/              # State (user, events, theme, language, location)
├── Ui/
│   ├── Auth/              # Login, sign up, forget password
│   ├── events/            # Add, edit, details, location picker
│   ├── home/              # Home screen
│   ├── on_boarding/       # Intro screens
│   ├── tabs/              # Home, Favorites, Map, Profile
│   └── widgets/           # Shared UI components
├── Utils/                # Theme, colors, routes, validators, Firebase helpers
└── l10n/                  # Localization (en, ar)
```
