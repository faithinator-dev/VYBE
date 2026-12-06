# VYBE

A Flutter social network for conversations, communities and creative expression.

VYBE combines a modern social feed with lightweight messaging and creator profiles in a dark-first, mobile-first experience.

## Current foundation

- Flutter + Dart, Material 3
- Riverpod state management
- go_router navigation
- Feature-first project structure
- Local demo data and interactions (no backend credentials required)
- Responsive navigation for phone and larger screens

## Run locally

```bash
flutter pub get
flutter run
```

## Project status

VYBE is an actively developed MVP foundation. Authentication, persistence, real-time messaging, media uploads, push notifications and moderation services need to be connected before production launch.

## Structure

```
lib/
  app/
  core/
  features/
    feed/
    compose/
    profile/
    search/
    inbox/
```


## Backend

Supabase setup instructions and the initial database/RLS schema are in [supabase/README.md](supabase/README.md). The app stays in local-demo mode until `SUPABASE_URL` and `SUPABASE_PUBLISHABLE_KEY` are supplied through Dart defines.
