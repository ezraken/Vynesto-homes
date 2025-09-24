# VYNESTO

Cross-platform mobile app for student housing, shopping, services, and rewards.

## Tech Stack
- Flutter (Android/iOS)
- Supabase (Postgres, Auth, Storage)
- Google Maps
- Modern UI (light blue/white, icons, images)

## Features
- Role-based access: Student, Landlord, Vendor, Admin
- Property booking (escrow workflow)
- Shop products & request services
- Rewards wallet & dashboards
- Support center & legal pages
- Payments (mock gateway, M-Pesa, card, PayPal hooks)
- Google Maps property browsing with dynamic markers and filters
- Responsive layouts for all screens

## Getting Started
1. Install Flutter & Dart SDK
2. Clone this repo
3. Run `flutter pub get`
4. Configure Supabase credentials in `lib/config.dart`
5. Run `flutter run` for Android/iOS

## Deployment
- Android: Build with `flutter build apk --release`. APK is at `build/app/outputs/flutter-apk/app-release.apk`. Transfer to device and install.
- iOS: Build with Xcode or `flutter build ios` (see Flutter docs for setup).

## Folder Structure
- `lib/` - Main app code
- `assets/` - Images, icons
- `test/` - Unit & widget tests

## Supabase Setup
- See `lib/supabase_schema.md` for database tables, roles, and policies.
- Add your Supabase URL and anon key to `lib/config.dart`.

---
For more details, see the documentation and Supabase setup guide.
