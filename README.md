# HairWise (Flutter / Dart)

Complete Flutter implementation converted directly from the 16 HairWise HTML design files in `design/`.

## Opening in Android Studio

1. Open the `flutter_app/` directory in **Android Studio** (or create a fresh Flutter project in Android Studio and copy `pubspec.yaml` and `lib/` into it).
2. If opening `flutter_app/` directly and you need the `android/` / `ios/` runner folders, run inside `flutter_app/`:
   ```bash
   flutter create .
   ```
3. Install dependencies and run:
   ```bash
   flutter pub get
   flutter run
   ```

## Architecture
- `lib/theme/hairwise_theme.dart`: Exact color, spacing, radius, and typography tokens (`Instrument Sans`, `Manrope`, `Fira Code`).
- `lib/constants/app_images.dart`: Hotlinked image URLs from the design files.
- `lib/state/hairwise_state.dart`: Reactive app state covering profile, questionnaire, assessments, bag/favourites, consultation bookings, and HairWise AI chat.
- `lib/widgets/`: Reusable components (`HairWiseNetworkImage`, `HairWiseBottomNav`, `HairWiseLogo`, `SegmentedPillBar`).
- `lib/screens/`: All 16 HairWise screens wired with full interactive navigation.
