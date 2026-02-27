# 🛒 Shopping List Calculator

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Riverpod](https://img.shields.io/badge/Riverpod-02569B?style=for-the-badge&logo=riverpod&logoColor=white)](https://riverpod.dev)
[![ObjectBox](https://img.shields.io/badge/ObjectBox-27AAE1?style=for-the-badge&logo=objectbox&logoColor=white)](https://objectbox.io)

A premium, minimalist shopping list calculator designed with high-end aesthetics. Whether you prefer the sleek transparency of **Glassmorphism**, the soft tactile feel of **Neumorphism**, or the clean structure of **Material 3**, this app adapts to your style while keeping your budget in check.

---

## ✨ Key Features

| Feature | Description |
| :--- | :--- |
| **🎨 Multiple Aesthetics** | Switch between **Glassmorphism**, **Neumorphism**, and **Material** designs instantly. |
| **💰 Budget Tracking** | Real-time budget monitoring with visual progress bars to help you stay within limits. |
| **📂 Organized Lists** | Create and manage multiple shopping lists with custom titles and emojis. |
| **🍎 Item Management** | Quickly add items with price tracking and categorization. |
| **🌓 Dynamic Themes** | Full support for Dark and Light modes with customizable color schemes. |
| **⚡ Offline First** | Blazing fast local storage powered by **ObjectBox** for a seamless offline experience. |

---

## 🛠 Tech Stack

- **Core**: [Flutter](https://flutter.dev) - Cross-platform performance.
- **State Management**: [Riverpod](https://riverpod.dev) - Robust and reactive state handling.
- **Database**: [ObjectBox](https://objectbox.io) - High-performance NoSQL database for Flutter.
- **Routing**: [GoRouter](https://pub.dev/packages/go_router) - Declarative routing for Flutter.
- **Styling**: Custom Glassmorphism and Neumorphism UI components.
- **Code Generation**: [Freezed](https://pub.dev/packages/freezed) & [Build Runner](https://pub.dev/packages/build_runner) for immutable models and boilerplate reduction.

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (latest stable version)
- Dart SDK
- Android Studio / VS Code with Flutter extension

### Installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/your-username/shopping_list_calculator.git
   cd shopping_list_calculator
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Generate code (ObjectBox & Freezed)**

   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Run the application**

   ```bash
   flutter run
   ```

---

## 📸 Presentation

> [!TIP]
> To truly appreciate the UI, try switching styles in **Settings > Appearance**. Each style is meticulously crafted to provide a unique tactile experience.

---

## 🏗 Project Structure

```text
lib/
├── core/             # Enums, themes, and shared utilities
├── features/         # Feature-based modular architecture
│   ├── items/        # Item entities, data sources, and UI
│   ├── preferences/  # App settings and appearance logic
│   └── shopping_list/# List management logic
├── shared/           # Common widgets (GlassCard, NeumorphicButton, etc.)
└── main.dart         # Entry point
```

---
