# Supabase setup

1. Create a Supabase project and run [`supabase-schema.sql`](supabase-schema.sql) in its SQL Editor.
2. In Project Settings → API, copy the project URL and the public anon/publishable key. Put them in `SUPABASE_URL` and `SUPABASE_ANON_KEY` near the top of the inline script in `bible_reading_planner.html`. Do not use a service role key in this file.
3. In Authentication → URL Configuration, set the site URL to where this HTML app is hosted. Add that URL to the redirect URL allow list so password reset links can return to the app.
4. Enable email signups in Authentication → Providers → Email. If email confirmation is enabled, users need to confirm before signing in.

The app keeps its browser copy in localStorage. On first sign in, it imports that copy when the account has no plan, progress, or notes. If the account already has data, the account copy becomes the browser copy. While signed in, edits are saved locally first and synced to the account; going offline leaves local mode usable and reconnecting retries the sync.
