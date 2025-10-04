Toki — Real‑time Chat App (Flutter)

Toki is a modern, Discord‑style chat app where communities, channels and messages feel fast and simple. This repo contains the Flutter client.

— Minimal, clean start: no inline code comments, clear folder layout, ready for your first Git commit.

**Status**
- MVP scaffold running on Android/iOS/Web/Desktop.
- Local in‑memory chat to validate UI and navigation.

**Tech Stack**
- Flutter 3 (Material 3)
- Dart 3
- Routing: `go_router`
- State management: `flutter_riverpod`
- Typography: `google_fonts` (Poppins)

**Folder Structure**
- `toki/lib/main.dart` — app entry, themes, router, basic screens
- `toki/lib/src/app/` — future app-level setup (router, theme, DI, providers)
- `toki/lib/src/features/auth/` — authentication (data, domain, presentation)
- `toki/lib/src/features/chat/` — chat (data, domain, presentation)
- `toki/lib/src/features/servers/` — servers/spaces (data, domain, presentation)
- `toki/lib/src/shared/` — shared widgets, services and utils
- `toki/assets/branding/` — Toki logos used in the app
- `toki/pubspec.yaml` — dependencies and asset registration

**Getting Started**
- `cd toki`
- `flutter pub get`
- Run on your target:
  - Android: `flutter run -d <emulator|deviceId>`
  - iOS (macOS): `flutter run -d <simulator|deviceId>`
  - Web: `flutter run -d chrome`
  - Windows Desktop: `flutter run -d windows`

**What’s Included**
- Light/dark themes with Toki colors and Poppins text.
- Home with servers/channels list and a simple per‑channel chat.
- Sign‑in placeholder screen and route.

**Architecture Principles**
- Feature‑first folders: `features/<feature>/{data,domain,presentation}`.
- Shared, app‑wide helpers in `src/shared` only when truly cross‑feature.
- UI driven by Riverpod providers, navigation via GoRouter.

**Branding**
- PNG assets in `toki/assets/branding/`.
- Update assets via the same path and hot‑reload.

**Security & Privacy (Planned)**
- Auth with Firebase Auth or Supabase Auth.
- Role‑based access per server/channel.
- Client only stores the minimum needed; secrets in `.env`/build configs.

**Roadmap**
- Choose backend: Firebase (Firestore + Storage) or Supabase (Postgres + Realtime).
- Realtime messages, typing indicators, read receipts.
- Profiles, avatars, mentions, media uploads, moderation tools.
- Push notifications, deep links, and offline cache.

**Contributing & Code Style**
- Keep code self‑explanatory; avoid inline comments.
- Prefer small widgets, clear names, and feature‑first organization.

**License**
- TBD (add your preferred license before public release).
