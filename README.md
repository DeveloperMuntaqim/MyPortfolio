# 🌐 Live Portfolio Website

🔗 **Live Website:**  
👉 https://ghulam-muntaqim-portfolio.vercel.app/#/

---

> 💼 This is my personal portfolio website.  
> Clients can view it directly by clicking the link above — no need to download or run the project locally.

---

# 🚀 Flutter Portfolio Website

A modern, responsive portfolio website built with Flutter that works on Android and Web. Features beautiful animations, dark/light theme toggle, and Firebase integration.

## ✨ Features

- 🎨 **Modern UI Design** - Clean, professional design with glass morphism effects
- 🌓 **Dark/Light Theme** - Smooth theme switching with persistent state
- 📱 **Fully Responsive** - Works perfectly on Mobile, Tablet, and Desktop
- 🎭 **Smooth Animations** - Eye-catching animations using animate_do and flutter_animate
- 🔥 **Firebase Integration** - Contact form with Firestore database
- 📊 **Dynamic Content** - Easy-to-update JSON files for projects, skills, and experience
- ⚡ **Performance Optimized** - Fast loading and smooth scrolling
- 🎯 **Clean Architecture** - Well-organized code structure

## 📱 Sections

1. **Hero Section** - Name, title, and introduction
2. **About Me** - Personal information and statistics
3. **Skills** - Animated skill bars grouped by category
4. **Projects** - Portfolio projects with filtering
5. **Experience** - Work history timeline
6. **Contact** - Contact form and social links
7. **Footer** - Copyright and social media links

## 🛠️ Tech Stack

- **Flutter** 3.22.2
- **GetX** - State management
- **Firebase** - Backend & hosting
- **Google Fonts** - Typography
- **Animate Do** - Animations
- **Font Awesome** - Icons

## 📋 Prerequisites

- Flutter SDK (3.22.2 or higher)
- Dart SDK
- Android Studio / VS Code
- Firebase account (free)
- Git

## 🚀 Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/yourusername/flutter_portfolio.git
cd flutter_portfolio
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Set Up Firebase

#### Option A: Using FlutterFire CLI (Recommended)

```bash
# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Firebase
flutterfire configure
```

This will automatically:
- Create/select a Firebase project
- Register your apps
- Generate `firebase_options.dart` with correct configuration

#### Option B: Manual Setup

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new project
3. Add Web and Android apps
4. Copy the configuration values
5. Update `firebase_options.dart` with your values

### 4. Enable Firestore Database

1. In Firebase Console, go to **Firestore Database**
2. Click **Create Database**
3. Choose **Start in test mode** (for development)
4. Set up security rules:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /contacts/{document=**} {
      allow write: if true;  // Anyone can write
      allow read: if false;  // Only you can read (via Firebase Console)
    }
  }
}
```

### 5. Update Your Content

Edit these files with your information:

#### `lib/core/constants/app_constants.dart`
```dart
static const String name = "Your Name";
static const String title = "Your Title";
static const String email = "your.email@example.com";
// ... other personal info
```

#### `assets/data/projects.json`
```json
[
  {
    "id": "1",
    "title": "Your Project",
    "description": "Project description",
    "technologies": ["Flutter", "Firebase"],
    // ... other fields
  }
]
```

#### `assets/data/skills.json`
```json
[
  {
    "id": "1",
    "name": "Flutter",
    "proficiency": 95,
    "category": "Mobile Development"
  }
]
```

#### `assets/data/experience.json`
```json
[
  {
    "id": "1",
    "company": "Your Company",
    "position": "Your Position",
    // ... other fields
  }
]
```

### 6. Run the App

#### Web
```bash
flutter run -d chrome
```

#### Android
```bash
flutter run -d android
```

#### Build for Production
```bash
# Web
flutter build web --release

# Android
flutter build apk --release
flutter build appbundle --release
```

## 🌐 Deploy to Firebase Hosting

### 1. Install Firebase CLI

```bash
npm install -g firebase-tools
```

### 2. Login to Firebase

```bash
firebase login
```

### 3. Initialize Firebase Hosting

```bash
firebase init hosting
```

When prompted:
- Choose your Firebase project
- Set public directory to: `build/web`
- Configure as single-page app: `Yes`
- Set up automatic builds: `No`

### 4. Build and Deploy

```bash
# Build web version
flutter build web --release

# Deploy to Firebase
firebase deploy --only hosting
```

Your site will be live at: `https://your-project-id.web.app`

### 5. Custom Domain (Optional)

1. Go to Firebase Console > Hosting
2. Click "Add custom domain"
3. Follow the instructions to connect your domain

## 📁 Project Structure

```
flutter_portfolio/
├── lib/
│   ├── main.dart                    # App entry point
│   ├── core/
│   │   ├── constants/              # App constants
│   │   ├── theme/                  # Theme configuration
│   │   └── utils/                  # Utility functions
│   ├── data/
│   │   ├── models/                 # Data models
│   │   └── services/               # Firebase services
│   └── ui/
│       ├── screens/                # App screens
│       └── widgets/                # Reusable widgets
├── assets/
│   ├── data/                       # JSON data files
│   └── images/                     # Images
├── firebase_options.dart           # Firebase configuration
└── pubspec.yaml                    # Dependencies
```

## 🎨 Customization

### Change Theme Colors

Edit `lib/core/theme/app_theme.dart`:

```dart
static const Color lightPrimary = Color(0xFF6366F1); // Change this
static const Color darkPrimary = Color(0xFF818CF8);  // And this
```

### Add New Section

1. Create widget file in `lib/ui/widgets/`
2. Import and add to `lib/ui/screens/home_screen.dart`
3. Update JSON files if needed

### Modify Animations

Adjust timing in widget files:
```dart
FadeInUp(
  duration: const Duration(milliseconds: 800),  // Adjust this
  delay: const Duration(milliseconds: 200),     // And this
  child: YourWidget(),
)
```

## 🐛 Troubleshooting

### Firebase Not Working

1. Check `firebase_options.dart` has correct values
2. Ensure Firebase is initialized in `main.dart`
3. Check Firestore security rules
4. Verify internet connection

### Build Errors

```bash
# Clean build
flutter clean
flutter pub get

# Rebuild
flutter run
```

### Web Deployment Issues

```bash
# Clear cache
flutter clean

# Rebuild web
flutter build web --release

# Redeploy
firebase deploy --only hosting --force
```

## 📱 Testing on Real Devices

### Android

```bash
# Connect device via USB (enable USB debugging)
flutter devices
flutter run -d <device-id>
```

### Web

```bash
# Run on specific browser
flutter run -d chrome
flutter run -d edge
```

## 🔒 Security Best Practices

1. **Firestore Rules**: Don't allow public read on contact forms
2. **API Keys**: Keep Firebase config file secure (already public by design)
3. **Validation**: Form validation is implemented
4. **Rate Limiting**: Consider adding rate limiting for contact form

## 📈 Performance Optimization

- Images are loaded from CDN (Unsplash)
- Lazy loading for sections
- Optimized animations
- Minimal dependencies
- Code splitting ready

## 🤝 Contributing

Feel free to fork this project and customize it for your needs!

## 📄 License

MIT License - feel free to use this for your portfolio!

## 🙋‍♂️ Support

If you have questions:
1. Check the code comments
2. Review Firebase documentation
3. Check Flutter documentation

## 🎉 Credits

- Design inspiration from modern portfolio websites
- Icons from Font Awesome
- Images from Unsplash
- Built with ❤️ using Flutter

---

**⭐ If you found this helpful, please star the repository!**