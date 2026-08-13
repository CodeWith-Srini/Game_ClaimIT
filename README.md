# 🎮 ClaimIt

### Your daily free game drops — all in one place

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
![Supabase](https://img.shields.io/badge/Supabase-3ECF8E?style=for-the-badge&logo=supabase&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![n8n](https://img.shields.io/badge/n8n-EA4B71?style=for-the-badge&logo=n8n&logoColor=white)
![Status](https://img.shields.io/badge/Status-In%20Progress-orange?style=for-the-badge)

**Never miss a free game again.**
ClaimIt aggregates free game giveaways from Epic Games, Steam, itch.io and more — all in one clean mobile app.

[⬇️ Download APK](#download) · [🐛 Report Bug](https://github.com/CodeWith-Srini/Game_ClaimIT/issues) · [✨ Request Feature](https://github.com/CodeWith-Srini/Game_ClaimIT/issues)

</div>

---

## 📱 Screenshots

> Splash · Login · Home Feed

| Splash                       | Login                      | Home                     |
| ---------------------------- | -------------------------- | ------------------------ |
| ![Splash](Assets/splash.jpg) | ![Login](Assets/login.jpg) | ![Home](Assets/home.jpg) |

---

## ✨ Features

- 🎮 **Live Giveaways** — Browse active free game giveaways updated daily
- 🔑 **Claim Direct** — One tap to claim via official store page (Epic, Steam, itch.io)
- ❤️ **Save Favourites** — Like and save giveaways to your personal list
- 🔐 **Firebase Auth** — Secure email & password login
- ☁️ **Cloud Sync** — Saved items synced via Firestore across sessions
- ⏳ **Countdown Timers** — See exactly how long each giveaway lasts

---

## 🛠️ Built With

| Technology      | Purpose              |
| --------------- | -------------------- |
| Flutter         | Cross-platform UI    |
| Firebase Auth   | User authentication  |
| Cloud Firestore | Saved items storage  |
| GamerPower API  | Live giveaway data   |
| GetX            | Navigation & routing |
| url_launcher    | Deep link to stores  |

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK `>=3.0.0`
- Android device or emulator
- Firebase project (see setup below)

### Installation

**1. Clone the repo**

```bash
git clone https://github.com/CodeWith-Srini/Game_ClaimIT.git
cd Game_ClaimIT
```

**2. Install dependencies**

```bash
flutter pub get
```

**3. Firebase Setup**

- Create a Firebase project at [console.firebase.google.com](https://console.firebase.google.com)
- Enable **Authentication** (Email/Password)
- Enable **Firestore Database**
- Download `google-services.json` and place it in `android/app/`

**4. Run the app**

```bash
flutter run
```

---

## ⬇️ Download

> No Play Store yet — download the APK directly from GitHub Releases

[![Download APK](https://img.shields.io/badge/Download-APK-brightgreen?style=for-the-badge&logo=android)](https://github.com/CodeWith-Srini/Game_ClaimIT/releases)

---

## 📡 API Used

**GamerPower API** — Free, no key required

```
https://www.gamerpower.com/api/giveaways
```

Returns active giveaways with title, thumbnail, worth, end date, platform, and claim URL.

---

## 🗂️ Project Structure

```
lib/
├── core/
│   ├── constants/
│   │   └── app_constants.dart
│   ├── extensions/
│   ├── routes/
│   │   ├── route_names.dart
│   │   └── app_routes.dart
│   ├── services/
│   │   └── firestore_service.dart
│   ├── storage/
│   ├── theme/
│   │   └── app_theme.dart
│   ├── utils/
│   └── widgets/
│
├── features/
│   ├── auth/
│   │   ├── repository/
│   │   │   └── auth_repository.dart
│   │   ├── view/
│   │   │   ├── splash_screen.dart
│   │   │   └── login_screen.dart
│   │   └── viewmodel/
│   │       └── auth_viewmodel.dart
│   │
│   ├── dashboard/
│   │   ├── models/
│   │   │   └── giveaway_model.dart
│   │   ├── repository/
│   │   │   └── dashboard_repository.dart
│   │   ├── view/
│   │   │   └── dashboard_screen.dart
│   │   ├── viewmodel/
│   │   │   └── dashboard_viewmodel.dart
│   │   └── widgets/
│
└── main.dart
```

---

## 🤝 Contributing

This is a personal portfolio project — contributions aren't open yet.
Feel free to fork and build your own version!

---

## 👨‍💻 Developer

**Srinivas**
Flutter Developer · Building ClaimIt as a portfolio project

[![GitHub](https://img.shields.io/badge/GitHub-CodeWith--Srini-181717?style=flat&logo=github)](https://github.com/CodeWith-Srini)

---

<div align="center">
  <sub>Built with ❤️ using Flutter · Data powered by GamerPower API</sub>
</div>
