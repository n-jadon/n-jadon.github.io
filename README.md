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
- **Offline Support**: Includes `manifest.json` and a network-first Service Worker (`sw.js`) when served over HTTPS or `localhost`.

## Privacy & Backups

- All settings, shortcuts, tasks, notes, and optional API keys are stored strictly in your browser's `localStorage`.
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
- `manifest.json`, `sw.js`, `icon.svg` — PWA metadata, icon, and offline cache
