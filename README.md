Japa — Mantra Counter App
A Flutter app built during a focused skill development period. The idea came from a personal problem — counting mantras with eyes closed during chanting without breaking focus. The volume up button acts as the counter so there is no need to look at the screen.
The app is small by design. The goal was not to build something complex, but to revise and solidify Flutter concepts that matter in production — state management, persistence, testing, and clean architecture — on a real working app.

Why This App
When chanting mantras with eyes closed, tapping a small on-screen button causes you to lose count or break focus. Using the hardware volume button solves this completely.

Concepts Revised

Provider pattern — ChangeNotifier, notifyListeners, context.watch, context.read, provider placement in widget tree
SharedPreferences — persisting and loading state across app sessions
Hardware button integration — Android volume key listener
Haptic feedback — different vibration durations for different events
Asset management — background images, custom app icon
Unit testing — BDD style, mocked SharedPreferences, isolated logic testing
Project structure — separating provider, screen, and service layers


Features

Volume up button increments the count
On-screen button as alternative input
Mala tracking — every 108 counts completes one mala
Custom target input
Short vibration on every count, long vibration on target hit
Background wallpaper selection with persistence
All state persists after app is closed


Tech Stack

Flutter and Dart
Provider
SharedPreferences
flutter_android_volume_keydown
Vibration


Testing
Unit tests written in BDD style — Given / When / Then. SharedPreferences mocked using setMockInitialValues for fully isolated tests.

Project Structure
lib/
  main.dart
  providers/
    counter_provider.dart
  screens/
    home_screen.dart
  services/
    storage_service.dart

test/
  providers/
    counter_provider_test.dart

Roadmap
Phase 1 — Complete

Volume button counter
Mala tracking
Haptic feedback
Persistent storage
Unit testing


Built by Madapuri Chandrika — skill development period, 2026