# Oarding — Onboarding + Offboarding tracker

A single-page HR tracker for new joiners and leavers: task checklists with Done/Pending, date-wise view,
reminder drafts and a daily HR thought. Static HTML, no build step, no login.

## Notes
- Data is saved in the browser (localStorage), so it stays on the device and browser you use; it is not shared between people.
- Do not enter real employee data on a public URL you have not restricted.
- `supabase/` holds an unused database schema with login, for a shared version later.
- Not connected to Keka or Gmail; reminders are drafts you copy and send yourself.
