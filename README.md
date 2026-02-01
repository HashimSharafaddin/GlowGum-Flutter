# Glow Gum

**Glow Gum** is a mobile application for AI-powered dental disease checking. It connects to a Django backend to upload mouth images and receive diagnostic reports.

---

## Project Aim

The project aims to provide an easy, mobile-first way for users to:

- **Check oral health** by capturing or uploading mouth images.
- **Get AI-based reports** from a Django server that analyzes images and returns status and recommendations.
- **Keep a history** of past checks and access in-app dental/health information.
- **Use the app in Arabic or English** with a simple, accessible interface.

---

## App Functions

| Function | Description |
|---------|-------------|
| **Authentication** | Register, login, and manage profile (edit name, email, mobile, password). |
| **Dental diagnosis** | Capture a photo with the camera or pick an image from the gallery, then upload it to the server for AI analysis. |
| **View results** | See the processed image and a text report (e.g. healthy / inflamed, recommendations). |
| **History** | List all past diagnoses, open any result again, and delete items. |
| **News / information** | Browse in-app articles (titles, images, body text) loaded from local data. |
| **Profile & settings** | Edit user data, change language (Arabic / English), and log out. |

---

## App Features

- **Bilingual:** Arabic and English with RTL support (easy_localization).
- **Portrait-only:** Optimized for portrait orientation.
- **Offline-ready UI:** Screens and navigation work; diagnosis and history need network.
- **Image sources:** Camera or gallery for mouth images before upload.
- **Persistent session:** Login state and language choice saved (SharedPreferences).
- **Onboarding:** First-time intro screens, then login or register.
- **Responsive layout:** Uses screen dimensions and theme (colors, fonts, spacing).

---

## Diagnosis report

- **Report language:** The diagnosis report returned from the server is based on the selected app language (Arabic or English). The app sends the current locale so the backend can return the report text in the user’s language.
- **Processed image:** The returned image has markers at the detected infections from the uploaded image, with the type of each infection indicated (e.g. labeled regions or annotations on the image).

---

## Work Flow

```
┌─────────────┐     ┌──────────────┐     ┌─────────────┐
│   Splash    │────▶│  Onboarding  │────▶│ Login /     │
│   (2 sec)   │     │  (first run) │     │ Register    │
└─────────────┘     └──────────────┘     └──────┬──────┘
       │                    │                    │
       │ (logged in)        │ (returning user)   │ (success)
       ▼                    ▼                    ▼
┌─────────────────────────────────────────────────────────┐
│                      Main (tabs)                          │
│  ┌─────────────┬─────────────────┬─────────────────────┐ │
│  │    Home     │  Upload (Diagnosis) │    History       │ │
│  │  • News     │  • Camera/Gallery   │  • Past results │ │
│  │  • Profile  │  • Send image      │  • Delete item   │ │
│  │  • Language │  • View result     │  • Open result  │ │
│  │  • Logout   │                    │                  │ │
│  └─────────────┴─────────────────┴─────────────────────┘ │
└─────────────────────────────────────────────────────────┘
       │                    │                    │
       │ (tap news)         │ (upload & success)  │ (tap item)
       ▼                    ▼                    ▼
┌─────────────┐     ┌──────────────────┐     ┌─────────────┐
│ News detail │     │ Processing result │     │ Same result  │
│ (title,     │     │ (image + report)  │     │ screen       │
│  body, img) │     └──────────────────┘     └─────────────┘
└─────────────┘

Backend (Django):
  • Auth: register, checkLogin, editUserData
  • Dental: processImage (upload), getUploadsHistoryList, deleteHistoryItem
  • Response: status, processed_image_url, statusReport
```

**High-level flow:**

1. **Splash** → If first open → **Onboarding** → **Login/Register**. If already logged in → **Main**.
2. **Login/Register** → Success → save user and go to **Main**.
3. **Main** has three tabs: **Home** (news, profile, language, logout), **Upload** (diagnosis), **History** (past results).
4. **Upload:** User selects/captures image → app sends it to Django → server returns result → app shows **Processing result** (image + report).
5. **History:** List from server; tap item → same **Processing result** screen; delete removes item and refreshes list.
6. **Profile:** Edit user info and (optionally) password; changes sent to Django.

---

## Used Techs and Libraries

### Core

| Technology | Purpose |
|------------|--------|
| **Flutter** | Cross-platform mobile app (iOS & Android). |
| **Dart** (SDK ≥3.3.1) | App language. |

### State & architecture

| Package | Purpose |
|---------|--------|
| **flutter_bloc** | State management (Auth, Upload, History). |
| **equatable** | Value equality for Bloc states/events. |
| **get_it** | Dependency injection (repository, API, Blocs). |

### Network & backend

| Package | Purpose |
|---------|--------|
| **dio** | HTTP client and file upload to Django API. |

### Navigation & UI

| Package | Purpose |
|---------|--------|
| **auto_route** | Declarative routes and code-generated navigation. |
| **easy_localization** | Arabic/English and locale handling. |
| **flutter_svg** | SVG assets (if used). |

### Local storage & media

| Package | Purpose |
|---------|--------|
| **shared_preferences** | Session, user prefs, language, first-open flag. |
| **image_picker** | Camera and gallery image selection. |
| **image_cropper** | Optional cropping of selected image. |

### Other

| Package | Purpose |
|---------|--------|
| **url_launcher** | Opening external links (e.g. from news). |
| **another_flushbar** | Snackbar/toast messages. |
| **animated_visibility** | Simple show/hide animations. |

### Dev / tooling

| Package | Purpose |
|---------|--------|
| **auto_route_generator** | Generate route code from annotations. |
| **flutter_gen_runner** | Generate asset/font references. |
| **build_runner** | Run code generators. |
| **flutter_lints** | Lint rules. |

### Backend

- **Django** (REST API): auth, image upload, AI processing, history CRUD.
- **Base URL** for the API is set in `lib/config/constants.dart` (`serverURL`).

---

## Screenshots

### Splash & Auth
| Splash | Login | Register |
|--------|-------|----------|
| ![Splash](screenshots/splash.png) | ![Login](screenshots/login.png) | ![Register](screenshots/register.png) |

### Main & Diagnosis
| Main screen | Diagnosis | History |
|-------------|-----------|---------|
| ![Main screen](screenshots/main_screen.png) | ![Diagnosis](screenshots/diagnosis.png) | ![Diagnosis history](screenshots/diagnosis_history.png) |

### Diagnosis flow & Report
| Diagnosis (EN) | Report (EN) | Report (AR) |
|----------------|-------------|-------------|
| ![Diagnosis EN](screenshots/diagnosis_en.png) | ![Report EN](screenshots/diagnosis_report_en.png) | ![Report AR](screenshots/diagnosis_report_ar.png) |

### News / Health articles
| Health article |
|----------------|
| ![Health article](screenshots/health_article.png) |

---

## Getting Started

1. **Clone the repository** and open the project in your IDE.
2. **Set the backend URL** in `lib/config/constants.dart` (`serverURL`) to your Django API base URL.
3. **Install dependencies:**  
   `flutter pub get`
4. **Run the app:**  
   `flutter run`  
   Or build:  
   `flutter build apk` / `flutter build ios`

For more on Flutter:

- [Flutter documentation](https://docs.flutter.dev/)
- [Flutter cookbook](https://docs.flutter.dev/cookbook)
