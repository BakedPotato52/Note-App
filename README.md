# Notes App

A simple and elegant notes application built with Flutter.

## Features

- ✅ Create, edit, and delete notes
- ✅ Search through notes by title or content
- ✅ Persistent storage using SharedPreferences
- ✅ Clean and intuitive user interface
- ✅ Material Design 3 theming
- ✅ Auto-save functionality
- ✅ Date and time stamps for notes
- ✅ Undo delete functionality

## Screenshots

The app includes:
- **Notes List Screen**: View all your notes with search functionality
- **Note Detail Screen**: Create and edit notes with a clean editor interface
- **Empty State**: Friendly guidance when no notes exist

## Architecture

The app follows a clean architecture pattern:

- **Models**: `Note` model with JSON serialization
- **Services**: `NotesService` for data persistence using SharedPreferences
- **Screens**: Separate screens for list view and note editing
- **Material Design**: Uses Material 3 components and theming

## Getting Started

### Prerequisites

- Flutter SDK (version 3.9.2 or higher)
- Dart SDK
- An IDE (VS Code, Android Studio, etc.)

### Installation

1. Clone this repository
2. Navigate to the project directory
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Run the app:
   ```bash
   flutter run
   ```

### Dependencies

- `shared_preferences: ^2.2.2` - For local data persistence
- `intl: ^0.19.0` - For date/time formatting
- `cupertino_icons: ^1.0.8` - For iOS-style icons

## Usage

1. **Creating a Note**: Tap the + button to create a new note
2. **Editing a Note**: Tap on any note in the list to edit it
3. **Searching**: Use the search bar at the top to find specific notes
4. **Deleting**: Use the menu button (⋮) on each note card to delete, with undo option
5. **Auto-save**: Notes are automatically saved when you finish editing

## Testing

Run the tests with:
```bash
flutter test
```

## Building

To build the app for release:

### Android
```bash
flutter build apk
```

### iOS
```bash
flutter build ios
```

### Web
```bash
flutter build web
```

## Contributing

Feel free to contribute to this project by:
1. Forking the repository
2. Creating a feature branch
3. Making your changes
4. Submitting a pull request

## License

This project is open source and available under the [MIT License](LICENSE).
