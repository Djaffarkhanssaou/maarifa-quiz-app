# Maarifa Quiz (Flutter app)

Mobile quiz app to learn about the Comoros: history, geography, culture, institutions, economy and notable people. Built with **Flutter** (Dart 3).

## What the app does

- **Quiz modes**: questions by category and by level (beginner, intermediate, expert), with an explanation after each answer
- **Daily challenge**, **daily reward** and **reward wheel**
- **Progression**: XP, levels, badges, seasonal rewards and a hall of fame
- **Academy**: courses and lessons
- **Social screens**: friends, messages, duels, leaderboards, public profile
- **Review**: missed questions and detailed explanations

About 37 screens in total, in `lib/screens/`.

## Current state

This version runs **offline**:

- Questions come from a local data set in `lib/data/quiz_data.dart` (34 questions).
- Progress is saved on the device with `shared_preferences`, through a `provider` state class (`lib/data/game_provider.dart`).
- It is not yet connected to the Laravel back end ([maarifa-api](https://github.com/Djaffarkhanssaou/maarifa-api)).

## Project structure

| Folder | Content |
|---|---|
| `lib/screens/` | All screens (quiz, daily challenge, academy, profile, social, rewards) |
| `lib/data/` | Local questions and the `GameProvider` state |
| `lib/models/` | Data models (question, user, badge, game result, duel, leaderboard, lesson, course) |
| `lib/widgets/` | Shared widgets |
| `lib/theme/` | App theme (Google Fonts) |

Main packages: `provider`, `shared_preferences`, `google_fonts`, `confetti`, `percent_indicator`, `animated_text_kit`.

## Getting started

Requirements: Flutter SDK with Dart 3.

The platform folders (`android/`, `ios/`, `web/`) are not in this repository. Generate them first, then run the app:

```bash
flutter create .
flutter pub get
flutter run
```

## Author

Djaffar Khanssaou, Full Stack & DevOps developer, Dakar.
GitHub: [Djaffarkhanssaou](https://github.com/Djaffarkhanssaou)
