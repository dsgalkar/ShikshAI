**Title**

**ShikshAI**

### **Subtitle**

An adaptive, multimodal Flutter & Gemini tutoring companion bridging regional-language curricula and foundational STEM mastery.

### **Project Description** *(~185 words)*

**Inspiration:**

Recent education data (ASER) shows that while rural school enrollment exceeds 95%, only 23.4% of Grade 3 students can read a Grade 2 text due to language barriers. Aligned with NEP 2020’s mother-tongue policy, ShikshAI turns regional textbooks into accessible, personalized tutors.

**What it does:**

Students snap or upload a photo of any textbook page or ask doubts in Marathi, Hindi, or English. Gemini explains complex concepts step-by-step in their local language, generates adaptive follow-up quizzes, and reads explanations aloud.

**How we built it:**

Using **Google Antigravity** paired with the official Dart & Flutter and Cloud Run MCP servers, we built a cross-platform Flutter Web app powered by `firebase_ai` (Gemini 2.5 Flash), `flutter_ai_toolkit`, `image_picker`, and `flutter_tts`, deployed via Docker/Nginx on Google Cloud Run.

**Challenges we ran into:**

Managing patchy connectivity, handling browser `XFile` byte uploads cleanly in Flutter Web, and configuring Nginx fallback routing on Cloud Run.

**Accomplishments we're proud of:**

Shipping a live, vernacular multimodal AI tutor from Antigravity to a public Cloud Run URL during a rapid sprint.

**What we learned:**

Pairing a clear `AGENTS.md` constitution with Dart and Cloud Run MCP servers turns Antigravity into an ultra-fast Flutter coding and deployment agent.

**What's next for our project:**

Adding Flutter’s GenUI SDK for dynamic interactive diagrams and offline local-language curriculum packs.
