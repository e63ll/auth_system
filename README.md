# Student Authentication System — Clean MVC + Repository Pattern

A complete student authentication system built with **pure Flutter/Dart**
(no external packages), following a clean **MVC** architecture enhanced with
the **Repository Pattern**, plus strict form validation.

## Features

- 4 screens: Login, Register, Forgot Password, Reset Password
- Full form validation with `GlobalKey<FormState>`
- Password visibility toggle, "Remember me", mandatory terms acceptance
- 6-digit OTP password-reset flow
- Loading indicators, SnackBars and success dialogs
- Simulated network layer (in-memory repository)

## Architecture

```
lib/
├── main.dart                      # Composition root (wiring)
├── models/                        # Data objects & request DTOs
│   ├── user_model.dart
│   ├── login_request.dart
│   ├── register_request.dart
│   └── reset_password_request.dart
├── repositories/                  # Data layer (Repository Pattern)
│   ├── auth_repository.dart       # Abstract contract
│   └── auth_repository_impl.dart  # In-memory implementation (simulated API)
├── controllers/                   # State management
│   └── auth_controller.dart       # AuthController extends ChangeNotifier
├── utils/
│   └── form_validators.dart       # Pure validation functions
└── views/auth/                    # UI layer (no business logic)
    ├── login_page.dart
    ├── register_page.dart
    ├── forgot_password_page.dart
    └── reset_password_page.dart
```

## Validation rules

| Field | Rule |
|---|---|
| Login identifier | required, ≥ 5 characters |
| Login password | required, ≥ 6 characters |
| Full name | required, ≥ 3 characters |
| Academic ID | digits only, 9–10 digits |
| University email | standard email regex |
| Password (register/reset) | ≥ 8 chars + 1 uppercase + 1 digit |
| Confirm password | must match exactly |
| OTP | exactly 6 digits |
| Terms checkbox | must be checked |

## How to run

```bash
flutter pub get
flutter run
```

## Demo flow

1. **Register** a new account (e.g. academic ID `123456789`, password `Abcdefg1`).
2. **Login** with the same credentials.
3. **Forgot password**: enter your email/ID → a 6-digit code is generated and
   printed in the console (`>>> [Demo] Password reset code for ...: 123456`).
4. **Reset password**: enter the code from the console + a new strong password.

## Tests

```bash
flutter test
```
