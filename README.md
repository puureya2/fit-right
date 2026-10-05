# AI Gym Buddy (Flutter)

> **⚠️ This is the v2.0 (Flutter) prototype — the original build that proved the concept.**
> The latest version (v3.0) has since pivoted to Next.js. This repo remains public
> as a reference implementation of Gemini AI + Firebase + Flutter integration.

AI-powered fitness coach built with Flutter. Chat with an AI trainer, log workouts,
and track progress — all backed by Gemini.

## Why This Repo Exists

| Goal | Result |
|------|--------|
| **Gemini AI chat** in a mobile app | ✅ Fully working — natural language fitness coaching |
| **Firebase** for auth + real-time data | ✅ Firestore for logs, Firebase Auth for users |
| **Flutter** as a cross-platform framework | ✅ Single codebase, iOS + Android |

All three worked. The Next.js v3.0 later inherited the Gemini patterns proven here.

## Tech Stack

- **Flutter** (Dart) — cross-platform iOS & Android
- **Gemini API** — AI chat coaching
- **Firebase** — Auth + Firestore + Cloud Functions
- **Provider** — state management

## Features

- 💬 AI chat coach powered by Gemini
- 📊 Workout logging with Firestore persistence
- 🔐 Firebase authentication
- 📱 Cross-platform (iOS & Android)

## Quick Start

```bash  
git clone https://github.com/puureya2/ai-gym-buddy-v2.0.git  
cd ai-gym-buddy-v2.0  
flutter pub get  
flutter run  
