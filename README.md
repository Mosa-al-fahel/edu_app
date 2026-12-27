# edu_app

A Flutter app that uses Firebase AI to chat with an AI model and generate learning courses. The AI can return its responses in a structured format defined by a schema, so the app can turn them into typed objects. Courses and chat conversations are saved locally with Hive so they can be reviewed later.

## Features

- **AI chat:** Chat with an AI model through Firebase AI.
- **Structured responses:** The AI can be asked to reply in a defined schema, so responses are parsed into structured data instead of plain text.
- **Course generation:** Generate courses from the chat and save them locally.
- **Saved conversations:** Chat conversations are saved so they can be reviewed later.
- **Quizzes:** Quiz generation and storage are in progress.
--**Note:** the app is in progress, not done yet

## Tech Stack

- Flutter and Dart
- Firebase AI
- Hive (`hive_ce_flutter`)
- Cubit for state management
- screen util for responsive design

## Architecture

The project follows Clean Architecture and is organized by feature. Each feature is split into layers:

- **Presentation:** Widgets and Cubits that manage UI state.
- **Domain:** Entities and business rules, independent of the UI and data sources.
- **Data:** Implementations that provide data to the domain layer.

Example from the courses feature:

```
lib/
└── features/
    └── courses/
        ├── domain/
        │   └── entity/
        │       └── course_entity.dart
        └── presentation/
            └── cubit/
                ├── courses_cubit.dart
                └── courses_state.dart
```

## Clean Code

The code is written with small, focused classes, descriptive names, and a clear separation of responsibilities between layers.

## Error Handling

The app uses a dedicated error handler that converts exceptions into app-level errors, so the UI can show a clear message.

## Getting Started

### Prerequisites

- Flutter SDK
- A Firebase project with Firebase AI enabled

### Run the project

```bash
git clone <repository-url>
cd edu_app
flutter pub get
flutter run
```

Connect the app to your own Firebase project before running it.

## Roadmap
- [x] Course generation and storage
- [ ] Quiz generation and storage
