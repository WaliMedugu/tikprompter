# TikPrompter 🎬

An offline-first Android teleprompter app designed specifically for content creators on TikTok. TikPrompter allows creators to record high-resolution videos in-app while reading an overlaying scrolling script, or launch a system-wide floating teleprompter window that displays on top of third-party video apps (like TikTok itself).

## ✨ Features
- **Dual Prompter Engine**:
  - **In-App Camera Prompter**: Record video while reading text overlays; scripts are omitted from the output file.
  - **System-Wide Floating Overlay**: A resizable, draggable teleprompter widget that overlays other apps (requires `SYSTEM_ALERT_WINDOW` permission).
- **Customizable Typography & Teleprompter UI**: Control scroll speed, font size, background opacity, and horizontal/vertical text mirroring.
- **Pace-Adaptive Scrolling**: Local on-device audio analysis detects speech pauses to auto-advance script scrolling.
- **Local Script Management**: Organized folders, offline search, and `.txt` file importer.
- **100% Offline & Private**: Zero cloud servers, zero analytics trackers, and zero external APIs.

## 🛠️ Tech Stack
- **Framework**: Flutter (Android Target)
- **Local Storage**: SQLite / Shared Preferences
- **Camera Pipeline**: CameraX / Camera2 integration
- **Permission Handlers**: Native Android overlay permission request channels

## 📁 Structure
```
tik_prompter/
├── lib/
│   ├── main.dart             # Onboarding setup and screen routers
│   ├── models/               # Script and folder definitions
│   ├── screens/              # Camera, library, settings, and overlay screens
│   ├── widgets/              # Customizable text viewer and control overlay widgets
│   └── services/             # Audio analysis, local SQLite database helper, text importer
└── TikPrompter_SRS.md        # Comprehensive Software Requirements Specification
```

## 🚀 Installation & Running

### Prerequisites
- Flutter SDK configured on your machine.
- Android SDK (API Level 27+ / Android 8.1+).

### Steps
1. Navigate to the project root:
   ```bash
   cd TikPrompter
   ```
2. Retrieve packages:
   ```bash
   flutter pub get
   ```
3. Deploy to a connected Android device:
   ```bash
   flutter run
   ```
