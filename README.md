# 📱 Excelerate Connect

> A mobile-first platform connecting learners with global experiential learning opportunities

[![Flutter](https://img.shields.io/badge/Flutter-3.0%2B-02569B?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.0%2B-0175C2?logo=dart)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-lightgrey.svg)](https://github.com/yourusername/excelerate_connect)

## ✨ Features

- 🔐 **Secure Authentication** - User login with session persistence
- 🏠 **Personalized Dashboard** - Featured programs and announcements
- 🔍 **Smart Program Discovery** - Search and filter by category
- 📋 **Detailed Program Info** - Complete program specifications and requirements
- ⚡ **One-Tap Registration** - Instant program enrollment
- 👤 **User Profile** - Track progress, badges, and micro-scholarships
- 🏆 **Gamification** - Earn badges and points for achievements
- 📊 **Progress Tracking** - Monitor completion status
- 💬 **Feedback System** - Rate and review completed programs

## 🎯 Quick Start

### Prerequisites

- Flutter SDK (3.0+)
- Dart SDK (3.0+)
- Android Studio / VS Code
- Android SDK / Xcode (for iOS)

### Installation

1. **Clone the repository**
   ```bash
   git@github.com:excelerate-connect-app/excelerate-connect-app.git
   cd excelerate_connect
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate mock data**
   ```bash
   python generate_mock_data.py
   ```
   This creates `mock_data.json` with sample users and programs.

4. **Run the app**
   ```bash
   flutter run
   ```

## 🧪 Testing

### Test Credentials

```
Email: sarah.johnson@email.com
Password: (any password)
```

```
Email: demo@excelerate.com
Password: (any password)
```

### Run Tests

```bash
flutter test
```

## 📁 Project Structure

```
lib/
├── main.dart                 # App entry point
├── app.dart                  # Root widget
├── config/                   # App configuration
│   ├── theme.dart           # Theme & colors
│   └── routes.dart          # Named routes
├── models/                   # Data models (6 models)
├── services/                 # Business logic
│   └── data_service.dart    # Mock data service
├── providers/                # State management (3 providers)
├── widgets/                  # Reusable components (5 widgets)
└── screens/                  # App screens (6 screens)
```

## 🛠️ Tech Stack

| Component | Technology |
|-----------|-----------|
| Framework | Flutter 3.0+ |
| Language | Dart 3.0+ |
| State Management | Provider |
| Navigation | Named Routes |
| Local Storage | SharedPreferences |
| UI Design | Material Design 3 |
| Architecture | Clean Architecture |

## 📱 Screens

1. **Login** - Authentication with email/password
2. **Home** - Dashboard with featured programs
3. **Programs** - Browse with search and filters
4. **Details** - Complete program information
5. **Profile** - User stats, badges, and enrolled programs
6. **Feedback** - Rate and review programs

## 🎨 Design

The app features a modern purple gradient theme with Material Design 3 principles:

- Primary: `#667EEA`
- Secondary: `#764BA2`
- Accent: `#FFD700`

## 🔄 Data Architecture

Currently using **mock JSON data** with a structure that mirrors Firebase Firestore for easy migration:

```json
{
  "users": [...],
  "programs": [...],
  "announcements": [...],
  "badges": [...],
  "registrations": [...],
  "feedback": [...]
}
```

## 🚀 Build & Deploy

### Debug Build
```bash
flutter build apk --debug
```

### Release Build
```bash
flutter build apk --release
```

### App Bundle (Play Store)
```bash
flutter build appbundle --release
```

## 📊 Stats

- **Total Files**: 27
- **Dart Files**: 25
- **Lines of Code**: ~4,150
- **Screens**: 6
- **Models**: 6
- **Providers**: 3
- **Widgets**: 5

## 🗺️ Roadmap

### Phase 1: MVP ✅
- [x] Core UI screens
- [x] Navigation flow
- [x] Mock data integration
- [x] State management

### Phase 2: Backend Integration 🔄
- [ ] Firebase Authentication
- [ ] Cloud Firestore database
- [ ] Cloud Storage
- [ ] Push notifications

### Phase 3: Advanced Features 📋
- [ ] Real-time chat
- [ ] Calendar integration
- [ ] Certificate downloads
- [ ] Social sharing
- [ ] Dark mode

## 👥 Team

**Excelerate Flutter Internship - Group 44**

- Eric Mwathi - Team Lead
- Wardah Zubair - GitHub Manager
- Ifeanyi Ndukwe - Project Lead
- Kajal Katiyar - Proposal Writer
- Niioduro Brown - Wireframe Designer
- Roshna Shrestha - Project Scribe
- Sambhrant Negi - Developer

## 📄 License

This project is part of the Excelerate Flutter Mobile Development Internship.

## 🙏 Acknowledgments

- Excelerate for the opportunity
- Flutter community for excellent documentation
- Material Design team for design guidelines

## 📞 Support

For issues or questions:
- Create an issue in this repository
- Contact: ericmutembei60@gmail.com
- Documentation: See `/docs` folder

## 🔗 Links

- [Flutter Documentation](https://docs.flutter.dev/)
- [Provider Package](https://pub.dev/packages/provider)
- [Material Design 3](https://m3.material.io/)
- [Project Documentation](./docs/TECHNICAL_DOCUMENTATION.md)

---

**Made with ❤️ by Group 44 | Excelerate Connect v1.0.0**
