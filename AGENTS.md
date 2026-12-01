# AGENTS.md — ShikshAI Engineering Constitution

This repository is **ShikshAI**, an adaptive, multimodal Flutter Web & Gemini tutoring companion bridging regional-language curricula (Marathi, Hindi, English) and foundational STEM mastery.

## 1. Architecture & Layer Boundaries
Follow strict separation of concerns:
- `lib/domain/` — Pure Dart immutable models (`TutorLanguage`, `TextbookContext`, `TutorStep`, `QuizQuestion`, `QuizSession`, `TutorReply`) and abstract `TutorRepository` contract. No Flutter UI imports.
- `lib/data/` — Services and repositories:
  - `FirebaseAiTutorService`: Wraps `firebase_ai` (`FirebaseAI.googleAI`) using `gemini-2.5-flash` for multimodal textbook (`XFile` bytes) step-by-step explanations and structured JSON adaptive quizzes.
  - `DemoTutorService`: Deterministic, offline-resilient fallback providing realistic Marathi, Hindi, and English STEM explanations and quizzes when Firebase is not yet configured or connectivity drops.
  - `SpeechService`: Wraps `flutter_tts` with safe Web language codes (`mr-IN`, `hi-IN`, `en-IN`), stop/pause cleanup, and unsupported-browser error handling.
  - `ToolkitGeminiProvider`: Implements `LlmProvider` from `flutter_ai_toolkit` so students can ask follow-up doubts seamlessly inside `LlmChatView`.
- `lib/ui/` — Theme (`core/theme/`), shared widgets (`core/widgets/`), and feature views/viewmodels (`features/tutor/`). Views stay lean and bind to `ChangeNotifier` ViewModels via `ListenableBuilder`.

## 2. Mandatory Design System Contract
- All visual tokens, colors, fonts (`Noto Serif Devanagari` + `Anek Devanagari`), spacing (`8dp` rhythm), radii, and 8-state interaction rules are locked in `DESIGN.md`.
- Never hardcode arbitrary hex colors, font families, or spacing values inside feature widgets; read from `Theme.of(context)` and `ShikshTokens.of(context)`.

## 3. Flutter Web & Multimodal Safety Rules
- **XFile Byte Handling:** Always read picked images via `await file.readAsBytes()` (`Uint8List`) and pass `InlineDataPart(mimeType, bytes)` to Gemini. Never rely on `dart:io` `File` paths in Web-compatible code.
- **Connectivity & Firebase Graceful Degradation:** `Firebase.initializeApp()` must never crash the app when `firebase_options.dart` is unconfigured or offline. Fall back cleanly to `DemoTutorService` with a clear status pill and recovery banner.
- **Accessibility:** Every icon-only button requires a `tooltip` and `Semantics(label: ...)`. Maintain `>= 44x44px` touch targets and respect `MediaQuery.disableAnimationsOf(context)`.

## 4. Verification Gate
Before declaring any change complete:
1. `flutter analyze` — zero errors or warnings.
2. `flutter test` — all unit and widget tests pass.
3. `flutter build web --release` — production web bundle compiles cleanly for Nginx/Cloud Run.
