# 📌 Flutter Clean App Base

A production-ready Flutter starter template designed with **Clean Architecture**, a **feature-first structure**, and built-in support for **localization**, **theming**, and **global text scaling**.

This template provides a clean foundation for building real applications with a scalable, maintainable architecture. It includes modern best practices and a modular layout suitable for both small and enterprise-level apps.

## ✨ Features

- 🌱 **Feature-First + Clean Architecture**
- 🏛️ **BLoC / Cubit** for state management  
- 📦 **GetIt** as the service locator (DI)  
- 🎨 **Material 3** with Light, Dark, and System theme modes  
- 🌍 **Localization** (English & Persian) with system locale detection  
- 🔤 **Global text scaling** with user-controlled font size  
- 🖼️ Custom **Android & iOS launcher icons**  
- 🎞️ Modern **animated splash screen**  
- 🧩 Clean modular folder structure  

# 📸 Screenshots

Dark & Light mode, Localization (EN/FA), and Global Text Scaling

<table>
  <tr>
    <th>Home</th>
    <th>Light Mode</th>
    <th>Dark Mode</th>
  </tr>
  <tr>
    <td align="center">
      <img src="https://github.com/user-attachments/assets/900032a7-32f6-4db6-ae4d-7dab0be0b4af" width="180">
    </td>
    <td align="center">
      <img src="https://github.com/user-attachments/assets/0895b7ca-2571-44b4-aedf-ff65ab70e820" width="180">
    </td>
    <td align="center">
      <img src="https://github.com/user-attachments/assets/2d66f7c7-db4c-4310-8438-3ebaefab4578" width="180">
    </td>
  </tr>
</table>

(You can replace the paths with your actual assets/ or GitHub image URLs.)

# 📁 Folder Structure

A clean, scalable structure based on **Feature-First + Clean Architecture**:
```text
lib/
│
├── config/                      # Global app-level configuration
│   ├── di/                      # Dependency injection (GetIt)
│   ├── localization/            # ARB, localization cubit, delegates
│   ├── router/                  # AppRouter + route definitions
│   └── shared_prefs/            # Persistence (.gitkeep only)
│
├── theme/                       # Material 3 themes, color schemes, theme cubit
│
├── core/                        # Shared utilities across features
│   ├── constants/
│   ├── error/
│   ├── services/
│   ├── usecase/
│   ├── utils/
│   ├── extensions/              # Spacing extension lives here
│   └── widgets/                 # AppWrapper, global widgets
│
├── features/                    # Main feature modules
│   ├── feature_home/
│   ├── feature_explore/
│   └── feature_settings/
│
├── feature_shell/               # Bottom navigation + tab layout
│
└── main.dart                    # Entry point
```

**Key ideas:**

* Each feature has its own **presentation/data/domain** layers (expandable later)
* All shared logic stays under core/
* Clean separation of **UI, business logic, DI**, and **system services**

# 📦 Getting Started

**Clone the repository**

```bash
git clone https://github.com/zfarzaneh/flutter-clean-app-base.git
cd flutter-clean-app-base
```
**Install dependencies**

```bash
flutter pub get
```

**Run code generation (localization)**
```bash
flutter gen-l10n
```

**Setup DI (GetIt)**
The project uses a simple service locator.
All dependencies are registered in:
```bash
lib/config/di/locator.dart
```

Make sure **setupLocator()** is called before **runApp()**:

```bash
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupLocator();
  runApp(const AppWrapper());
}
```
**Run the app**

```bash
flutter run
```
# 🚀 Running & Building

**📱 Run the app in debug mode**
```bash
flutter run
```

**▶️ Run with a specific device**

```bash
flutter run -d chrome
# or
flutter run -d emulator-5554
```
**🧪 Run unit & widget tests**
```bash
flutter test
```

**📦 Build release APK**
```bash
flutter build apk --release
```

**🍎 Build for iOS (requires macOS)**
```bash
flutter build ios --release
```

**🌐 Build web release**
```bash
flutter build web --release
```


