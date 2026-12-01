# ShikshAI

An adaptive, multimodal Flutter Web & Gemini tutoring companion bridging regional-language curricula (**Marathi**, **Hindi**, **English**) and foundational STEM mastery.

## Key Documents
- [`DESIGN.md`](DESIGN.md) — Fixed visual design system (Daylight Textbook palette, `Noto Serif Devanagari` + `Anek Devanagari` typography, spacing, responsive layout, and 8-state interaction rules).
- [`AGENTS.md`](AGENTS.md) — Engineering constitution, MVVM + Repository architecture, and verification gates.
- [`SUBMISSION.md`](SUBMISSION.md) — Polished hackathon project write-up.

## Local Development

```bash
flutter pub get
flutter run -d chrome
```

By default, ShikshAI launches cleanly in **Offline-Safe Demo Mode** with sample STEM textbook pages (Photosynthesis, Ohm's Law, Pythagorean Theorem), interactive doubt chat, read-aloud TTS (`flutter_tts`), and adaptive quizzes.

### Connecting Live Firebase AI Logic (`gemini-2.5-flash`)

1. Configure your Firebase Web app (`lib/firebase_options.dart`) with FlutterFire:
   ```bash
   flutterfire configure --platforms=web
   ```
2. Provision Firebase AI Logic on your Firebase project (mandatory to avoid `PERMISSION_DENIED`):
   ```bash
   npx -y firebase-tools@latest init ailogic
   ```
   Or pass credentials at build time via `--dart-define`:
   ```bash
   flutter build web --release \
     --dart-define=FIREBASE_API_KEY=... \
     --dart-define=FIREBASE_APP_ID=... \
     --dart-define=FIREBASE_MESSAGING_SENDER_ID=... \
     --dart-define=FIREBASE_PROJECT_ID=...
   ```

## Verification

```bash
flutter analyze
flutter test
flutter build web --release
```

## Cloud Run Deployment (Docker + Nginx)

```bash
gcloud run deploy shikshai --source . --port 8080 --allow-unauthenticated
```
