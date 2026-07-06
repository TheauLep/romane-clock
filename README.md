# Romane Clock

A minimal iOS app for filming: set a fake alarm time, wait a few seconds, then get a full-screen alarm screen with sound.

## What it does

1. Pick the **fake time** to display (e.g. 7:00 AM)
2. Set a **delay** in seconds (e.g. 10)
3. Tap **Start** — countdown runs on screen
4. When the timer ends, a full-screen iOS-style alarm appears at your chosen time (not the real clock) and plays a looping alarm sound
5. Tap **Stop** to dismiss

## Requirements

- Mac with **Xcode 15+**
- iPhone with **iOS 17+** (or Simulator for UI testing)
- Apple ID for code signing (free tier works for personal device installs)

## Build and install on your iPhone

1. Copy this folder to your Mac (git, iCloud, USB, etc.)
2. Open `RomaneClock.xcodeproj` in Xcode
3. Select the **RomaneClock** target → **Signing & Capabilities**
4. Set **Team** to your Apple ID
5. Connect your iPhone and select it as the run destination
6. Press **Run** (⌘R)
7. On first install: on the iPhone, go to **Settings → General → VPN & Device Management** and trust your developer certificate

## Quick test

1. Set fake time to **7:00 AM**
2. Set delay to **5 seconds**
3. Tap **Start**
4. After 5 seconds: alarm screen shows **7:00 AM** + sound
5. Tap **Stop**

## Notes for filming

- Keep the app in the foreground while filming (no lock-screen alarm in this MVP)
- The screen stays awake during countdown and alarm
- Sound plays through the speaker even when the ringer switch is on silent

## Project structure

```
RomaneClock/
├── RomaneClockApp.swift    # App entry
├── ContentView.swift       # Setup + countdown
├── AlarmView.swift         # Full-screen fake alarm
├── AlarmSoundPlayer.swift  # Looped alarm audio
├── alarm.wav               # Bundled alarm tone
└── Assets.xcassets
```
