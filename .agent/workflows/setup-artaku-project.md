---
description: Setup Artaku Flutter project from scratch
---

# Artaku Project Setup Workflow

This workflow guides you through setting up the Artaku personal finance management application from scratch using Flutter 3.38.5.

## Prerequisites

Before starting, ensure you have:
- Flutter SDK 3.38.5 installed
- Android Studio or VS Code with Flutter extensions
- Android SDK configured
- Git installed

## Step 1: Verify Flutter Installation

```bash
flutter --version
```

Expected output should show Flutter 3.38.5 or compatible version.

## Step 2: Create Flutter Project

```bash
cd "d:/project flutter"
flutter create --org com.artaku --project-name artaku artaku
```

This creates a new Flutter project with proper package naming.

## Step 3: Navigate to Project Directory

```bash
cd artaku
```

## Step 4: Update pubspec.yaml

Replace the dependencies section in `pubspec.yaml` with the required packages:

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # State Management
  provider: ^6.1.1
  
  # Local Database
  sqflite: ^2.3.0
  path_provider: ^2.1.1
  
  # Secure Storage
  flutter_secure_storage: ^9.0.0
  shared_preferences: ^2.2.2
  
  # UI & Icons
  google_fonts: ^6.1.0
  flutter_svg: ^2.0.9
  
  # Charts
  fl_chart: ^0.65.0
  
  # Date & Time
  intl: ^0.18.1
  
  # Utilities
  uuid: ^4.2.1
  crypto: ^3.0.3
  
  # Form Validation
  email_validator: ^2.1.17

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.1
  mockito: ^5.4.4
  build_runner: ^2.4.7
```

## Step 5: Install Dependencies

```bash
flutter pub get
```

## Step 6: Create Project Directory Structure

Create the following directory structure:

```bash
mkdir -p lib/core/constants
mkdir -p lib/core/theme
mkdir -p lib/core/routes
mkdir -p lib/core/utils
mkdir -p lib/core/widgets
mkdir -p lib/data/models
mkdir -p lib/data/repositories
mkdir -p lib/data/services
mkdir -p lib/domain/entities
mkdir -p lib/domain/usecases/auth
mkdir -p lib/domain/usecases/transaction
mkdir -p lib/presentation/providers
mkdir -p lib/presentation/screens/splash
mkdir -p lib/presentation/screens/auth
mkdir -p lib/presentation/screens/dashboard/widgets
mkdir -p lib/presentation/screens/transaction/widgets
mkdir -p lib/presentation/screens/summary/widgets
mkdir -p lib/presentation/screens/settings
mkdir -p lib/presentation/widgets
mkdir -p assets/images
mkdir -p assets/icons
mkdir -p assets/fonts
```

## Step 7: Update Assets in pubspec.yaml

Add assets configuration:

```yaml
flutter:
  uses-material-design: true
  
  assets:
    - assets/images/
    - assets/icons/
  
  fonts:
    - family: Inter
      fonts:
        - asset: assets/fonts/Inter-Regular.ttf
        - asset: assets/fonts/Inter-Medium.ttf
          weight: 500
        - asset: assets/fonts/Inter-SemiBold.ttf
          weight: 600
        - asset: assets/fonts/Inter-Bold.ttf
          weight: 700
```

## Step 8: Download Inter Font

Download Inter font from Google Fonts and place in `assets/fonts/` directory.

## Step 9: Clean and Get Dependencies

```bash
flutter clean
flutter pub get
```

## Step 10: Verify Setup

Run the default Flutter app to ensure everything is configured correctly:

```bash
flutter run
```

## Step 11: Initialize Git Repository (if not already done)

```bash
git init
git add .
git commit -m "Initial Artaku project setup"
```

## Next Steps

After completing this setup:
1. Review the implementation plan in `.agent/artifacts/artaku_implementation_plan.md`
2. Begin Phase 1: Foundation implementation
3. Create the design system files (colors, typography, themes)
4. Set up the database service
5. Implement core models and repositories

## Troubleshooting

### Issue: Flutter version mismatch
**Solution:** Run `flutter upgrade` or install the specific version

### Issue: Dependencies conflict
**Solution:** Run `flutter pub upgrade --major-versions`

### Issue: Android SDK not found
**Solution:** Configure Android SDK path in Flutter settings

### Issue: Build fails
**Solution:** Run `flutter clean` then `flutter pub get`

---

**Workflow Version:** 1.0  
**Last Updated:** December 21, 2025
