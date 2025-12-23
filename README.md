# Smart Yoga Mat App

A Flutter mobile application designed to control and interact with a smart yoga mat, enhancing your wellness and yoga practice through connectivity, music, analytics, and more.

## Features

- **Connectivity**: Connect to your smart yoga mat via Bluetooth or WiFi for seamless control.
- **Music Playback**: Play relaxing music or guided sessions directly from the app using integrated audio players.
- **Analytics**: Track your yoga sessions, monitor progress, and view detailed analytics on your practice.
- **Control Panel**: Adjust mat settings, such as pressure sensitivity, vibration, and other customizable features.
- **Product Showcase**: Browse and explore related products like yoga mats, water bottles, and meditation cushions.
- **OTA Updates**: Keep your mat firmware up-to-date with over-the-air (OTA) update functionality.
- **Local Database**: Store session data and product information locally using SQLite.

## Installation

### Prerequisites

- Flutter SDK (^3.5.1)
- Dart SDK (^3.5.1)
- Android Studio or VS Code with Flutter extensions
- A device or emulator for testing

### Setup

1. Clone the repository:
   ```
   git clone https://github.com/yourusername/smart_yoga_mat_app.git
   cd smart_yoga_mat_app
   ```

2. Install dependencies:
   ```
   flutter pub get
   ```

3. Run the app:
   ```
   flutter run
   ```

## Usage

1. **Launch the App**: Open the app on your device.
2. **Connect to Mat**: Navigate to the Connection screen and pair your smart yoga mat via Bluetooth or WiFi.
3. **Explore Features**:
   - Go to the Music screen to play audio files.
   - Check Analytics for session insights.
   - Use the Control Panel to adjust mat settings.
   - Browse Products in the Showcase screen.
   - Perform OTA updates when available.
4. **Session Tracking**: The app automatically logs your sessions for analytics.

## Dependencies

This project uses the following key dependencies:

- `flutter_bluetooth_serial`: For Bluetooth connectivity.
- `wifi_iot`: For WiFi connectivity.
- `sqflite`: For local SQLite database management.
- `audioplayers`: For audio playback.
- `just_audio`: For advanced audio handling.
- `cupertino_icons`: For iOS-style icons.
- `path`: For file path handling.

For a full list, see `pubspec.yaml`.

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── screens/
│   ├── home_screen.dart      # Home screen
│   ├── conn_screen.dart      # Connection screen
│   ├── control_panel_screen.dart  # Control panel
│   ├── music_screen.dart     # Music playback
│   ├── analytics_screen.dart # Analytics dashboard
│   ├── ota_update_screen.dart # OTA updates
│   └── prod_showcase_screen.dart # Product showcase
├── services/
│   ├── bluetooth_service.dart # Bluetooth handling
│   ├── wifi_service.dart     # WiFi handling
│   ├── ota_service.dart      # OTA update service
│   ├── analytics_service.dart # Analytics service
│   └── sound_service.dart    # Audio service
├── models/
│   ├── prod.dart             # Product model
│   ├── analytics.dart        # Analytics model
│   └── audio_file.dart       # Audio file model
├── widgets/
│   ├── button.dart           # Custom button widget
│   ├── conn_status.dart      # Connection status widget
│   ├── prod_card.dart        # Product card widget
│   └── prod_tile.dart        # Product tile widget
└── database/
    └── db_helper.dart        # Database helper
```

## Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository.
2. Create a new branch for your feature (`git checkout -b feature/AmazingFeature`).
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`).
4. Push to the branch (`git push origin feature/AmazingFeature`).
5. Open a Pull Request.
