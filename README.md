# FC Rapid București — Mobile App

A Flutter mobile application for FC Rapid București fans. Stay up to date with club news, track upcoming and past matches, explore the squad, and connect with other fans through the community forum.

---

## Features

### News
Browse the latest articles and updates from FC Rapid. News is fetched from the club's official feed and displayed in a clean card-based layout. Each card shows the article title, thumbnail image, and publication date.

### Next Match
See at a glance the details of the team's next scheduled match — opponent, date, time, and venue. The screen is updated automatically as new fixtures are confirmed.

### Match Results
View results from recent matches with scores and opponent information. Results are displayed in reverse chronological order so the most recent game is always at the top.

### Season Calendar
A full overview of all matches scheduled for the current season. The calendar lets fans plan ahead and never miss a game.

### Players
Explore the full squad with individual player cards showing name, position, jersey number, and profile photo. The list covers all players registered to the first team.

### Community Forum
A dedicated space where fans can ask questions and share opinions. The forum supports three categories:

- **Tickets** — questions and discussions about match tickets, availability, and pricing
- **Staff & Players** — discussions about the coaching staff, signings, transfers, and player performances
- **Games** — post-match reactions, tactical discussions, and predictions

Each post shows the author's name and profile picture, the date it was posted, the category it belongs to, and the number of replies. Logged-in users can open any post to read all answers and add their own. When adding an answer, it appears immediately without needing to reload the page. Posts can be filtered by category so fans can focus on topics that interest them most.

> The forum is accessible only to registered and logged-in users.

### Authentication
Users can create an account with a username, email address, and password. After registering, they can log in and access all authenticated features. The account screen lets users:

- Update their display name
- Upload or change their profile picture (stored in Supabase Storage)
- Log out

Profile pictures appear across the app next to the user's posts and answers in the forum.

---

## Tech Stack

| Layer | Technology |
|---|---|
| Mobile | Flutter (Dart) |
| State Management | Riverpod |
| Auth API | Spring Boot — deployed on Render |
| Forum API | Spring Boot — deployed on Render |
| News / Matches / Players API | Spring Boot — deployed on Render |
| Database | PostgreSQL via Supabase |
| File Storage | Supabase Storage |

---

## Project Structure

```
lib/
├── main.dart
├── model/          # Data models (Post, Answer, AuthResponse, ...)
├── providers/      # Riverpod state providers
├── screens/        # App screens
├── widgets/        # Reusable widgets (PostCard, AnswerCard, ...)
└── theme/          # App theme (dark theme)
```

---

## Getting Started

### Prerequisites

- Flutter SDK 3.x or later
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

---

## Backend APIs

The app connects to three REST APIs hosted on Render:

| API | Base URL |
|---|---|
| Authentication | `https://fcrapid-auth.onrender.com` |
| Forum | `https://rapid-forum.onrender.com` |
| News / Matches / Players | `https://rapidapi-leqa.onrender.com` |

> **Note:** The APIs run on Render's free tier. If they have been inactive, the first request may take up to 30 seconds while the service wakes up.

---

## Environment Variables

All sensitive credentials (database passwords, Supabase service role key) are stored as environment variables on Render and are never hardcoded in the source code.

---

## Contributing

Pull requests are welcome. For major changes, please open an issue first to discuss what you would like to change.
