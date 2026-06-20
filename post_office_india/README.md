# India Post — Insurance & Schemes Advisor

A complete, self-contained Flutter app. No Firebase, no external services, no internet required. 100% local — built to run with zero dependency-resolution risk.

## What it does
- Local login: Name, Phone, Date of Birth, Gender (no OTP, no backend)
- Auto-calculates age from DOB
- Recommends suitable government savings schemes & insurance plans based on age + gender
- Explore tab: full filterable list (category, gender, age range, search)
- Apply flow with reference number generation
- Savings maturity calculator (PPF, NSC, KVP, SCSS, SSY)
- Profile page with logout

## Run it — exact steps
 Open a terminal **inside that folder**
 Run, one at a time:
   ```
   flutter clean
   flutter pub get
   flutter run
   ```
 Select your Pixel 8 (or any connected device / emulator) when prompted.

## Project structure
```
lib/main.dart          → entire app (single file, ~1400 lines)
android/                → minimal, clean Gradle config (Kotlin DSL)
pubspec.yaml            → only flutter + cupertino_icons
```
