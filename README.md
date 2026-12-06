# Oarding — Onboarding + Offboarding tracker

A single-page HR tracker for new joiners and leavers: task checklists with Done/Pending, date-wise view,
reminder drafts and a daily HR thought. Static HTML + [Supabase](https://supabase.com) (database + auth).

## How access works
- Anyone can reach the page, but **no data is readable without signing in**.
- Row Level Security allows only emails listed in `public.hr_users` to read or write.
  Add an HR user (SQL editor):
  ```sql
  insert into public.hr_users (email) values ('hr.person@yourcompany.com');
  ```
- Turn off open sign-ups in Supabase → Authentication → Sign In / Providers → "Allow new users to sign up",
  and create HR users from Authentication → Users instead.
- Temporary passwords generated for new joiners are **never stored**.
- `config.js` holds the project URL and the *publishable* key, which is safe to publish; RLS does the protecting.
  Never commit a `service_role` key.

## Setup from scratch
1. Create a Supabase project and run `supabase/migrations/0001_oarding_init.sql`.
2. Put your project URL and publishable key in `config.js`.
3. Deploy the folder as a static site (e.g. Vercel). No build step.

## Notes
- Saving writes changed records to Supabase; if two people edit the same record at once, the last save wins.
- Not connected to Keka or Gmail; reminders are drafts you copy and send yourself.
