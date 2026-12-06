# VYBE Supabase setup

Use a dedicated Supabase project for VYBE; do not reuse another app's database.

1. Create a project named `vybe-development` in your chosen Supabase organization and wait for it to become healthy.
2. Open SQL Editor and run [schema.sql](schema.sql). It creates profiles, posts, likes, comments, follows, bookmarks, conversations, members, messages, notifications, blocks, reports, RLS policies and media buckets.
3. Enable Email auth. Configure redirect URLs before adding OAuth or email-link login.
4. Copy the Project URL and **publishable** key from Connect.
5. Run the Flutter app with:

```bash
flutter pub get
flutter run --dart-define=SUPABASE_URL=https://YOUR_REF.supabase.co --dart-define=SUPABASE_PUBLISHABLE_KEY=sb_publishable_YOUR_KEY
```

Only a publishable key belongs in the mobile app. Never use a service-role or secret key in Flutter.

Buckets:
- `vybe-avatars`: public profile images; paths begin with the uploader UUID.
- `vybe-post-media`: public feed media; paths begin with the uploader UUID.
- `vybe-chat-media`: private media; path format `conversation_uuid/uploader_uuid/file`.

The schema is committed as a setup artifact and has **not** been applied to any hosted database. New Supabase projects may require explicit Data API exposure settings; the schema includes authenticated-role grants, but the project's API settings should still be checked.

Before production, verify every policy and test block/report flows, account recovery, moderation, rate limits and privacy settings using separate test accounts.
