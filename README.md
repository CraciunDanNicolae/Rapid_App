# FC Rapid București — Mobile App

A Flutter mobile application for FC Rapid București fans. The app provides news, match info, player profiles, and a community forum.

## Features

- **News** — latest news fetched from the club's feed
- **Next Match** — upcoming match details
- **Results** — recent match results
- **Calendar** — full season calendar
- **Players** — squad list with player profiles
- **Forum** — community Q&A with categories (Tickets, Staff & Players, Games)
- **Authentication** — register/login with profile picture upload

## Tech Stack

| Layer | Technology |
|---|---|
| Mobile | Flutter (Dart) |
| State Management | Riverpod |
| Auth API | Spring Boot — deployed on Render |
| Forum API | Spring Boot — deployed on Render |
| Database | PostgreSQL via Supabase |
| File Storage | Supabase Storage |

## Project Structure

```
lib/
├── main.dart
├── model/          # Data models (Post, Answer, AuthResponse, ...)
├── providers/      # Riverpod state providers
├── screens/        # App screens
├── widgets/        # Reusable widgets
└── theme/          # App theme
```

## Getting Started

### Prerequisites

- Flutter SDK (3.x or later)
- Dart SDK
- An Android or iOS device / emulator

### Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/YOUR_USERNAME/fc-rapid.git
   cd fc-rapid
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

## Backend APIs

The app connects to three REST APIs hosted on Render:

| API | URL |
|---|---|
| Auth | `https://fcrapid-auth.onrender.com` |
| Forum | `https://rapid-forum.onrender.com` |
| News / Matches / Players | `https://rapidapi-leqa.onrender.com` |

> **Note:** APIs are hosted on Render's free tier and may take ~30 seconds to wake up after inactivity.

## Environment Variables

All sensitive credentials (database passwords, Supabase service role key) are stored as environment variables on Render and are never hardcoded in the codebase.

## Contributing

Pull requests are welcome. For major changes, please open an issue first to discuss what you would like to change.
