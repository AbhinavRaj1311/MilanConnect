# MilanConnect

A production-grade matrimonial Flutter application built with Clean Architecture, BLoC state management, and Firebase integration. MilanConnect provides a modern, secure platform for users to create profiles, connect, and find compatible partners.

## Version

**v1.1**

## Overview

MilanConnect is a full-stack Flutter matrimonial application designed to demonstrate professional mobile development practices. The application implements a layered Clean Architecture with clear separation of concerns across Presentation, Domain, and Data layers. It features Firebase-powered authentication, Cloud Firestore for profile data storage, and a comprehensive user profile system covering personal details, education, career, lifestyle, family background, and partner preferences.

## Features

- **Email Authentication** — Sign in and sign up with email and password via Firebase Authentication
- **User Registration** — Full registration flow with name, email, and password
- **Profile Management** — Comprehensive user profile system with support for:
  - Personal information (name, date of birth, gender, location, about me)
  - Education details (qualification, college, field of study)
  - Career information (profession, company, experience)
  - Lifestyle preferences (height, food preference, smoking, drinking, interests)
  - Family background (family type, location, siblings)
  - Partner preferences (age range, location, education, profession, lifestyle)
- **Photo Management** — Profile photo URL support with multiple photo storage
- **Route Guards** — Authentication-aware navigation with automatic redirects
- **Dark Mode Support** — System-responsive light and dark theme with Material 3
- **Form Validation** — Input validation on login and registration forms
- **Error Handling** — Typed failure classes for server, network, auth, cache, unauthorized, forbidden, and not-found errors
- **Push Notifications** — Firebase Cloud Messaging integration
- **Crash Reporting** — Firebase Crashlytics integration
- **Reusable Widgets** — Shared UI components (loading indicator)

## Tech Stack

| Technology | Purpose |
|---|---|
| **Flutter** | Cross-platform UI framework |
| **Dart** | Programming language |
| **BLoC (flutter_bloc)** | State management |
| **Provider** | Dependency provision |
| **Firebase Auth** | Email/password authentication |
| **Cloud Firestore** | Profile data storage |
| **Firebase Crashlytics** | Crash reporting |
| **Firebase Cloud Messaging** | Push notifications |
| **Dio** | HTTP client for REST API calls |
| **GetIt** | Service locator / dependency injection |
| **GoRouter** | Declarative routing with guards |
| **Freezed** | Immutable data classes and unions |
| **json_serializable** | JSON serialization code generation |
| **build_runner** | Code generation runner |
| **Dartz** | Functional programming (Either type) |
| **Equatable** | Value equality for entities and states |
| **Cached Network Image** | Image loading and caching |
| **Image Picker** | Photo selection |
| **Shared Preferences** | Local key-value storage |
| **Flutter Local Notifications** | Local notification display |
| **intl** | Internationalization utilities |
| **Mocktail** | Mocking library for tests |
| **bloc_test** | BLoC testing utilities |

## Architecture

MilanConnect follows **Clean Architecture** principles with three distinct layers:

```
┌─────────────────────────────────┐
│       Presentation Layer        │
│   (BLoC, Pages, Widgets)        │
├─────────────────────────────────┤
│         Domain Layer            │
│ (Entities, Use Cases, Repos)    │
├─────────────────────────────────┤
│          Data Layer             │
│ (Models, Data Sources, Repos)   │
├─────────────────────────────────┤
│          Core Layer             │
│ (Config, Errors, Network,       │
│  Routes, Theme, Widgets)        │
└─────────────────────────────────┘
```

### Layer Responsibilities

- **Presentation** — UI pages, BLoC state management, user interaction handling
- **Domain** — Business entities, use case definitions, repository contracts (abstractions)
- **Data** — Repository implementations, remote data sources, data models with serialization
- **Core** — Shared infrastructure: environment config, error types, API client, routing, theming, reusable widgets

## Project Structure

```
lib/
├── core/
│   ├── config/
│   │   └── env.dart                          # Environment configuration (.env loader)
│   ├── constants/
│   │   └── app_constants.dart                # Application-wide constants
│   ├── errors/
│   │   └── failure.dart                      # Typed failure classes
│   ├── network/
│   │   └── api_client.dart                   # Dio-based HTTP client wrapper
│   ├── routes/
│   │   └── app_router.dart                   # GoRouter configuration with auth guards
│   ├── theme/
│   │   └── app_theme.dart                    # Material 3 light/dark theme
│   └── widgets/
│       └── loading_indicator.dart            # Reusable loading spinner
├── features/
│   ├── auth/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   └── remote_auth_datasource.dart
│   │   │   └── repositories/
│   │   │       └── auth_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── user.dart
│   │   │   ├── repositories/
│   │   │   │   └── auth_repository.dart
│   │   │   └── usecases/
│   │   │       ├── get_current_user.dart
│   │   │       ├── sign_in.dart
│   │   │       └── sign_up.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   ├── auth_bloc.dart
│   │       │   ├── auth_event.dart
│   │       │   └── auth_state.dart
│   │       └── pages/
│   │           ├── login_page.dart
│   │           └── register_page.dart
│   ├── home/
│   │   └── presentation/
│   │       └── pages/
│   │           └── home_page.dart
│   └── profile/
│       ├── data/
│       │   ├── datasources/
│       │   │   └── remote_profile_datasource.dart
│       │   ├── models/
│       │   │   ├── profile_model.dart
│       │   │   ├── profile_model.freezed.dart
│       │   │   └── profile_model.g.dart
│       │   └── repositories/
│       │       └── profile_repository_impl.dart
│       ├── domain/
│       │   ├── entities/
│       │   │   └── profile.dart
│       │   └── repositories/
│       │       └── profile_repository.dart
│       └── presentation/
│           └── pages/
│               └── profile_setup_page.dart
├── injection_container.dart                  # GetIt service locator setup
└── main.dart                                 # Application entry point
```

## State Management

MilanConnect uses **BLoC (Business Logic Component)** via `flutter_bloc` for state management:

- **AuthBloc** — Manages authentication state with events: `AppStarted`, `SignInRequested`, `SignUpRequested`, `SignOutRequested`
- **AuthState** — Tracks auth status (`initial`, `loading`, `authenticated`, `unauthenticated`, `failure`), the current user, profile completion status, and error messages
- States and events extend `Equatable` for reliable equality comparison

The BLoC is provided at the root of the widget tree via `BlocProvider` and consumed in pages using `BlocConsumer` for simultaneous state listening and UI building.

## Authentication

Authentication is implemented through **Firebase Authentication** with email/password sign-in:

- `RemoteAuthDataSource` — Interfaces with `FirebaseAuth` for sign-in, sign-up, sign-out, and current user retrieval
- `AuthRepositoryImpl` — Wraps the data source with `Either<Failure, User>` return types for functional error handling
- `SignIn` / `SignUp` / `GetCurrentUser` — Domain-layer use cases that encapsulate single authentication operations
- `AuthBloc` — Orchestrates the authentication flow and emits corresponding states

User credentials are handled exclusively through Firebase SDK. No passwords or tokens are stored locally in application code.

## Firebase

The following Firebase services are integrated:

| Service | Package | Usage |
|---|---|---|
| **Firebase Core** | `firebase_core` | Firebase initialization |
| **Firebase Authentication** | `firebase_auth` | Email/password authentication |
| **Cloud Firestore** | `cloud_firestore` | Profile data storage and retrieval |
| **Firebase Cloud Messaging** | `firebase_messaging` | Push notification support |
| **Firebase Crashlytics** | `firebase_crashlytics` | Crash reporting and diagnostics |

> **Note:** Firebase configuration files (`google-services.json` for Android) must be provided by the developer. See [Configuration](#environment-variables--configuration) below.

## API / Networking

MilanConnect includes a generic REST API client built with **Dio**:

- `ApiClient` — Wrapper around Dio with typed `get<T>` and `post<T>` methods
- Automatic error mapping from `DioException` to typed `Failure` subclasses:
  - Connection timeout → `NetworkFailure`
  - HTTP 401 → `UnauthorizedFailure`
  - HTTP 403 → `ForbiddenFailure`
  - HTTP 404 → `NotFoundFailure`
  - Other server errors → `ServerFailure`
- Base URL is loaded from environment configuration at startup

## Dependency Injection

Dependency injection uses **GetIt** as a service locator, configured in `injection_container.dart`:

```
Dio → ApiClient → DataSources → Repositories → Use Cases → BLoCs
```

All dependencies are registered during app startup via `configureDependencies()`:

- **Singletons** — Dio, ApiClient, FirebaseAuth, FirebaseFirestore, FirebaseMessaging
- **Factories** — Data sources, repositories, use cases, and BLoCs (new instance per request)

## Navigation

Routing is handled by **GoRouter** with authentication-aware redirects:

| Route | Page | Description |
|---|---|---|
| `/login` | `LoginPage` | Email/password sign-in form |
| `/register` | `RegisterPage` | New account registration form |
| `/profile-setup` | `ProfileSetupPage` | Profile completion page |
| `/home` | `HomePage` | Main application screen |

**Route guards:**
- Unauthenticated users are redirected to `/login`
- Authenticated users without a complete profile are redirected to `/profile-setup`
- The router refreshes automatically when `AuthBloc` state changes via `GoRouterRefreshStream`

## Data Models

### Domain Entities

Domain entities are plain Dart classes extending `Equatable`:

- `User` — Authentication identity (uid, email, displayName, photoUrl, isEmailVerified)
- `Profile` — Complete user profile with nested value objects:
  - `Education` (qualification, college, fieldOfStudy)
  - `Career` (profession, company, experienceYears)
  - `Lifestyle` (heightCm, foodPreference, smoking, drinking, interests)
  - `Family` (familyType, familyLocation, siblings)
  - `PartnerPreference` (age range, location, education, profession, lifestyle)

### Data Models

Data-layer models use **Freezed** for immutable class generation and **json_serializable** for JSON serialization:

- `ProfileModel` — Freezed data class with `fromJson`/`toJson` and bidirectional domain conversion (`toDomain()` / `fromDomain()`)
- Nested models: `EducationModel`, `CareerModel`, `LifestyleModel`, `FamilyModel`, `PartnerPreferenceModel`

Generated files: `*.freezed.dart` (immutable classes), `*.g.dart` (JSON serialization)

## Testing

The project includes unit tests using `flutter_test`, `mocktail`, and `bloc_test`:

| Test File | Description |
|---|---|
| `test/features/auth/domain/usecases/sign_in_test.dart` | Tests the `SignIn` use case with a mocked `AuthRepository` |
| `test/features/auth/presentation/bloc/auth_bloc_test.dart` | Tests `AuthBloc` initial state and sign-in event flow |
| `test/widget_test.dart` | Placeholder test (app requires Firebase initialization) |

Run tests:

```bash
flutter test
```

## Code Generation

The project uses `build_runner` with `freezed` and `json_serializable` for code generation.

To regenerate models after modifying Freezed-annotated classes:

```bash
dart run build_runner build --delete-conflicting-outputs
```

Generated files:
- `profile_model.freezed.dart` — Immutable class implementations
- `profile_model.g.dart` — JSON serialization logic

## Requirements

| Requirement | Version |
|---|---|
| **Flutter** | 3.47.2 or later (stable channel) |
| **Dart** | 3.13.2 or later |
| **Android SDK** | Compile SDK 36, Target SDK 34 |
| **Java** | JDK 17 |
| **Kotlin** | 2.4.0 |
| **Gradle** | 8.x (via wrapper) |

## Installation

```bash
# Clone the repository
git clone https://github.com/AbhinavRaj1311/MilanConnect.git
cd MilanConnect

# Install dependencies
flutter pub get

# Run code generation (required for Freezed models)
dart run build_runner build --delete-conflicting-outputs

# Run the application
flutter run
```

## Android Setup

1. **Android SDK**: Ensure Android SDK is installed with compile SDK level 36
2. **Emulator or Device**: Set up an Android emulator (API 34 recommended) or connect a physical device
3. **Firebase**: Place your `google-services.json` file in `android/app/`

### Starting an Emulator

```bash
# List available emulators
flutter emulators

# Launch an emulator
flutter emulators --launch <emulator_name>

# Verify connected devices
flutter devices
```

### Running the Application

```bash
flutter run
```

## Build APK

```bash
# Debug build
flutter build apk --debug
```

The generated APK will be located at:

```
build/app/outputs/flutter-apk/app-debug.apk
```

For a release build (requires signing configuration):

```bash
flutter build apk --release
```

## Environment Variables / Configuration

### Firebase Setup

1. Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
2. Register an Android app with package name `com.example.milan_connect`
3. Download `google-services.json` and place it in `android/app/`
4. Enable **Email/Password** authentication in Firebase Console → Authentication → Sign-in method

### API Configuration

The application loads API configuration from a `.env` file in the project root:

```
BASE_API_URL=https://your-api-url.com
```

If no `.env` file is present, the app uses a default placeholder URL.

> **Important:** Never commit `.env` files, `google-services.json`, API keys, passwords, tokens, or Firebase credentials to version control.

## Troubleshooting

### Gradle / Android SDK Issues

**compileSdk version mismatch:**
The project uses `compileSdk = 36`. Ensure your Android SDK has API level 36 installed via Android Studio SDK Manager.

**Java version:**
The project requires JDK 17. Verify with:
```bash
java -version
```

### Firebase Initialization Failure

If Firebase fails to initialize, ensure:
- `google-services.json` is placed in `android/app/`
- The package name in `google-services.json` matches `com.example.milan_connect`
- Firebase project has the correct SHA-1 fingerprint registered

### Code Generation Errors

If Freezed/json_serializable models are out of date:
```bash
dart run build_runner build --delete-conflicting-outputs
```

### Dependency Resolution

If `flutter pub get` fails:
```bash
flutter clean
flutter pub get
```

## Git Workflow

```bash
# Pull latest changes
git pull origin main

# Create a feature branch
git checkout -b feature/your-feature-name

# Make changes, then stage
git add .

# Commit with a descriptive message
git commit -m "feat: description of changes"

# Push branch
git push origin feature/your-feature-name

# After merge, return to main
git checkout main
git pull origin main
```

## License

This project is licensed under the **MIT License**. See the [LICENSE](LICENSE) file for details.

## Author

**Abhinav Raj**

GitHub: [https://github.com/AbhinavRaj1311](https://github.com/AbhinavRaj1311)
