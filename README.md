# 🧘‍♂️ Zen Workspace: Counter & TODO App

A high-fidelity Flutter application built as a clean-code demonstration of reactive state management and disk-level local persistence. The workspace brings together two primary tools: **Zen Counter** (a refined, tap-syncing counter) and **Focus Tasks** (a robust, local-first task manager).

Designed specifically to demonstrate core production-ready Flutter workflows, clean software architecture, and modern visual design principles to hiring managers and technical recruiters.

---

## 🎨 Visual Preview

To see the application in action, here are side-by-side screenshots of the running interfaces:

| 🔢 Zen Counter Screen | 📋 Focus Tasks Screen |
| :---: | :---: |
| ![Zen Counter Screen](./screenshots/counter.jpeg) | ![Focus Tasks Screen](./screenshots/todo.jpeg) |


---

## 📥 Standalone APK Release

A pre-compiled production release APK is generated for convenience. Recruiters and testers can download and install the application directly onto any Android device without needing the Flutter SDK or development setup.

* 🔗 **[Download the Release APK (Latest)](https://github.com/YOUR_GITHUB_USERNAME/YOUR_REPOSITORY_NAME/releases)**
* **Local Build Path:** If built locally, the compiled binary is located at:  
  `build/app/outputs/flutter-apk/app-release.apk`

---

## 🛠️ Tech Stack & Dependencies

The app uses standard, modern Flutter tooling optimized for performance and lightweight device footprints:

* **Framework:** [Flutter](https://flutter.dev) (v3.18.0+)
* **Language:** [Dart](https://dart.dev) (v3.11.1+)
* **State Management:** Reactive Stateful Widgets (`setState`)
* **Local Persistence:** [SharedPreferences](https://pub.dev/packages/shared_preferences) (Platform-native key-value disk caching)
* **Icons:** [Cupertino Icons](https://pub.dev/packages/cupertino_icons) (Modern styling assets)

---

## ⚙️ Application Architecture

The project adheres strictly to the **Single Responsibility Principle** and separation of concerns by isolating business logic, disk operations, and rendering layers:

```
lib/
├── models/
│   └── task_model.dart       # Data layer: Task blueprint, copyWith modifier, and JSON encoders.
│
├── services/
│   └── storage_service.dart  # Persistence layer: High-level accessors for SharedPreferences.
│
├── screens/
│   ├── counter_screen.dart   # Presentation layer: Zen Counter widget and event handlers.
│   └── todo_screen.dart      # Presentation layer: Tasks manager widget and list controllers.
│
└── main.dart                 # Entry point: App configurations, routes, and custom dark theme.
```

### Architectural Breakdown:
* **Models (`task_model.dart`):** Pure Dart class detailing task structures. It manages JSON serialization (`toJson`, `fromJson`) to allow complex objects to be saved as native Strings.
* **Services (`storage_service.dart`):** Asynchronous wrapper decoupling the UI widgets from native platform channels. Changes can be made to storage backends (e.g., swapping to SQLite or Hive) without modifying UI screen code.
* **Screens (`screens/`):** View controller layer. Leverages local widget states to trigger redraws (`setState`) when users update the counter value or perform checklist actions.

---

## 🌟 Key Features & Implementation Highlights

### ⚡ State Management Basics
* Managed dynamically via Flutter's built-in `setState` for low latency and zero unnecessary boilerplate.
* Displays a live **Daily Completion Progress Bar** that updates instantaneously as items are added, deleted, or toggled.

### 💾 Persistent Disk Cache
* Integrates native platform-level persistence using **SharedPreferences**.
* **Hydration on Startup:** The app queries stored values asynchronously during startup and populates the UI state once loaded.
* **Live Storage Sync Indicator:** Displays a dynamic progress/status pill notifying the user when local disk writes are occurring.

### 💎 Rich Premium Aesthetics
* Custom dark gradient theme (`#0B0F19` midnight slate, `#111827` steel gray, and `#1E1B4B` deep indigo).
* Bespoke floating bottom navigation bar utilizing **glassmorphism** blur overlay effects.
* Custom visual states for task cards: completed tasks are styled with reduced opacity and diagonal line-through typography.

---
