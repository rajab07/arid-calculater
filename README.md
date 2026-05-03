# Arid GPA Calculator

A comprehensive Flutter application for calculating GPA, CGPA, and Percentage for Arid University students.

## Features

- **GPA Calculator**: Calculate semester GPA by adding subjects with grades and credit hours
- **CGPA Calculator**: View overall CGPA from all saved semesters
- **Percentage Calculator**: Convert CGPA to percentage (CGPA × 25)
- **Local Storage**: Save semesters and subjects using Drift (SQLite)
- **AdMob Integration**: Banner and interstitial ads
- **Material 3 UI**: Modern, clean, and responsive design

## Grade System (Arid University)

| Grade | Points |
|-------|--------|
| A     | 4.00   |
| A-    | 3.67   |
| B+    | 3.33   |
| B     | 3.00   |
| B-    | 2.67   |
| C+    | 2.33   |
| C     | 2.00   |
| C-    | 1.67   |
| D     | 1.00   |
| F     | 0.00   |

## Tech Stack

- **Flutter**: Latest stable version
- **State Management**: GetX
- **Database**: Drift (SQLite)
- **Ads**: Google Mobile Ads (AdMob)
- **Architecture**: MVC Pattern

## Getting Started

1. **Install Dependencies**:
   ```bash
   flutter pub get
   ```

2. **Generate Database Code**:
   ```bash
   dart run build_runner build
   ```

3. **Run the App**:
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── core/
│   ├── constants/
│   │   └── app_constants.dart
│   └── utils/
│       └── gpa_calculator.dart
├── data/
│   ├── db/
│   │   ├── database.dart
│   │   └── database.g.dart
│   ├── models/
│   │   ├── subject.dart
│   │   └── semester.dart
│   └── dao/
│       ├── subject_dao.dart
│       └── semester_dao.dart
├── controllers/
│   ├── gpa_controller.dart
│   ├── cgpa_controller.dart
│   ├── ads_controller.dart
│   └── database_controller.dart
├── views/
│   ├── screens/
│   │   ├── splash_screen.dart
│   │   ├── home_screen.dart
│   │   ├── gpa_screen.dart
│   │   ├── cgpa_screen.dart
│   │   ├── history_screen.dart
│   └── widgets/
│       ├── subject_card.dart
│       └── add_subject_dialog.dart
├── services/
│   └── ads_service.dart
├── routes/
│   └── app_routes.dart
└── main.dart
```

## AdMob Setup

For production, replace the test ad unit IDs in `AdsController` with your real AdMob ad unit IDs:

```dart
// In AdsController
adUnitId: kReleaseMode
  ? 'ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX' // Your real banner ad unit ID
  : 'ca-app-3940256099942544/9214589741', // Test banner ad unit ID
```

## Calculations

- **GPA**: Σ(GradePoints × CreditHours) / Σ(CreditHours)
- **CGPA**: Σ(All GradePoints × CH) / Total CH
- **Percentage**: CGPA × 25

## License

This project is for educational purposes.
