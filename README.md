<div align="center">

# 🎹 Piano Tunes

[![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-blue.svg?style=for-the-badge)](https://flutter.dev)

**A simple, colorful, and interactive piano app built with Flutter. Tap the keys to play musical notes with beautiful gradients and smooth audio playback.**

[🎬 Demo Video](#-demo-video) • [✨ Features](#-features) • [📸 Screenshots](#-screenshots) • [🏗️ Architecture](#-architecture) • [🚀 Getting Started](#-getting-started) • [👤 Author](#-author)

</div>

---

## 🎬 Demo Video

<div align="center">

### 🎵 Watch Piano Tunes in Action

**[🔗 Watch on YouTube Shorts](https://youtube.com/shorts/9PWzO0_ozQ0)**

*Tap the colorful keys and play your favorite tunes!*

</div>

---

## 🎯 Overview

**Piano Tunes** is a beginner-friendly Flutter application that simulates a simple 7-key piano. Each key plays a distinct musical note and features a unique gradient color with shadow effects. Built as a portfolio project to demonstrate audio handling, UI design, and responsive layouts in Flutter.

### 💡 Key Highlights
- 🎹 **7 Musical Keys** — Each key plays a unique note (C to B)
- 🌈 **Gradient Colors** — Beautiful linear gradients with Material Design colors
- 🎵 **Smooth Audio** — Instant playback with `audioplayers` package
- ✨ **Shadow Effects** — Realistic depth with `BoxShadow`
- 📱 **Responsive Layout** — `Expanded` keys fit any screen size
- 🎨 **Dark Theme** — Sleek dark background for contrast

---

## ✨ Features

### 🎹 Core Features
- **7 Piano Keys** — Deep Purple, Indigo, Blue, Teal, Green, Amber, Deep Orange
- **Tap to Play** — Instant audio playback on tap
- **Gradient Visuals** — 4-color linear gradients per key
- **Shadow Effects** — Glow shadow matching key color
- **Stop & Play** — Previous note stops before new one plays
- **Responsive Design** — Keys expand to fill screen height

### ⚙️ Technical Features
- **Audio Playback** — `audioplayers` with `AssetSource`
- **Gradient Decoration** — `LinearGradient` with 4 color stops
- **Shadow Effects** — `BoxShadow` with color-matched glow
- **Dynamic Generation** — `List.generate` for key buttons
- **Dark UI** — `Color(0xff121212)` background

---

## 📸 Screenshots

<div align="center">

| 🎹 Main View |
|:------------:|
| <img src="screenshots/Screenshot_20260426_182814.png" width="250"> |
| 7 colorful piano keys on dark background |

</div>

---

## 🛠️ Technical Stack

<div align="center">

| Component         | Technology        | Purpose                  |
|:-----------------:|:----------------:|:------------------------:|
| **Framework**     | Flutter 3.x      | Cross-platform UI        |
| **Language**      | Dart 3.x         | Core development         |
| **Audio**         | audioplayers ^6.x | Sound playback           |
| **Design**        | Material 3       | Colors & gradients       |
| **State Mgmt**    | StatelessWidget  | Simple UI, no state      |

</div>

---

## 🏗️ Architecture

### 📁 Project Structure

```
lib/
├── main.dart                    # App entry point (PianoTunes widget)
│
├── Models/
│   └── KeyModel.dart            # Key data: color + sound path
│
├── Views/
│   └── MainView.dart            # Piano screen with 7 keys
│
├── Widgets/
│   └── Button.dart              # KeyButton: gradient + shadow + audio
│
└── player.dart                  # 🎵 AudioPlayer singleton instance

assets/
├── note1.wav                    # Deep Purple key (C)
├── note2.wav                    # Indigo key (D)
├── note3.wav                    # Blue key (E)
├── note4.wav                    # Teal key (F)
├── note5.wav                    # Green key (G)
├── note6.wav                    # Amber key (A)
└── note7.wav                    # Deep Orange key (B)
```

---

## 🧩 Data Models

### KeyModel
```dart
class KeyModel {
  MaterialColor keyColor;   // Gradient base color (e.g., Colors.deepPurple)
  String soundPath;         // Asset audio file (e.g., "note1.wav")

  KeyModel({required this.keyColor, required this.soundPath});
}
```

### Key Configuration
```dart
List<KeyModel> Keys = [
  KeyModel(keyColor: Colors.deepPurple, soundPath: "note1.wav"),   // C
  KeyModel(keyColor: Colors.indigo,     soundPath: "note2.wav"),   // D
  KeyModel(keyColor: Colors.blue,       soundPath: "note3.wav"),   // E
  KeyModel(keyColor: Colors.teal,       soundPath: "note4.wav"),   // F
  KeyModel(keyColor: Colors.green,      soundPath: "note5.wav"),   // G
  KeyModel(keyColor: Colors.amber,      soundPath: "note6.wav"),   // A
  KeyModel(keyColor: Colors.deepOrange, soundPath: "note7.wav"),   // B
];
```

---

## 🎨 UI Design

### KeyButton Widget
```dart
Container(
  decoration: BoxDecoration(
    gradient: LinearGradient(
      colors: [
        kColor[700]!,  // Dark shade
        kColor[500]!,  // Medium shade
        kColor[300]!,  // Light shade
        kColor[200]!,  // Very light shade
      ],
    ),
    borderRadius: BorderRadius.circular(15),
    boxShadow: [
      BoxShadow(
        color: kColor.withOpacity(0.8),
        blurRadius: 15,
        spreadRadius: 1,
        offset: Offset(0, 4),
      ),
    ],
  ),
  child: Icon(Icons.music_note_outlined, color: Colors.white70, size: 28),
)
```

### Audio Playback
```dart
onTap: () async {
  await player.stop();              // Stop previous note
  await player.play(AssetSource(spath));  // Play new note
}
```

---

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  audioplayers: ^6.x.x    # Audio playback from assets
```

```bash
flutter pub get
```

---

## 🚀 Getting Started

### 📋 Prerequisites

| Requirement   | Version   | Purpose           |
|:-------------:|:---------:|:-----------------:|
| Flutter SDK   | >=3.0.0   | Framework         |
| Dart SDK      | >=3.0.0   | Language          |

### 💻 Installation

```bash
# 1. Clone the repository
git clone https://github.com/ahmed-el-bialy/piano_tunes.git
cd piano_tunes

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run

# Build for production
flutter build apk --release      # Android
flutter build ios --release      # iOS
```

---

## ⚠️ Known Limitations

| Issue              | Details                        | Status       |
|:-------------------|:-------------------------------|:------------:|
| No recording       | Cannot save played melodies    | 🔧 Planned   |
| No multiple octaves| Only 7 notes (one octave)      | 🔧 Planned   |
| No sheet music     | No visual notes or tutorials   | 🔧 Planned   |
| No persistence     | No settings or preferences       | 🔧 Planned   |

---

## 🔮 Roadmap

- [ ] **Recording & Playback** — Save and replay melodies
- [ ] **Multiple Octaves** — Expand to 2-3 octaves (21+ keys)
- [ ] **Learn Mode** — Follow-along songs with falling notes
- [ ] **Metronome** — Adjustable tempo for practice
- [ ] **Custom Sounds** — Different instrument tones (guitar, violin, etc.)
- [ ] **Share Recordings** — Export and share played tunes

---

## 🤝 Contributing

Contributions are welcome!

1. **Fork** the repository
2. **Create** a feature branch: `git checkout -b feature/your-feature`
3. **Commit** your changes: `git commit -m 'feat: Add awesome feature'`
4. **Push** to the branch: `git push origin feature/your-feature`
5. **Open** a Pull Request

---

## 📄 License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.

---

## 👤 Author

**Ahmed El-Bialy**  
*Flutter Developer | Mobile App Specialist*

<div align="center">

[![LinkedIn](https://img.shields.io/badge/LinkedIn-%230077B5.svg?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/ahmedel-bialy/)
[![Email](https://img.shields.io/badge/Email-D14836?style=for-the-badge&logo=gmail&logoColor=white)](mailto:ah.elbialy.dev@gmail.com)
[![Phone](https://img.shields.io/badge/Phone-%2B201022121573-brightgreen?style=for-the-badge)](tel:+201022121573)
[![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/ahmed-el-bialy)

</div>

📧 **Email:** ah.elbialy.dev@gmail.com  
📞 **Phone:** +20 102 212 1573

---

<div align="center">

### ⭐ Star this repo if you found it helpful!

**Built with ❤️ by Ahmed El-Bialy**

</div>
