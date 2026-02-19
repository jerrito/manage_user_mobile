# User Management System (UMS)

A Flutter mobile application for user authentication and profile management. Built with Clean Architecture and equipped with runtime security protections against reverse engineering and MITM attacks.

## Features

- **Authentication**: Sign up, sign in, and logout
- **Profile management**: View and edit user details (name, email, phone, bio)
- **Secure token storage**: Access and refresh tokens stored via Flutter Secure Storage
- **Responsive UI**: Layouts adapted for different screen sizes using `flutter_screenutil`
- **Form validation**: Email, password strength, phone, and full name validation

## Tech Stack

| Layer        | Technologies                               |
| ------------ | ------------------------------------------ |
| State        | BLoC (flutter_bloc)                        |
| DI           | GetIt                                      |
| HTTP         | Dio                                        |
| Storage      | Flutter Secure Storage                     |
| Architecture | Clean Architecture (Domain / Data / Presentation) |

## Project Structure

```
lib/
├── main.dart
└── src/
    ├── core/                    # Shared infrastructure
    │   ├── api_service.dart     # Dio HTTP client with retry, logging
    │   ├── connection_checker.dart
    │   ├── endpoints.dart       # API base URL and paths
    │   ├── exception.dart
    │   ├── token_storage.dart
    │   ├── use_case/
    │   └── security/            # freeRASP, SSL pinning
    ├── features/
    │   └── authentication/
    │       ├── data/            # Models, data sources, repository impl
    │       ├── domain/          # Entities, repositories, use cases
    │       └── presentation/    # BLoC, pages
    ├── service_locator.dart     # GetIt DI setup
    └── shared/
        ├── theme/
        ├── validation/
        └── widgets/
```

## Getting Started

### Prerequisites

- Flutter SDK ^3.8.0
- Dart ^3.8.0
- A running backend API (default: `http://localhost:3000`)

### Installation

```bash
git clone <repository-url>
cd user_management_system
flutter pub get
```

### Running the app

```bash
# Debug (with hot reload)
flutter run

# Release
flutter run --release

# Production build (obfuscated)
flutter build apk --obfuscate --split-debug-info=build/debug-info
```

### API configuration

Update `lib/src/core/endpoints.dart` to match your backend:

```dart
static const String baseUrl = 'http://localhost:3000';
static const String apiVersion = '/api/auth';
```

## Security

The app includes runtime protections against reverse engineering and MITM attacks.

### Reverse engineering protection

- **freeRASP**: Detects root/jailbreak, debuggers, emulators, app tampering, hooks, unofficial stores
- **ProGuard/R8**: Code shrinking and obfuscation in release builds
- **Backup disabled**: App data excluded from ADB backup
- **Screen capture blocking**: Enabled in release mode

### MITM protection

- **SSL certificate pinning**: Dio validates server certificates against pinned SHA-256 fingerprints
- **Network security config**: Cleartext (HTTP) traffic blocked except for localhost (development)
- **VPN detection**: freeRASP detects active system VPNs

### Production checklist

1. Replace placeholder signing certificate hash in `lib/src/core/security/app_security.dart`
2. Add your Apple Team ID in `app_security.dart` for iOS
3. Add server certificate fingerprint(s) in `lib/src/core/security/ssl_pinning_interceptor.dart`
4. Use an HTTPS base URL in `endpoints.dart`
5. Build with `--obfuscate --split-debug-info` for release

## Routes

| Route          | Screen     |
| -------------- | ---------- |
| `/login`       | Login      |
| `/register`    | Sign up    |
| `/home`        | Home       |
| `/edit-profile`| Edit profile |
