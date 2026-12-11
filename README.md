 # Recipe Explorer

- **Student Name:** Chetan Jaisi
- **Student ID:** 2026991060
- **Flutter Version:** Flutter 3.50.3 • channel stable • https://github.com

## App Overview
Recipe Explorer is a Flutter mobile application powered by TheMealDB API. Users can browse meal categories, view meals within each category, inspect full recipe ingredients and cooking instructions, search meals by name, and save favorite meals locally on their device.

## Screenshots

| Home (Categories) | Meal Details | Favorites |
| :---: | :---: | :---: |
| ![Home](screenshots/home.png) | ![Details](screenshots/detail.png) | ![Favorites](screenshots/favorites.png) |

## Features & Optional Extensions
- **Categories Grid (Home):** Displays meal categories with images and names.
- **Meal List:** Lists all meals for a selected category.
- **Meal Detail View:** Displays meal image, category, cuisine area, measured ingredients, and step-by-step instructions.
- **Search:** Searches meals by name with empty-state handling (`No meals found`).
- **Persistent Favorites:** Saves and removes favorite meals across app restarts using `shared_preferences`.
- **Error & Loading States:** Displays loading indicators and retry options when network requests fail.

## How to Run
1. `flutter pub get`
2. `flutter run`


