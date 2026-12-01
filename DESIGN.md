# ShikshAI Design System (`DESIGN.md`)

> **Status:** Fixed / Canonical Visual Contract for the entire ShikshAI Flutter Web application.
> Every screen, widget, modal, and browser surface (`web/index.html`) MUST consume tokens from this specification via `AppTheme` (`lib/ui/core/theme/app_theme.dart`) and `ShikshTokens` (`lib/ui/core/theme/shiksh_tokens.dart`). Do not introduce ad-hoc hex colors, arbitrary border radii, or alternative font families.

---

## 1. Design Thesis & Physical World

- **Product Mode:** Operate + Read hybrid — a focused multilingual STEM study workbench where students capture or upload a regional textbook page, read step-by-step explanations in **Marathi (`मराठी`)**, **Hindi (`हिंदी`)**, or **English**, listen aloud via TTS, and complete adaptive follow-up quizzes.
- **Physical Scene:** A sunlit classroom desk and printed state-board STEM workbook. The interface prioritizes **high-glare daylight readability**, calm paper warmth, and zero visual noise so learners on budget Android browsers, Chromebooks, and desktops stay focused on the concept.
- **Anti-Slop Guardrails (Strictly Enforced):**
  - No generic purple/indigo SaaS gradients or dark-mode neon effects.
  - No `Inter`, `Roboto`, `Arial`, or `Comic Neue` typography.
  - No emojis as structural or navigation icons (use crisp Material Symbols / custom vector glyphs with consistent stroke weight).
  - No ALL-CAPS tracked eyebrow labels above headings.
  - No nested cards or uniform 3-card marketing grids.
  - No colored `border-left` / `border-right` stripes thicker than `1px` on cards or callouts.

---

## 2. Color Tokens (Daylight Textbook Palette)

| Token Name | Hex | Role & Usage | Contrast Rule |
|---|---|---|---|
| `paperGround` | `#FBF9F3` | Primary app canvas (uncoated textbook paper) | Base ground |
| `surfaceElevated` | `#FFFFFF` | Primary cards, chat bubbles, quiz option surfaces | Bordered with `inkHairline` |
| `surfaceRecessed` | `#F3EFE6` | Textbook dropzone well, side rail, secondary containers | Tinted paper recess |
| `inkPrimary` | `#16302B` | Deep blackboard slate for headings, primary body, icons | > 13:1 on `paperGround` |
| `inkSecondary` | `#4E5D58` | Supporting labels, captions, metadata (tinted from `inkPrimary`) | > 6.5:1 on `paperGround` |
| `inkHairline` | `#DDD6C7` | `1px` structural borders, dividers, table rules | Subtle structural separation |
| `tealPrimary` | `#0F766E` | Primary CTAs, active tabs, selected language pill, focus rings | White `#FFFFFF` text = 5.4:1 |
| `tealTint` | `#E6F4F1` | Active selection fill, user message bubble, audio-playing pill | Use `inkPrimary` or `#0B4F4A` text |
| `saffronAccent` | `#C2410C` | Key formula callouts, adaptive quiz highlights, streak/progress | White `#FFFFFF` text = 5.1:1 |
| `saffronTint` | `#FEF3C7` | Highlighted concept chips & study tip banners | Use `#7C2D12` text (> 7:1) |
| `successInk` | `#15803D` | Correct quiz answers, mastered steps, live connection state | Tint `#DCFCE7`, border `#86EFAC` |
| `warningInk` | `#B45309` | Offline/demo fallback state, retry prompts | Tint `#FEF3C7`, border `#FCD34D` |
| `errorInk` | `#B91C1C` | Validation errors, upload failures, incorrect answers | Tint `#FEE2E2`, border `#FCA5A5` |

---

## 3. Typography (Devanagari + Latin Parity)

ShikshAI renders **Marathi (`mr-IN`)**, **Hindi (`hi-IN`)**, and **English (`en-IN`)** side by side. Both chosen families share balanced Devanagari matra clearance and crisp Latin metrics:

- **Display & Headings (`ShikshTypography.display`):** `Noto Serif Devanagari` — scholarly textbook authority for screen titles, concept headers, and quiz prompts.
- **UI, Body & Step Explanations (`ShikshTypography.body`):** `Anek Devanagari` — Ek Type's variable Devanagari + Latin sans-serif for frictionless reading across scripts.
- **Tabular Figures:** Enable `FontFeature.tabularFigures()` on all quiz counters, scores, step indices, and file sizes.

| Scale Role | Font Family | Size / Line Height | Weight | Tracking |
|---|---|---|---|---|
| `displayLarge` | `Noto Serif Devanagari` | `28px / 36px` | `700` | `-0.02em` |
| `headlineMedium` | `Noto Serif Devanagari` | `22px / 30px` | `600` | `-0.015em` |
| `titleMedium` | `Anek Devanagari` | `16px / 24px` | `600` | `0em` |
| `bodyLarge` | `Anek Devanagari` | `15.5px / 25px` | `400` | `0em` |
| `bodyMedium` | `Anek Devanagari` | `14px / 21px` | `400` | `0em` |
| `labelLarge` | `Anek Devanagari` | `13.5px / 18px` | `600` | `0.01em` |

**Measure & Line Length:** Long-form explanations and tutor responses are constrained to `maxWidth: 680px` (~65–72ch) for comfortable reading on wide desktop monitors.

---

## 4. Spacing, Radii, Elevation & Motion

### Spacing Scale (`8dp` Rhythm)
`xs = 4px` · `sm = 8px` · `md = 12px` · `base = 16px` · `lg = 24px` · `xl = 32px` · `2xl = 48px`

### Border Radius Hierarchy (Purpose-Bound)
- **Containers / Panels / Textbook Preview:** `16px` (`ShikshRadii.lg`)
- **Cards / Quiz Options / Tutor Bubbles:** `12px` (`ShikshRadii.md`)
- **Buttons / Inputs / Chips:** `10px` (`ShikshRadii.sm`)
- **Status Pills / Language Segmented Controls:** `999px` (`ShikshRadii.pill`)

### Elevation & Borders
- **Flat-first structural depth:** Prefer `1px solid inkHairline` (`#DDD6C7`) over heavy drop shadows.
- **Floating / Sticky Action Bar & Popovers:** Soft directional shadow only (`Offset(0, 6)`, `blurRadius: 18`, `Color(0x1216302B)`). Never use zero-offset colored halos or hard brutalist block shadows.

### Motion & Reduced Motion
- **Standard transition:** `180ms` (`Curves.easeOutCubic`) for hover, tab switches, and quiz feedback.
- **Enter / Reveal:** `240ms` (`Curves.easeOutExpo`) used sparingly on primary explanation arrival.
- **Reduced Motion:** Always inspect `MediaQuery.disableAnimationsOf(context)` — collapse transitions to `Duration.zero` and disable pulsing audio indicators when enabled.

---

## 5. Responsive Layout & Shell Architecture

### Breakpoints
- **Desktop / Wide Tablet (`>= 960px`):** Two-pane **Workbook Workbench** inside a centered max-width `1320px` shell:
  - **Left Pane (`380px`–`420px` fixed):** Textbook Page Capture & Context Rail (dropzone/upload button, `XFile` byte preview with zoom/clear, subject/grade selector, sample curriculum pages for instant testing, and quick-doubt prompt chips).
  - **Right Pane (`Expanded`):** Active Study Canvas with segmented mode switch (`Step-by-Step Tutor` | `Adaptive Quiz`), persistent **Read Aloud (`flutter_tts`)** control bar, and interactive `flutter_ai_toolkit` / structured tutor workspace.
- **Compact / Mobile (`< 960px`, verified down to `390px`):**
  - Single-column layout with sticky `64px` top header (ShikshAI wordmark, `मराठी / हिंदी / English` switcher, status pill).
  - Compact collapsible textbook page banner at top + full-height Tutor / Quiz workspace below.
  - All tap targets `>= 44x44px` (`48x48dp` recommended on primary buttons).

---

## 6. Interactive 8-State & Accessibility Contract

Every interactive control (buttons, language pills, upload zone, quiz choices, TTS play/stop) MUST explicitly support:
1. **Default** — clear label and `1px` structural boundary.
2. **Hover** — subtle surface tint (`tealTint` or `surfaceRecessed`) + pointer cursor (`SystemMouseCursors.click`).
3. **Focus-Visible** — crisp `2px` `#0F766E` ring (`Focus` / `FocusTraversalGroup` compliant).
4. **Active / Pressed** — subtle background darken without shifting layout bounds.
5. **Disabled** — `0.45` foreground opacity, non-interactive cursor, clear semantics.
6. **Loading** — inline progress/streaming indicator (`Semantics(liveRegion: true)`).
7. **Empty** — actionable onboarding state with sample textbook page starters (Physics, Biology, Algebra) so first-time users can test immediately without an image on hand.
8. **Error** — specific problem + one-click recovery (e.g., retry, switch to offline/demo mode when Firebase isn't configured yet, or re-pick image).

**Browser Surface Parity (`web/index.html`):**
- `::selection` themed with `#FEF3C7` background and `#16302B` ink.
- Custom thin scrollbar matching `#DDD6C7` / `#0F766E`.
- `theme-color` meta set to `#FBF9F3` and `<html lang="en">` with UTF-8 Devanagari font preconnects.
