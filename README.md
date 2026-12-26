# New South Wales Staff Portal — preview

This is a browser-only prototype of the staff portal.

## Open it
Open `index.html` in a modern browser.

## Included in this preview
- First-account administrator setup
- Demo staff accounts and role labels
- Area creation/removal and per-account area access
- Page creation/editing with Markdown-style formatting
- Portal name and accent-colour settings
- Staff directory and area selector

## Important security limitation
This preview stores all data in the browser's local storage. It is not secure authentication, does not synchronize between users or devices, and does not enforce permissions on a server. Do not use it for real staff-sensitive information or real account passwords.

To publish a production portal with genuine multi-user accounts and protected areas, it needs a hosted backend (authentication, database, and server-side access rules) plus a hosting provider and domain configuration.


## Enhanced preview updates
- Refreshed responsive dashboard styling with a darker, polished NSW-inspired theme.
- Added hover, press, focus, page-entry and modal transitions, plus softer interface click sounds.
- Added Settings controls to mute interface sounds and enable reduced motion.
- Fixed first administrator account creation so its password is retained for later demo sign-in.

The sound is generated locally by the browser and does not require audio files. It only plays after a user interaction. The security limitations above still apply.


## Directory and login update
- Staff Directory now supports adding, editing, and removing staff member display names, Roblox usernames, and ranks.
- Sign-in includes remember-email and keep-me-signed-in options. Passwords are not stored by the remember-email option.
- This remains a browser-only prototype. Do not use real or confidential staff credentials; production authentication needs a secure backend.


Account registration: After the first administrator is created, users can choose Sign in or Create an account. Self-registered accounts receive Viewer access to General Staff by default; an administrator can change roles and area permissions in Settings. This is a local browser prototype only, not secure production authentication.


Account approval: The first account created in an empty portal is the administrator (Admin) and is approved immediately. Every later self-registration is saved as Pending and cannot sign in until an administrator approves it in Settings > Registered accounts. Approved new accounts receive Viewer access by default. This is still a browser-local prototype; approval and account data are not secure across devices and can be modified by someone with access to the browser storage. Use a server-side authentication/database system before production.


Fix note: Corrected email-format validation in the self-registration form so standard email addresses are accepted.


## Department roles and page controls
- Departments can each be configured with a required role in Settings.
- Accounts can hold multiple roles; users only see departments for which they have the configured role and department access.
- Editors and administrators can edit, delete, and reorder pages.
- These are browser-preview controls only; use server-side authentication and authorization before publishing confidential information.


## Added interface options
- Saved light/dark display mode in Settings.
- Administrator-only User creation requests panel in Settings.
- Administrators can right-click visible text to edit it; edits are saved in this browser.

## Saving (shared portal)
- Portal-wide data — pages, custom sidebar pages/headings, departments,
  roles, announcements, staff directory, appearance, admin settings and
  right-click text edits — saves to the Supabase `portal_state` row and is
  shared with everyone. Admins and Editors can write it.
- Accounts, approval status, roles and department access save to the
  Supabase `profiles` table.
- Personal settings (theme, sounds, text size, display name, last section,
  etc.) save per user on the device. Run
  `supabase-personal-settings.sql` once in Supabase to also save display
  name/preferences across devices.
- If a shared save cannot reach Supabase, it is kept as a pending save on
  the device and retried automatically next sign-in.
- Navigation and personal changes no longer trigger a shared save, so
  Viewers do not get save-failed errors.
- Current shared backend: Supabase project `fqgjzokwlekgevkbtihf`
  (NSWRP Staff Portal, Sydney). Fresh setup SQL is in
  `supabase-setup.sql`. The first registered account becomes Admin.

## Version 2 — rebuilt portal (27 Dec 2026)
Whole new advanced portal, same navy/gold colours and same areas
(General Staff, IA, Leadership, Quota). Accounts and the Supabase
project are unchanged; shared content was reset to fresh defaults.

- Motion on every click: ripples, press/hover effects, animated page,
  modal, toast, sidebar, top bar and settings transitions (respecting
  the personal Reduced motion setting).
- Top bar on every section with **Information** and **Discord bots**
  pages by default. Admins can create/edit/delete/reorder top bar
  pages in Settings > Top Bar Pages.
- Role/rank visibility: top bar pages, custom sidebar pages, content
  pages, announcement banner and messages can each be limited to
  selected roles. Admins always see everything.
- Settings reorganised with its own sidebar: Appearance & Colours,
  Top Bar Pages, Navigation, Departments & Roles, Accounts &
  Requests, Portal Controls, Announcements & Messages, Content &
  Directory, Advanced, My Experience.
- Colour editor: background, panels, sidebar, borders, text, muted,
  accent, danger, success, button text and input colours, with live
  preview, hex inputs, presets and reset. Saves for everyone.
- Richer editor blocks: headings, lists, callouts, warnings, success
  boxes, dividers and link buttons, with live preview and optional
  autosave.
- All previous settings kept, plus 25+ new ones including: portal
  subtitle, crest letters, welcome message, footer text, sidebar
  width, corner radius, global text size, background glow, card
  shadow, top bar height, sticky top bar, show/hide top bar,
  animation speed, compact mode by default, default landing page,
  login heading, login subtext, registration help text, maintenance
  message, session note, announcement colour, dismissible banner,
  quota target, staff action types editor, directory rank badges,
  directory search toggle, confirm staff removal, page editor
  autosave, sound volume and personal animation speed.

## Motion, colours & admin-only settings (27 Dec 2026)

- **Settings > Motion (Admin only, saves for everyone):** presets
  Smooth / Snappy / Bouncy / Fade / Slide / Zoom / Minimal / Off, page
  transition type + duration, click ripple on/off + size + opacity,
  hover lift, card hover, sidebar/top-bar entry, modal + toast styles,
  stagger + delay, glow pulse, crest float, mouse glow, smooth scroll,
  spinner style, and a Test Motion preview. Staff can override preset /
  ripple personally in My Settings; Reduced Motion overrides all.
- **Colours:** 8 one-click theme presets (Original Navy/Gold is the exact
  original palette), random harmonious theme, export/import theme JSON,
  sidebar + button gradient angles, and extra per-element colours (active
  nav, top bar, card hover, scrollbar, selection, links, badges, focus,
  glow, ripple). Personal accent + avatar colour in My Settings.
- **Admin-only settings:** normal staff (Viewer/Editor/IA/Leadership/Quota)
  do not see the Settings menu item, settings sections, or settings in
  search, and direct navigation is blocked. Settings > Settings Access
  (always Admin only) can delegate viewing individual sections to roles.
- **Extras:** Ctrl+K command palette/search, keyboard shortcuts
  (g then o/d/a/e/m), notifications centre, quota leaderboard, page
  templates, duplicate page, page snapshots/restore, and Admin-only
  portal backup export/restore in Settings > Advanced.

## Batch 2 extras
- Directory sorted by editable rank hierarchy, rank filter, staff profile
  cards with rank-change history and recent actions.
- Staff Actions search + type filter + CSV export.
- Scheduled announcement banner (show from / until), department banners
  per area, Overview widget toggles (stats/messages/pages), activity-log
  search, and a personal checklist on Overview (My Settings toggle).

## Batch 3 extras
- Style settings: portal font, background pattern, card style and button
  shape (Admin, shared) with personal font override.
- Help pop-up with shortcuts, favicon/meta, print-friendly stylesheet.

### Batch 4 — Sounds, more colours, mobile drawer, accessibility
- Sound editor (Settings > Motion, Admin-only, saves shared): sound packs
  Classic/Soft/Arcade/Radio/Chime/Silent, hover/success/error/navigation
  sound toggles, test-sound buttons. Staff override pack/volume in My Settings.
- Seasonal theme presets: Christmas, Halloween, Easter Pastel, Remembrance
  (Original Navy/Gold remains the exact default).
- Per-area accent colours (General Staff/IA/Leadership/Quota) and rank badge
  colours, editable in Appearance & Colours, saved for everyone.
- Mobile navigation drawer with overlay, skip-to-content link, ARIA roles,
  personal high-contrast toggle.

### Batch 5 — Resources pages
- New sidebar Resources section (each toggleable in Settings > Content):
  Training (admin modules, role visibility, personal progress %),
  Calendar (events/shifts, role visibility), Links & Documents library,
  FAQ builder, Requests (staff submit, Admin approves/rejects; stored on the
  requester's profile so non-editors can submit).
- Discord bot status cards on the Discord bots top-bar page, editable in
  Settings > Content & Directory. Request types editable there too.

### Batch 6 — Overview widgets, scheduling, changelog, tour
- Overview widget ordering (Settings > Content): stats, quota, upcoming
  events, training progress, messages, checklist, pages, activity.
- Message scheduling: show-from / hide-after per message.
- Activity log: filter by staff email + CSV export.
- What's New changelog page (admin editable) and a first-login onboarding
  tour (replayable in My Settings).

### Batch 7 — More colours & sounds
- Theme presets: NSW Blue, Fire Red, Outback, Neon Nights, Carbon Gold.
- Gradient background editor (second colour, angle, animated toggle),
  confetti-on-success and cursor-trail toggles (Admin, shared).
- Sound packs: Police radio, Nature, Retro. Sound pitch slider
  (Admin shared + personal override).

### Batch 8 — Polls, Roster, Favourites
- Polls page: Admin creates polls with role visibility; staff vote once
  (stored on their profile), live result bars for everyone.
- Roster page: shift planner with staff, date, section, times, notes and
  role visibility.
- Favourite pages: star button in the top bar, Favourites sidebar section,
  recent-page tracking.

### Batch 9 — Spotlight, pinned pages, contrast checker
- Staff Spotlight widget on Overview (Admin editable, widget-order aware).
- Pin/unpin content pages; pinned pages sort first with a 📌 badge.
- Colour contrast checker in Appearance & Colours (text/muted/button ratios).

### Batch 10 — Prepared locally, pending push approval (Lucas asleep)
- Theme presets: Sydney Harbour, Lavender Calm, Mint Fresh, Rose Gold.
- Sound packs: Dispatch, Bell. Personal quiet-hours mute (10pm–7am).
- Page tags (editor field, pills on Overview), staff directory notes
  field + CSV column, announcement templates.
- Batch 10 pushed live with the yellow mouse glow (below).

## Yellow mouse glow

- A soft yellow glow (`#ffcf3f` by default) smoothly follows the mouse
  around the whole screen — sign-in page and every portal section —
  with eased, lagged movement (requestAnimationFrame + transform,
  pointer-events: none, so it never blocks clicks).
- On by default for everyone. Admin controls in Settings > Motion:
  on/off, colour, size, intensity, follow speed and trail length;
  these save shared for everyone. Personal override in My Settings:
  on/off, colour and intensity. Reduced Motion or motion preset Off
  disables it. Hidden on touch-only devices.
