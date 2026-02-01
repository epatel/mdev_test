# mdev_test

A Flutter project with [mdev_widgets](https://github.com/epatel/mdev_widgets) integration for dynamic widget configuration.

## Prerequisites

- Flutter SDK
- Python 3

## Getting Started

1. Install dependencies:
   ```bash
   make pub-get
   ```

2. Run the app with the config server:
   ```bash
   make all
   ```

   Or run them separately:
   ```bash
   make server   # Run config server
   make app      # Run Flutter app in Chrome
   ```

3. Open the config dashboard at http://localhost:8080 or run:
   ```bash
   make dashboard
   ```

## Available Commands

Run `make` to see the menu of available commands:

| Command | Description |
|---------|-------------|
| `make server` | Run the Python config server |
| `make app` | Run the app in Chrome |
| `make all` | Run server (background) and app |
| `make analyze` | Analyze the project |
| `make test` | Run Flutter tests |
| `make test-server` | Run Python server tests |
| `make build` | Build the app for web |
| `make clean` | Clean build artifacts |
| `make pub-get` | Get dependencies |
| `make stop-server` | Stop any running server |
| `make dashboard` | Open the config dashboard |
| `make venv` | Setup Python virtual environment |

## Usage

Add this import to any Dart file where you want to use configurable widgets:

```dart
import 'package:mdev_widgets/mdev_shadow.dart';
```

## Configuration

The `lib/init_mdev.dart` file registers configurable properties:

- **Colors**: red, green, blue, purple, orange (with light/dark variants)
- **Sizes**: spacing and padding (xs, sm, md, lg, xl), border radius (sm, md, lg)
- **Text Styles**: heading and body styles
