# 🚀 AI-Powered Smart Expense Tracker

A modern, highly-polished personal finance application built with Flutter that leverages advanced Generative AI (Google Gemini 2.5) to completely automate expense tracking. Say goodbye to manual data entry!

## 📸 Screenshots

| Dashboard | Add Expense | AI Insights | Settings |
| :---: | :---: | :---: | :---: |
| ![Dashboard](screenshots/dashboard.png) | ![Add Expense](screenshots/add_expense.png) | ![AI Insights](screenshots/insights.png) | ![Settings](screenshots/settings.png) |

## ✨ Key Features

- **📸 AI Bill Scanning (Multimodal):** Snap a picture of your physical receipt. The AI will automatically read the image, calculate the total amount, identify the merchant, and categorize the purchase.
- **🎙️ Voice Dictation:** Simply tap the microphone and say, *"I spent \$15 on lunch today."* The AI will parse your natural language and log the exact expense.
- **🧠 Smart Financial Advisor:** An AI-powered dashboard that analyzes your recent spending trends, provides future forecasts, and gives actionable budgeting advice.
- **📊 Real-time Gamified Budgeting:** Set a custom monthly budget limit and watch a dynamic progress bar fill up as you spend, keeping you financially accountable.
- **📄 Professional PDF Export:** Instantly generate and share a beautifully formatted, itemized PDF report of your monthly expenditures.
- **🌙 Modern UI/UX:** Built with Material 3, smooth micro-animations (`flutter_animate`), animated pie charts (`fl_chart`), and a sleek dark-mode aesthetic.
- **📴 Fully Offline-Capable Storage:** Uses Hive (NoSQL) to persist all your transactions locally on your device for maximum privacy and speed.

---

## 🛠️ Technology Stack

- **Framework:** Flutter (Dart)
- **State Management:** BLoC (`flutter_bloc`)
- **Local Database:** Hive NoSQL (`hive`, `hive_flutter`)
- **AI Integration:** Google Generative AI (`google_generative_ai`)
- **Data Visualization:** FL Chart (`fl_chart`)
- **Native Hardware Access:** `image_picker` (Camera/Gallery), `speech_to_text` (Microphone), `permission_handler`

---

## ⚙️ Getting Started & Setup

Follow these instructions to get the project up and running on your local machine.

### Prerequisites
1. **Flutter SDK:** Ensure you have Flutter installed on your machine. ([Install Flutter](https://docs.flutter.dev/get-started/install))
2. **Android Studio / Xcode:** For running emulators or building to physical devices.
3. **Gemini API Key:** You will need a valid Google Gemini API key to utilize the AI features. (Get one from [Google AI Studio](https://aistudio.google.com/)).

### Installation Steps

1. **Clone the repository:**
   ```bash
   git clone <your-repository-url>
   cd ai_expense_tracker
   ```

2. **Install Flutter Dependencies:**
   ```bash
   flutter pub get
   ```

3. **Configure API Key:**
   - Open `lib/services/ai_service.dart`.
   - Locate the `_apiKey` variable at the top of the `AIService` class.
   - Replace the placeholder string with your actual Gemini API Key.
   *(Note: For production apps, never hardcode API keys. Use `.env` files or secure backend proxy servers).*

4. **Run Code Generation (if modifying Hive Models):**
   If you make any changes to the `Transaction` model in `lib/models/transaction.dart`, you must regenerate the Hive adapters:
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

5. **Run the App:**
   Connect a physical device or start an emulator, then run:
   ```bash
   flutter run
   ```

---

## 📱 Permissions Required (Android)
If you are building for Android, ensure you do a clean build (`flutter clean`) if you just downloaded the repository so the OS registers the following required permissions in the `AndroidManifest.xml`:
- `android.permission.INTERNET` (For Gemini AI API calls)
- `android.permission.RECORD_AUDIO` (For Voice-to-Text features)
- `android.permission.CAMERA` (For Scanning Receipts)

---

## 🎓 Academic / College Use
This project was designed with Clean Architecture and the BLoC pattern in mind, making it an excellent reference for university final-year projects or dissertations focusing on the intersection of Mobile Development and Large Language Models (LLMs).
