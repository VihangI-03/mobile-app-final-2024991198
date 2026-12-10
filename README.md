# BiteBook

## Student Information

- **App Name:** BiteBook
- **Student Name:** Vihangi Vithanachchi
- **Student ID:** 2024991198
- **Flutter version:** Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git

## Overview

BiteBook is a Flutter recipe application that uses TheMealDB public REST API to
help users find and save meal ideas.

## Features

- Browse meal categories and view the recipes in each category.
- Inspect full recipe details, including ingredients, measurements, and
  step-by-step cooking instructions.
- Search for recipes by name.
- Save and remove favorite recipes; favorites persist across app restarts.
- View the BiteBook About dialog with student information.
- Show readable offline and API error messages with retry support.

## Tech Stack

- Flutter and Dart
- `http` for API requests
- `shared_preferences` for local favorites storage
- TheMealDB public REST API

## Project Structure

```text
lib/
  main.dart                 App entry point
  models/                   Category and meal data models
  services/                 TheMealDB API and favorites storage
  screens/                  Main tabs and individual app screens
  utilities/                Shared app theme
  widgets/                  Reusable meal cards and error messages
assets/images/              About-screen profile portrait illustration
screenshots/                App screenshots for coursework submission
```

## Setup and Run

From the project directory, install the packages and start the app:

```sh
flutter pub get
flutter run
```

Flutter will prompt you to choose an available device or browser.

## Screenshots

Screenshots are stored in `screenshots/`.

### Home Categories

![BiteBook home category grid](screenshots/homepage.png)

![Category grid screenshot](screenshots/categories.png)

### Category Meals

![Meals in the Beef category](screenshots/foodlist.png)

### Recipe Details

![Recipe detail screen](screenshots/recipe.png)

![Recipe instructions](screenshots/instructions.png)

### Favorites

![Saved favorite meals](screenshots/favorites.png)

## Optional Extensions

No optional extensions were added beyond the specified core requirements.
