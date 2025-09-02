# Flutter Shopping App

## Project Overview
A beautiful, fully localized shopping app built with Flutter and Dart. The app demonstrates core Dart concepts, OOP, and modern Flutter UI practices. It supports English and Arabic, features smooth navigation, and includes input validation, animations, and a responsive layout.

## Screenshots

### Welcome Screen
![Welcome Screen](assets/screenshots/welcome_screen.png)

### Login Screen
![Login Screen](assets/screenshots/login.png)

### Login with Validations
![Login Validations](assets/screenshots/login_validations.png)

### Sign Up with Validations
![Sign Up Validations](assets/screenshots/signup_with_validations.png)

## Features
- **Aesthetic Welcome Screen**: Custom font, images (local & online), language switcher, and navigation buttons.
- **Sign Up & Sign In**: Forms with validation, success dialogs, and animated navigation to the main app.
- **Animated Navigation**: Smooth fade transitions between screens.
- **Shopping Home**:
  - AppBar with localized title
  - Horizontal PageView for featured products
  - GridView for product cards (add-to-cart with SnackBar)
  - ListView for hot offers
- **Localization**: English and Arabic support using ARB files. All UI text is localized.
- **Responsive UI**: Works on different device sizes.

## Setup Instructions

1. **Clone the repository**
   ```sh
   git clone <your-repo-url>
   cd Flutter_Shopping_App
   ```

2. **Create Asset Folders**
   - In your project root, create:
     - `assets/images/` (add at least one image, e.g., `local_image.jpg`)
     - `assets/fonts/` (add `Suwannaphum-Regular.ttf` from [Google Fonts](https://fonts.google.com/specimen/Suwannaphum))
     - `assets/l10n/` (contains `app_en.arb` and `app_ar.arb`)

3. **Check pubspec.yaml**
   Ensure the following is present:
   ```yaml
   flutter:
     uses-material-design: true
     assets:
       - assets/images/
       - assets/l10n/
     fonts:
       - family: Suwannaphum
         fonts:
           - asset: assets/fonts/Suwannaphum-Regular.ttf
   ```

## Notes
- To switch languages, use the language icon on the Welcome Screen.
- All text is localized; you can add more languages by extending the ARB files in `assets/l10n/`.
- For any issues, check that all asset paths and files exist as described above.
