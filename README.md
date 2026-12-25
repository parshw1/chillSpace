# chillSpace

**Chat. Meet. Chill.** A dark-themed, anonymous social app for random chats, community rooms, encrypted private rooms, calls and live streaming, built with Flutter.

> **Status:** early development. The app foundation is written but has not yet been compiled or tested. Most features below are planned.

## Contents
- [Features](#features)
- [Platforms](#platforms)
- [Tech stack](#tech-stack)
- [Getting started](#getting-started)
- [Architecture](#architecture)
- [Project structure](#project-structure)
- [Safety and privacy](#safety-and-privacy)
- [Design](#design)
- [Roadmap](#roadmap)
- [Contributing](#contributing)
- [License](#license)

## Features

| Feature | Description | Status |
|---|---|---|
| Theme, routing, navigation | Dark theme and bottom navigation | Written |
| Splash screen | Animated planet logo | Written |
| Sign-in | Custom screens, anonymous identity | Placeholder |
| Home | Search, popular rooms, quick actions, active users | Planned |
| Rooms and text chat | Topic rooms with community moderation | Planned |
| Profile | Settings and preferences | Planned |
| Random chat | Text-only pairing by gender, hobbies and topics | Planned |
| Voice and video | Calls within rooms | Planned |
| Private rooms | End-to-end encrypted, created from the **+** button | Planned |
| Go Live | Live streaming with audience chat | Planned |
| Notifications | Activity list and push alerts | Planned |
| Minimised chat | Messages shown over a transparent background | Planned |

## Platforms

Android and web come first. Desktop and iOS follow.

The minimised chat view depends on the platform:

| Platform | Behaviour |
|---|---|
| Android | Transparent overlay, with the user's permission |
| Desktop | Transparent always-on-top window |
| Web | Small non-transparent pop-out, in supported browsers only |
| iOS | Notifications only, since overlays on other apps aren't allowed |

## Tech stack

| Layer | Choice |
|---|---|
| App | Flutter (3.27 or later) |
| State management | Riverpod |
| Routing | go_router |
| Animation | Flutter's built-in animation APIs |
| Backend (planned) | Supabase: authentication, Postgres, realtime |
| Calls and streaming (under consideration) | LiveKit |
| Backend (long term) | Custom backend, planned in Django |

## Getting started

You need the Flutter SDK, plus Android Studio or an Android device, or Chrome for web. Run `flutter doctor` to check your setup.

If you're setting up from the source archive:

```bash
flutter create chill_space --platforms=android,web
cd chill_space
# Replace lib/ with the project's lib/ folder
rm test/widget_test.dart   # tests the default counter app
flutter pub add flutter_riverpod go_router
flutter run                # or: flutter run -d chrome
```

No backend keys are needed yet.

## Architecture

The app is organised by feature. As features are built, data will flow in one direction:

```
Screen → Riverpod provider → Repository → Data source
```

- **Screens** display state and forward user actions.
- **Providers** hold state and app logic.
- **Repositories** define what the app needs from its data.
- **Data sources** are mock data first, then Supabase, then the custom backend.

Screens never call the backend directly, so switching backends should mostly affect the data layer.

### Scaling principles
- Paginate messages and room lists using cursors.
- Subscribe to realtime updates only for what is on screen.
- Enforce permissions on the server, never only in the app.
- Rate-limit messages, reports and room creation.
- Keep media in object storage, not in the database.

## Project structure

```
lib/
  main.dart
  app/          theme, router
  core/widgets/ shared widgets such as the logo
  features/
    auth/presentation/   splash, sign-in
    home/presentation/   navigation shell
```

Each feature will gain `data/`, `domain/` and `presentation/` folders as it grows. Rooms, chat and profile folders are still to come.

## Safety and privacy

All of this is planned and should be in place before public release.

- Report and block, plus a minimum age.
- Suspension based on reports from unique, established accounts, with review before termination.
- Room owners and their assigned helpers manage rooms.
- Topic rooms have elected, rotating moderators who can be recalled by vote, with a visible action log.
- Private rooms are end-to-end encrypted. Reports include only the messages the reporter chooses to submit.
- "Anonymous" means other users see a nickname and avatar. The service still holds account data needed to sign in.

## Design

Dark mode only, with a deep navy-purple background and purple accents. The logo is drawn in code.

| Token | Value |
|---|---|
| Background | `#0D0A1A` |
| Surface | `#18132B` |
| Primary | `#8B5CF6` |
| Accent | `#A78BFA` |
| Muted text | `#9C96B5` |

Animations should be light and respect the device's reduced-motion setting.

## Roadmap

1. [x] Theme, navigation and splash screen (awaiting first build)
2. [ ] Sign-in
3. [ ] Home
4. [ ] Rooms
5. [ ] Text chat
6. [ ] Profile
7. [ ] Random chat
8. [ ] Voice and video
9. [ ] Private rooms and Go Live
10. [ ] Desktop and iOS

## Contributing

This is a personal project. Before committing, run `dart format .` and `flutter analyze`. Never commit secret keys.

## License

No license has been chosen yet.