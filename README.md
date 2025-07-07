# MobileHub - Flutter Multi-Feature App

A comprehensive Flutter application showcasing essential mobile development patterns including navigation, state management, API integration, and media handling.

## Features

- **Dashboard**: Clean home interface with quick navigation
- **Counter**: Interactive counter with smooth animations
- **Contacts**: Professional contact management interface
- **Weather**: Real-time weather information with beautiful icons
- **Gallery**: Image gallery with full-screen viewing

## Getting Started

### Prerequisites

- Flutter SDK (latest stable version)
- Dart SDK
- OpenWeatherMap API key

### Installation

1. Clone the repository
2. Navigate to the project directory
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Create a `.env` file in the root directory and add your OpenWeatherMap API key:
   ```
   OPENWEATHER_API_KEY=your_api_key_here
   ```
5. Run the application:
   ```bash
   flutter run
   ```

## Project Structure

The app follows a clean architecture pattern with organized folders for pages, widgets, models, and configurations.

## API Integration

This app integrates with the OpenWeatherMap API to provide real-time weather information. You'll need to sign up for a free API key at [OpenWeatherMap](https://openweathermap.org/api).

## Supported Platforms

- Android
- iOS
- Web
- Windows
- macOS
- Linux

## Dependencies

- `http`: For API calls
- `flutter_dotenv`: Environment variable management
- `intl`: Internationalization and date formatting
- `weather_icons`: Weather-specific icons
- `cupertino_icons`: iOS-style icons