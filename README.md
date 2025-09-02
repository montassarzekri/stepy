# Stepy

[![pub package](https://img.shields.io/pub/v/stepy.svg)](https://pub.dev/packages/stepy)

A robust pedometer plugin for Android and iOS. `Stepy` simplifies step counting by providing a continuous stream of updates and offering a straightforward way to retrieve step counts for specific days, leveraging built-in background persistence to overcome platform limitations.

Unlike basic pedometer solutions, `Stepy` aims to provide a more persistent and developer-friendly experience for accessing step data.

## Features

- **Step Count Stream:** Receive real-time updates as steps are detected.
- **Daily Step Retrieval (Planned):** Easily query the step count for any given calendar day.
- **Background Persistence (Planned/Android):** Automatically handles data storage to provide more consistent step counts across app sessions and device reboots on Android.
- **Cross-Platform:** Provides a unified API for both Android and iOS.

## Installation

Add `stepy` as a dependency in your `pubspec.yaml` file:

```yaml
dependencies:
  stepy: ^0.0.1
```

Then run `flutter pub get`.

### Permissions

For the plugin to work correctly, you need to add the required permissions for both Android and iOS.

#### Android

Add the following permission to your `AndroidManifest.xml` file (located under `android/app/src/main`):

For Android 10 (API level 29) and above:

```xml
<uses-permission android:name="android.permission.ACTIVITY_RECOGNITION" />
```

For background operation (planned feature), a foreground service might be required:

```xml
<uses-permission android:name="android.permission.FOREGROUND_SERVICE" />
<uses-permission android:name="android.permission.RECEIVE_BOOT_COMPLETED" />
```

#### iOS

Add the following entries to your `Info.plist` file (located under `ios/Runner`):

```xml
<key>NSMotionUsageDescription</key>
<string>This application tracks your steps to monitor activity.</string>
<key>UIBackgroundModes</key>
<array>
    <string>processing</string>
</array>
```

> **Note for iOS:** Background processing modes allow for extended step counting, but Apple's policies and battery optimization might still impact long-term background operation.

## Usage

Import the library in your Dart code:

```dart
import 'package:stepy/stepy.dart';
```

### Listening to Step Count Updates

You can listen to a stream of step count updates:

```dart
import 'package:stepy/stepy.dart';
import 'dart:async'; // For StreamSubscription

StreamSubscription<StepCount>? _stepSubscription;

void startListening() async {
  try {
    // Listen to the step count stream
    _stepSubscription = Stepy.stepCountStream.listen(
      (StepCount event) {
        int steps = event.steps;
        DateTime timeStamp = event.timeStamp;
        print('Steps: $steps, Timestamp: $timeStamp');
        // Update your UI or logic here
      },
      onError: (error) {
        print('Step Count Error: $error');
        // Handle errors, e.g., sensor not available
      },
    );
  } catch (e) {
    print("Failed to initialize step stream: $e");
  }
}

void stopListening() {
  _stepSubscription?.cancel();
  _stepSubscription = null;
}

// Call startListening() when you want to start tracking
// Call stopListening() when you want to stop (e.g., in dispose)
```

### Getting Steps for a Specific Day (Planned Feature)

_(This feature is planned for future versions based on the plugin's roadmap.)_

```dart
// Future<int> stepsToday = await Stepy.getStepsByDay(DateTime.now());
// print('Steps today: $stepsToday');
```

## Platform Behavior & Limitations

### Android

- **Sensor:** Uses `Sensor.TYPE_STEP_COUNTER`, which counts steps since the last system boot.
- **Limitation:** Steps taken before the device's last boot or before the app's first initialization are not included in the raw sensor count.
- **Stepy's Approach (Planned):** To mitigate this, `Stepy` plans to implement background persistence (e.g., using a foreground service and local storage) to track a baseline, providing a more continuous count relative to the app's tracking start time or calendar days.

### iOS

- **Framework:** Uses `CMPedometer` from CoreMotion.
- **Behavior:** Typically provides step counts relative to a start date, often covering a longer period than since boot, though it technically starts counting when the motion chip begins tracking (usually from device setup or first app request).
- **Background:** Relies on `UIBackgroundModes` for continued operation.

## Contributing

Contributions are welcome! Please feel free to submit issues or pull requests on the [GitHub repository](https://github.com/your_github_username/stepy).

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
