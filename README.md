# Bank App UI (Flutter)

A modern Flutter UI prototype for a banking app: onboarding, login, and a main dashboard with bottom navigation (Home / My Cards / Statistics / Settings). Focused on clean layout, reusable widgets, SVG icon set, and a minimal dark theme.

## Features
- Onboarding (PageView + dots indicator)
- Login screen (UI)
- Main dashboard with:
  - PageView + Material NavigationBar (4 tabs)
  - Home: glassmorphism card (`GlassCard`) + transactions list
  - My Cards: cards view + “Add Card” modal bottom sheet (brand picker)
  - Statistics: chart UI (line chart via `fl_chart`)
  - Settings: settings list + iOS-style switch (Cupertino)
- SVG icons via `flutter_svg`
- Reusable UI components (custom app bars, CircleIconButton, tiles)

## Screenshots
<details>
  <summary><b>Open screenshots</b></summary>

  <p align="center">
    <img src="docs/screenshots/1.png" width="220" />
    <img src="docs/screenshots/2.png" width="220" />
    <img src="docs/screenshots/3.png" width="220" />
    <img src="docs/screenshots/4.png" width="220" />
    <img src="docs/screenshots/5.png" width="220" />
  </p>

  <p align="center">
    <img src="docs/screenshots/6.png" width="220" />
    <img src="docs/screenshots/7.png" width="220" />
    <img src="docs/screenshots/8.png" width="220" />
    <img src="docs/screenshots/9.png" width="220" />
    <img src="docs/screenshots/10.png" width="220" />
  </p>
</details>

## Tech Stack
- Flutter (Material + Cupertino)
- Dart
- Packages:
  - `flutter_svg` — SVG icons rendering
  - `fl_chart` — charts (line chart on Statistics tab)
  - `cupertino_icons` — iOS-style icons

## Getting Started
### Requirements
- Flutter SDK
- An emulator/device (Android/iOS) or desktop target

### Install dependencies
```bash
flutter pub get
