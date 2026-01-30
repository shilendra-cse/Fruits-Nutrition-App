# Fruits Nutrition App 🍎

Just a simple flutter app for learning purpose.

A Flutter application that displays comprehensive nutritional information about various fruits. The app fetches data from the Fruityvice API and presents it in a clean, user-friendly interface.

## 📱 Features

- **Browse Fruits**: View a list of available fruits with their family information
- **Detailed Nutrition Info**: Tap on any fruit to see detailed nutritional information including:
  - Calories
  - Fat content
  - Sugar content
  - Carbohydrates
  - Protein
- **Clean Architecture**: Follows Clean Architecture principles with proper separation of concerns
- **State Management**: Uses BLoC pattern for efficient state management
- **Dependency Injection**: Implements service locator pattern with GetIt

## 🏗️ Architecture

This app follows Clean Architecture with the following structure:

```
lib/
├── core/
│   ├── models/           # Data models (FruitModel, Nutrition)
│   ├── network/          # Network layer (Dio client)
│   └── routes/           # App routing configuration
├── features/
│   ├── home/             # Home feature (fruit list)
│   │   ├── bloc/         # BLoC state management
│   │   ├── data/         # Data layer
│   │   └── presentation/ # UI components
│   └── fruit/            # Fruit detail feature
│       ├── bloc/         # BLoC state management
│       ├── data/         # Data layer
│       └── presentation/ # UI components
├── injection_container.dart # Dependency injection setup
└── main.dart              # App entry point
```

## 🛠️ Technologies Used

- **Flutter**: Cross-platform mobile development framework
- **Dio**: HTTP client for API requests
- **Flutter BLoC**: State management library
- **GetIt**: Service locator for dependency injection
- **Equatable**: Value equality for objects

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (version 3.10.7 or higher)
- Dart SDK
- An IDE (Android Studio, VS Code, or IntelliJ)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd fruits_nutrition_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## 📋 Available Scripts

- `flutter run` - Run the app in debug mode
- `flutter build apk` - Build Android APK
- `flutter build ios` - Build iOS app
- `flutter test` - Run tests
- `flutter analyze` - Analyze code for issues

## 🔧 API Integration

The app uses the [Fruityvice API](https://www.fruityvice.com) to fetch fruit data:

- **Base URL**: `https://www.fruityvice.com/api`
- **Endpoints**:
  - `/fruit/all` - Get all fruits
  - `/fruit/{name}` - Get fruit by name

## 🎯 App Flow

1. **Home Page**: Displays a list of all available fruits
2. **Fruit Detail Page**: Shows detailed nutritional information for selected fruit
3. **Navigation**: Uses named routes for navigation between screens

## 📱 Screenshots

*(Add screenshots of your app here)*

## 🧪 Testing

Run the test suite:
```bash
flutter test
```

## 📦 Dependencies

See `pubspec.yaml` for a complete list of dependencies:

- `flutter`: Flutter SDK
- `dio: ^5.9.1`: HTTP client
- `flutter_bloc: ^9.1.1`: State management
- `get_it: ^9.2.0`: Dependency injection
- `equatable: ^2.0.8`: Value equality
- `cupertino_icons: ^1.0.8`: iOS-style icons

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🙏 Acknowledgments

- [Fruityvice](https://www.fruityvice.com) for providing the fruit nutrition API
- Flutter community for the amazing framework and packages
