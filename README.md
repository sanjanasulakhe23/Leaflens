# Leaflens Flutter App

An AI-powered plant doctor app with multilingual support (English, Hindi, Marathi), disease detection, chatbot, reminders, and user profile management.

## Features
- User login/signup with SQLite storage
- Language selection and instant switching
- Home page with reminders and famous plant diseases
- Scan page: upload leaf image, get disease info from backend
- Chatbot: upload image, ask questions, get answers from backend
- Profile editing
- Green/white modern UI

## Setup

1. **Install Flutter** ([instructions](https://flutter.dev/docs/get-started/install))
2. **Install dependencies:**
   ```bash
   flutter pub get
   ```
3. **Run the app:**
   ```bash
   flutter run
   ```
   (Connect a device or use an emulator)

## Backend
- Requires the FastAPI backend running at `http://localhost:8000` (see backend/README.md)
- Make sure the backend is running before using Scan or Chatbot features

## Deployment
- For Android/iOS: build with `flutter build apk` or `flutter build ios`
- For web: `flutter build web`

## Notes
- Update the backend URL in API calls if deploying to a server or using a real device.
- All user data is stored locally using SQLite.

---

For any issues, contact the developer or open an issue in the repository.
