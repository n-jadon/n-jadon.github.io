# n-jadon.github.io

A personal, zero-dependency browser homepage and startpage built as a self-contained HTML dashboard.

## Features

- **Shortcut Board**: Organize links into custom sections, drag-and-drop cards across sections, reorder sections, and undo removals.
- **Search & Filter**: Filter shortcuts live as you type, navigate results with the arrow keys, or press `Enter` to search via Google, DuckDuckGo, Perplexity, YouTube, or GitHub (or open typed URLs directly).
- **Today's Focus & Daily Fact**: A daily focus prompt that resets each midnight plus a built-in offline library of daily facts with streak tracking.
- **Slide-Out Side Panels**:
  - **Ask Claude**: Supports both **claude.ai** hand-off (uses your Pro/Max subscription in a new tab or Claude Desktop app) and inline streaming via your **Anthropic API key**.
  - **Tasks**: Quick checklist with inline double-click editing and undo support.
  - **Notes**: Auto-saved local scratchpad with word count and one-click copy.
  - **Focus Timer**: Pomodoro timer with configurable focus/break durations, audio chime, and optional desktop notifications.
- **Personalization & Weather**: Dark, light, and system-auto themes, 6 accent colors, dropdown month calendar, and optional geolocation weather via Open-Meteo (`°C` / `°F`).
- **Privacy & Cloud Sync**: Works locally in `localStorage` by default, or syncs per-user across browsers via **Supabase** (Magic Link, Email + Password, Google/GitHub OAuth) with Postgres Row Level Security.
- **Offline Support**: Includes `manifest.json` and a network-first Service Worker (`sw.js`) when served over HTTPS or `localhost`.

## Cloud Sync Setup (Free Supabase Tier)

1. Create a free project at [supabase.com](https://supabase.com).
2. Open **SQL Editor** in your Supabase Dashboard and run [supabase-setup.sql](supabase-setup.sql). This creates `public.dashboard_state` with Row Level Security (`(select auth.uid()) = user_id`) and grants access to `authenticated` users only.
3. In **Authentication → URL Configuration**, add your page URL (for example `https://n-jadon.github.io/Home.html` and `http://localhost:*/Home.html`) to **Redirect URLs**.
4. In **Authentication → Sign In / Providers**, enable the providers you want (**Email** is enabled by default for Magic Links & Passwords; optionally add **Google** or **GitHub**).
5. Copy your **Project URL** and **Publishable (or legacy `anon`) key** from **Project Settings → API Keys**:
   - Either paste them in the page under **Sign in → Connect Supabase** (or **Settings → Cloud sync**), **or**
   - Paste them into `DEFAULT_SUPABASE` in `Home.html` so every new browser/device already knows your project and just prompts you to sign in. *(Never use a `secret` or `service_role` key in client code.)*

## Privacy & Backups

- All settings, shortcuts, tasks, notes, and optional API keys are stored strictly in your browser's `localStorage` unless you sign in to Supabase.
- When syncing to Supabase, your **Claude API key** and **weather coordinates** stay local to each browser and are never uploaded.
- Use **Settings → Export backup** to save a JSON backup. Your Claude API key is excluded from exported backups by default unless explicitly checked.

## Keyboard Shortcuts

| Shortcut | Action |
| --- | --- |
| `Ctrl + K` / `Cmd + K` or `/` | Focus search bar |
| `Ctrl + J` / `Cmd + J` | Toggle Claude panel |
| `↑` `↓` `←` `→` | Navigate visible shortcut cards |
| `Enter` | Open focused shortcut or run web search |
| `Esc` | Clear search, or close open modal / calendar / panel |

## Project Structure

- `index.html` — Entry redirect to `Home.html`
- `Home.html` — Self-contained dashboard (HTML, CSS, and JavaScript)
- `supabase-setup.sql` — One-time Supabase Postgres table, grants, and RLS policies
- `manifest.json`, `sw.js`, `icon.svg` — PWA metadata, icon, and offline cache
