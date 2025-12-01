# Todo Frontend - Flutter Clean Architecture

Flutter application built with Clean Architecture pattern, BLoC state management, and full integration with the Todo Backend API.

## Features

- ✅ Authentication (Login/Register)
- ✅ Todo Management (CRUD operations)
- ✅ Tag Management
- ✅ Reminder Management
- ✅ Transaction Management
- ✅ Budget Management
- ✅ Event Management
- ✅ Expense Category Management

## Architecture

The project follows Clean Architecture principles with three main layers:

- **Domain Layer**: Entities, Repository Interfaces, Use Cases
- **Data Layer**: Data Sources, Repository Implementations, API Client
- **Presentation Layer**: BLoCs, Pages, Widgets

## Setup

1. Install dependencies:
```bash
flutter pub get
```

2. Generate code (Freezed, JSON serialization):
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

3. Update API base URL in `lib/data/datasources/api_client.dart`:
```dart
static const String baseUrl = 'http://YOUR_BACKEND_URL:3000/api';
```

4. Run the app:
```bash
flutter run
```

## Project Structure

```
lib/
├── app/                    # Presentation layer
│   ├── bloc/              # BLoC state management
│   │   ├── auth/
│   │   └── todo/
│   └── pages/             # UI pages
│       ├── login_page.dart
│       ├── register_page.dart
│       ├── home_page.dart
│       └── todo_list_page.dart
├── data/                   # Data layer
│   ├── datasources/       # API data sources
│   └── repositories/      # Repository implementations
├── domain/                 # Domain layer
│   ├── entities/          # Business entities
│   └── repositories/      # Repository interfaces
├── initializer/           # Dependency injection
│   └── injection.dart
├── shared/                # Shared utilities
│   └── utils/
└── main.dart              # App entry point
```

## Dependencies

- **flutter_bloc**: State management
- **dio**: HTTP client
- **get_it**: Dependency injection
- **freezed**: Immutable data classes
- **json_annotation**: JSON serialization
- **equatable**: Value equality

## Backend Integration

The app connects to the Todo Backend API. Make sure the backend is running and accessible at the configured base URL.

## Notes

- All API responses are expected to follow the backend's response format
- Authentication tokens are stored securely using SharedPreferences
- The app uses BLoC pattern for predictable state management
- Code generation is required for Freezed and JSON serialization
