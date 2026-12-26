# Flutter Quiz

**A small quiz app about Flutter, made with Flutter.** 35 multiple-choice questions, a running clock and a score at the end.

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)

```mermaid
flowchart LR
    W[Welcome] --> S[Name and<br/>difficulty] --> Q[Questions<br/>with a timer] --> R[Score and<br/>percentage] --> W
```

## Run it

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install).

```bash
git clone https://github.com/Baraa-Rj/flutter
cd flutter/flutter_quiz
flutter pub get
flutter run
```

## What it practises

| Topic | Where |
|---|---|
| Passing data between screens | `lib/screens/` |
| State that changes, and a timer that is cancelled properly | `lib/screens/quiz_screen.dart` |
| Reusable widgets | `lib/widgets/` |
| Forms with a text field and a dropdown | `lib/screens/setup_screen.dart` |
| Questions kept apart from the interface | `lib/utils/quiz_data.dart` |

To add a question, add an entry to `quiz_data.dart` with the question, its options and the answer.

## Not finished

The chosen difficulty is shown during the quiz but does not change the questions yet. The generated widget test still refers to the template app.
