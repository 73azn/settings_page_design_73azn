# Settings Page Design 🔧

This is a Flutter project that demonstrates the implementation of a functional settings page. The page allows users to switch between light and dark themes and change the application's language between English and Arabic. User preferences are saved locally on the device for a persistent experience.

## 📸 Final App Screenshot

![demo live](assets/screen-20250930-075327.gif)

## ✅ Features Implemented

This application meets all the required objectives:

* **Theme Management:**
  * A "Theme" section with a toggle switch to alternate between Light and Dark modes.
  * Includes 🌞 (Light Mode) and 🌙 (Dark Mode) icons for better user experience.
  * The user's selected theme is saved and reloaded on app startup using the `shared_preferences` package.

* **Language Localization:**
  * A "Language" section with a dropdown menu to switch the app's language.
  * Supports two languages: English (en) and Arabic (ar).
  * Utilizes the `easy_localization` package to manage app-wide translations.

## 🛠️ Technologies & Packages Used

* **[Flutter](https://flutter.dev/) & [Dart](https://dart.dev/)**
* **[easy_localization](https://pub.dev/packages/easy_localization)**: For internationalization and language switching.
* **[shared_preferences](https://pub.dev/packages/shared_preferences)**: For persisting the theme choice locally.
* **[animated_theme_switcher](https://pub.dev/packages/animated_theme_switcher)**: To manage and apply themes across the application.

## 🚀 Getting Started

To run this project locally, follow these steps:

1.  **Clone the repository:**
    ```sh
    git clone https://github.com/Camp-management/settings-page-design-73azn
    ```

2.  **Navigate to the project directory:**
    ```sh
    cd settings_page_design
    ```

3.  **Install the dependencies:**
    ```sh
    flutter pub get
    ```

4.  **Run the app:**
    ```sh
    flutter run
    ```
