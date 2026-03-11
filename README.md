# SkyCast

SkyCast is a simple Flutter weather application developed as part of a study course. The app fetches current weather information using an API service and displays it with a clean UI. It demonstrates state management using `flutter_bloc` (Cubit), network calls with `dio`, and a modular project structure.

## 📦 Features

- Search for the current weather by city name
- Displays temperature, conditions, and additional info
- Uses `Cubit` for state management (`flutter_bloc` package)
- Network layer powered by `dio`
- Responsive design compatible with mobile, web, and desktop

## 🧱 Project Structure

- `lib/main.dart` – entry point
- `lib/cubits/get_weather_cubit` – Cubit and states for weather logic
- `lib/models/weather_model.dart` – model representing weather data
- `lib/services/get_weather_service.dart` – handles API requests
- `lib/views/` – UI screens (`home_page.dart`, `search_view.dart`)
- `lib/widgets/` – reusable widgets (`weather_info.dart`, `no_weather_data.dart`)
- `assets/images/` – placeholder for images

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (≥3.0)
- Dart SDK (bundled with Flutter)
- An editor such as VS Code or Android Studio

### Installation

1. Clone the repository:
   ```bash
   git clone <repo-url>
   cd skycast
   ```
2. Retrieve packages:
   ```bash
   flutter pub get
   ```
3. Run the app on a device or emulator:
   ```bash
   flutter run
   ```

### Environment Variables

No additional configuration is required by default. If the weather API requires a key, add it to the service or use a `.env` solution.

## 📁 Assets

Images and other static resources are located under `assets/images/`. Make sure to update `pubspec.yaml` if you add new assets.

## 🛠 Dependencies

- `flutter_bloc` – state management
- `dio` – HTTP client
- `cupertino_icons` – icons

## 🧪 Testing

A basic widget test is available in `test/widget_test.dart`. Run tests with:

```bash
flutter test
```

## 📝 Notes

This project is created for learning purposes and may be extended with features like error handling, caching, localization, or API key management.

---

Feel free to contribute or adapt the code as needed!
