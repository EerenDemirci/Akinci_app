# Acil Çözüm Merkezi

## Overview

Brief description of the project.

## Prerequisites

- Flutter SDK: [Install Flutter](https://flutter.dev/docs/get-started/install)
- Dart SDK: Included with Flutter
- Node.js and npm: [Install Node.js](https://nodejs.org/)
- Firebase CLI: [Install Firebase CLI](https://firebase.google.com/docs/cli#install_the_firebase_cli)

## Setup

1. Clone the repository:

    ```sh
    git clone https://github.com/vrsis/acil_cozmer.git
    cd acil_cozmer
    ```

2. Install dependencies:

    ```sh
    flutter pub get
    ```

3. Set up generated files:
    - Run the Buildrunner CLI to configure :

      ```sh
        flutter pub run build_runner build
      ```

4. Create a `.env` file in the [environment](http://_vscodecontentref_/1) directory with the necessary environment variables.

## Build and Run

1. Connect an Android, iOS device or start an Android emulator/iOS Simulator.
2. Build and run the app:

    ```sh
    flutter run
    ```

## Running the App with Flavors

To run the app with different flavors (dev and prod), use the following commands:

### Development Flavor

```sh
flutter run --flavor dev -t lib/main.dart
```

### Production Flavor

```sh
flutter run --flavor prod -t lib/main.dart
```

You can also use Visual Studio Code to run the app with different flavors. The configurations are defined in the `.vscode/launch.json` file.

### Using Visual Studio Code

1. Open the Command Palette (`Ctrl+Shift+P` or `Cmd+Shift+P`).
2. Select `Debug: Select and Start Debugging`.
3. Choose `Flutter Dev` or `Flutter Prod` from the list.

This will launch the app with the selected flavor.
