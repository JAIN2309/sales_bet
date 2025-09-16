# 🎯 Sales Bet – Animated Betting Widgets

A Flutter application showcasing **animated betting widgets** including odds sliders, countdown timers, and real-time updates using **Firebase**.  
This project demonstrates my ability to design **modern, interactive UI/UX**, write **clean & maintainable code**, and integrate **real-time backend services**.  

---

## 📌 Features

- 🎚 **Odds Slider** – Smooth, animated odds adjustment with visual feedback.  
- ⏱ **Countdown Timers** – Live countdowns for bet closing, with transitions when expired.  
- 🔄 **Real-time Updates** – Odds and betting data synced instantly via Firebase.  
- 📱 **Responsive UI** – Works seamlessly across Android, iOS, and Web.  
- ✨ **Animations** – Clean, fluid user experience with Flutter’s animation APIs.  

---

## 📸 Demo & Screenshots



| Odds Slider | Countdown Timer | Real-time Updates |
|-------------|----------------|-------------------|
| ![slider](assets/screenshots/slider.png) | ![timer](assets/screenshots/timer.png) | ![updates](assets/screenshots/updates.png) |

---

## 🛠 Architecture & Folder Structure
lib/
├── main.dart # Entry point
├── screens/ # UI screens (home, betting, results)
├── widgets/ # Reusable widgets (OddsSlider, CountdownTimer, etc.)
├── services/ # Firebase services, data streams
├── models/ # Data models (Bet, Odds, Timer)
├── utils/ # Helpers, constants, animations
└── themes/ # App theme and styling


**Highlights**:  
- Clear separation of concerns.  
- Firebase integration in `services/`.  
- Widgets kept modular and reusable.  
- Easy to extend for new betting types or features.  

---

## ⚙️ Tech Stack

- **Framework**: Flutter (Dart)  
- **Backend**: Firebase (Firestore / Realtime Database)  
- **State Management**: Provider / Riverpod / setState   
- **Animations**: Flutter Animation APIs (Tween, AnimatedBuilder, etc.)  
- **Version Control**: Git & GitHub  

---

## 🚀 Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed  
- Firebase project created in [Firebase Console](https://console.firebase.google.com/)  

### Installation

1. Clone the repo:
   ```bash
   git clone https://github.com/JAIN2309/sales_bet.git
   cd sales_bet
2.Install dependencies: flutter pub get
3.Configure Firebase : 
Create a Firebase project in the Firebase Console.

Enable Firestore or Realtime Database.
Make sure your Firebase rules allow required read/write access.

📐 Design Decisions

Flutter animations for smooth UI rather than heavy third-party libraries.

Firebase real-time streaming instead of polling, for instant updates.

Modular architecture → easy to scale or add features like authentication.

Responsive design → consistent experience on mobile and web.

🚧 Future Improvements

👤 User authentication & personalized bet history.

🌗 Dark mode toggle.

📊 Advanced betting analytics dashboards.

🧪 Unit, widget, and integration tests.

📡 Offline mode with cached data.

Contact

👤 Krish Jain
📧 Email: krishjain641@gmail.com
💻 GitHub: JAIN2309

