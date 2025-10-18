# 🚀 Excelerate Connect - Setup Guide

Complete step-by-step guide to set up and run the Excelerate Connect mobile app.

---

## 📋 Prerequisites

Before you begin, ensure you have the following installed:

### Required Software

| Software | Version | Download Link |
|----------|---------|---------------|
| Flutter SDK | 3.0+ | [flutter.dev](https://flutter.dev/docs/get-started/install) |
| Dart SDK | 3.0+ | Included with Flutter |
| Android Studio | Latest | [developer.android.com](https://developer.android.com/studio) |
| VS Code (Optional) | Latest | [code.visualstudio.com](https://code.visualstudio.com/) |
| Git | Latest | [git-scm.com](https://git-scm.com/) |
| Python | 3.x | [python.org](https://www.python.org/downloads/) |

### Verify Installation

```bash
# Check Flutter
flutter --version
flutter doctor

# Check Dart
dart --version

# Check Python
python --version

# Check Git
git --version
```

**Expected Output:**
- Flutter: 3.0.0 or higher
- Dart: 3.0.0 or higher
- Python: 3.x
- Git: Any recent version

---

## 🔧 Step-by-Step Setup

### Step 1: Clone the Repository

```bash
# Clone the project
git clone https://github.com/yourusername/excelerate_connect.git

# Navigate to project directory
cd excelerate_connect
```

### Step 2: Generate Mock Data

```bash
# Run the Python script
python generate_mock_data.py
```

**Expected Output:**
```
============================================================
Generating Firestore-compatible mock data...
============================================================

✅ Mock data generated successfully!
📁 File saved: mock_data.json

📊 Data Summary:
  • Users: 2
  • Programs: 6
  • Announcements: 3
  • Badges: 6
  • User Badges: 6
  • Registrations: 3
  • Feedback: 1
============================================================
```

### Step 3: Move Mock Data to Assets

```bash
# Create assets directory if it doesn't exist
mkdir -p assets/data

# Copy mock data
cp mock_data.json assets/data/

# Verify file exists
ls assets/data/mock_data.json
```

### Step 4: Install Flutter Dependencies

```bash
# Clean any previous builds
flutter clean

# Get all dependencies
flutter pub get
```

**Expected Output:**
```
Running "flutter pub get" in excelerate_connect...
Resolving dependencies...
+ provider 6.1.1
+ shared_preferences 2.2.2
+ intl 0.18.1
...
Got dependencies!
```

### Step 5: Verify pubspec.yaml

Open `pubspec.yaml` and ensure it contains:

```yaml
flutter:
  uses-material-design: true
  
  assets:
    - assets/data/mock_data.json
```

### Step 6: Run Flutter Doctor

```bash
flutter doctor
```

Fix any issues shown by flutter doctor before proceeding.

### Step 7: Connect Device or Start Emulator

**Option A: Physical Device**

1. Enable Developer Options on your Android device
2. Enable USB Debugging
3. Connect device via USB
4. Run: `flutter devices`

**Option B: Android Emulator**

```bash
# List available emulators
flutter emulators

# Launch an emulator
flutter emulators --launch <emulator_id>
```

**Option C: iOS Simulator (Mac only)**

```bash
open -a Simulator
```

### Step 8: Run the App

```bash
# Run in debug mode
flutter run

# Or specify a device
flutter run -d <device_id>
```

**Expected Output:**
```
Launching lib/main.dart on <device> in debug mode...
Running Gradle task 'assembleDebug'...
✓ Built build/app/outputs/flutter-apk/app-debug.apk.
Installing build/app/outputs/flutter-apk/app.apk...
Debug service listening on ws://127.0.0.1:xxxxx
```

---

## 🧪 Testing the App

### Test Credentials

Once the app launches, use these credentials to login:

**Primary Account:**
```
Email: sarah.johnson@email.com
Password: (any password works)
```

**Secondary Account:**
```
Email: demo@excelerate.com
Password: (any password works)
```

### Verify Core Features

✅ Login successfully  
✅ View home dashboard  
✅ Browse programs  
✅ Search and filter programs  
✅ View program details  
✅ Register for a program  
✅ View profile with stats  
✅ Check badges  
✅ Submit feedback

---

## 🛠️ Troubleshooting

### Issue 1: Asset Not Found

**Error:** `Unable to load asset: assets/data/mock_data.json`

**Solution:**
```bash
# Verify file exists
ls assets/data/mock_data.json

# If missing, regenerate
python generate_mock_data.py
cp mock_data.json assets/data/

# Clean and rebuild
flutter clean
flutter pub get
flutter run
```

### Issue 2: Gradle Build Failure

**Error:** `FAILURE: Build failed with an exception`

**Solution:**
```bash
# Navigate to android folder
cd android

# Clean Gradle
./gradlew clean

# Go back to root
cd ..

# Clean Flutter
flutter clean
flutter pub get
flutter run
```

### Issue 3: Provider Not Found

**Error:** `Could not find a provider`

**Solution:**
Ensure `main.dart` has all providers registered:

```dart
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => AuthProvider(dataService)),
    ChangeNotifierProvider(create: (_) => ProgramProvider(dataService)),
    ChangeNotifierProvider(create: (_) => UserProvider(dataService)),
  ],
  child: const ExcelerateApp(),
)
```

### Issue 4: Badge Name Conflict

**Error:** `The name 'Badge' is defined in multiple libraries`

**Solution:**
Add import aliases in affected files:

```dart
import '../models/badge.dart' as models;

// Then use:
List<models.Badge> badges = ...;
```

### Issue 5: Hot Reload Not Working

**Solution:**
```bash
# Press 'R' in terminal for hot restart
R

# Or stop and restart
flutter run
```

---

## 📱 Building for Production

### Debug Build

```bash
flutter build apk --debug
```

Output: `build/app/outputs/flutter-apk/app-debug.apk`

### Release Build

```bash
flutter build apk --release
```

Output: `build/app/outputs/flutter-apk/app-release.apk`

### App Bundle (for Play Store)

```bash
flutter build appbundle --release
```

Output: `build/app/outputs/bundle/release/app-release.aab`

---

## 🔍 Development Tips

### Hot Reload

While app is running:
- Press `r` for hot reload
- Press `R` for hot restart
- Press `q` to quit

### View Logs

```bash
flutter logs
```

### Run Tests

```bash
flutter test
```

### Analyze Code

```bash
flutter analyze
```

### Format Code

```bash
dart format lib/
```

---

## 📊 Project Structure Verification

Verify your project has this structure:

```
excelerate_connect/
├── lib/
│   ├── main.dart
│   ├── app.dart
│   ├── config/         (2 files)
│   ├── models/         (6 files)
│   ├── services/       (1 file)
│   ├── providers/      (3 files)
│   ├── widgets/        (5 files)
│   └── screens/        (6 files)
├── assets/
│   └── data/
│       └── mock_data.json
├── test/
│   └── widget_test.dart
├── pubspec.yaml
└── generate_mock_data.py
```

### File Count Check

```bash
# Count Dart files
find lib -name "*.dart" | wc -l
# Should show: 25

# Verify mock data exists
ls assets/data/mock_data.json
# Should show: assets/data/mock_data.json
```

---

## 🎯 Next Steps

After successful setup:

1. **Explore the App**
    - Login with test credentials
    - Navigate through all screens
    - Test all features

2. **Review Documentation**
    - Read [TECHNICAL_DOCUMENTATION.md](./TECHNICAL_DOCUMENTATION.md)
    - Check [QUICK_REFERENCE.md](./QUICK_REFERENCE.md)
    - Review [README.md](./README.md)

3. **Customize**
    - Update app name in `pubspec.yaml`
    - Change app icon
    - Modify theme colors in `lib/config/theme.dart`

4. **Plan Backend Integration**
    - Set up Firebase project
    - Configure Firebase Authentication
    - Set up Cloud Firestore
    - Migrate mock data to Firestore

---

## 📞 Getting Help

If you encounter issues:

1. **Check Flutter Doctor**
   ```bash
   flutter doctor -v
   ```

2. **Search Error Messages**
    - Google the exact error message
    - Check [StackOverflow](https://stackoverflow.com/questions/tagged/flutter)

3. **Clean and Retry**
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```

4. **Check Dependencies**
   ```bash
   flutter pub outdated
   flutter pub upgrade
   ```

---

## ✅ Setup Checklist

- [ ] Flutter SDK installed (3.0+)
- [ ] Android Studio / VS Code installed
- [ ] Python installed (3.x)
- [ ] Git installed
- [ ] Project cloned
- [ ] Mock data generated
- [ ] Mock data copied to assets/data/
- [ ] Flutter dependencies installed (`flutter pub get`)
- [ ] Flutter doctor shows no errors
- [ ] Device/emulator connected
- [ ] App runs successfully
- [ ] Can login with test credentials
- [ ] All screens accessible
- [ ] All features working

---

## 🎉 Success!

If you've completed all steps and the app runs successfully, you're ready to start development!

**Test Credentials Reminder:**
```
Email: sarah.johnson@email.com
Password: (any)
```

**Key Commands:**
```bash
flutter run          # Run the app
flutter test         # Run tests
flutter analyze      # Analyze code
flutter clean        # Clean build files
```

---

**Setup Guide Version:** 1.0  
**Last Updated:** October 2025  
**Project:** Excelerate Connect v1.0.0