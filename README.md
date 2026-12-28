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

## Overnight prepared batches 11–14 — LOCAL ONLY, awaiting morning push approval

Built and tested locally while Lucas slept (27/12/2026). **Not pushed**:
GitHub pushes need Lucas's approval tap. Morning action: approve one push
of `index.html` + `README.md`, then verify live markers "Overnight effects",
"Aurora", "RSVP to upcoming events".

### Batch 11 — Colours, sounds, motion effects
- 6 new themes: Aurora, Coral Reef, Forest & Gold, Ice Blue, Grape Soda,
  Sandstone. 4 new sound packs: Sonar, Marimba, Laser, Whisper.
- 3 new motion presets: Float, Pop, Glide.
- Admin effects (Settings > Motion, shared): sparkles background, starfield,
  animated card borders, button shine, card tilt on hover. Personal
  off-switches in My Settings; Reduced Motion overrides all.

### Batch 12 — Dashboard, directory, editor blocks
- Overview hero: time-of-day greeting, live Melbourne clock/date, approved
  account + staff counts, quick actions, admin countdown widget
  (title/date in Settings > Motion).
- Directory tools: print, bulk CSV import (Admin/Editor), area counts,
  work-anniversary banner, card/list view toggle (personal).
- Advanced markdown blocks: `[img:URL]`, `| tables |`,
  `:::accordion Title … :::`, `[countdown:YYYY-MM-DD|Title]`,
  `[spotlight]`, `[discord]`, with insert buttons in the Page Editor.

### Batch 13 — Admin & personal
- Admin (Advanced, Admin-only): settings search, role permissions matrix,
  7-day activity heatmap, reset motion/colours/effects buttons.
- Training certificates for 100%-complete modules (printable), calendar
  month view, poll results CSV export, roster hours totals.
- Personal: favourite colour, colour-blind friendly accents, letter
  spacing, dyslexia-friendly font, notification sounds, hide greeting.

### Batch 14 — RSVP, swaps, summaries
- Calendar RSVP (Going / Can't go, counts, recurring label), roster shift
  swap requests, request status summary cards, What's New overnight entry.

### Testing (batches 11–14)
- `node --check` on extracted JS: passed. 152 inline handlers, zero missing.
- Headless harness: all pages × all 4 areas × roles
  Admin/Editor/Viewer/IA/Leadership/Quota; admin-only settings markup, nav
  and command-palette entries absent for non-admins, present for Admin;
  markdown blocks, greeting/clock, themes/sounds/motion presets, original
  navy/gold palette, areas and yellow mouse glow (`#ffcf3f`) verified.

## Batch A — LOCAL ONLY, awaiting morning push approval

Built and tested locally while Lucas slept (27/12/2026), on top of batches
11–14. **Not pushed**: GitHub pushes need Lucas's approval tap. Morning
action: approve one push of `index.html` + `README.md` (covers batches
11–14 and Batch A together), then verify live markers "Staff Tools",
"Batch A creative visuals", "Staff points leaderboard",
"Admin: award points & badges", "Callsign manager".
Pre-Batch-A backup: `~/workspace/website/backup-pre-batchA-index.html`
(outside the repo, not pushed).

### Creative visuals (Settings > Motion, Admin only, shared)
- Aurora animated background, particle network, click burst effect
  (sparks / stars / confetti / off), cursor trail style
  (glow / stars / hearts / badge / off), glassmorphism intensity slider
  (0–100%, live preview), neon glow mode, retro CRT mode
  (scanlines + RGB-split headings), blueprint mode (drafting grid).
- All eight save shared for everyone (`state.batchA`); every effect has a
  personal off-switch in My Settings ("Batch A effects — my
  off-switches"); Reduced Motion / motion preset Off / OS
  prefers-reduced-motion stops the animated effects (aurora drift,
  particles, bursts, trails). Yellow mouse glow unchanged.

### Gamification (shared)
- Staff points & auto levels (Probationary → Rookie → Reliable → Veteran
  → Elite → Legend → Commissioner's Own) stored on directory staff.
- Admin award/deduct points with reason + quick +10/+25/+50/+100 in
  Staff Tools; points history (`state.pointsHistory`, capped 200) shown
  on Overview, Staff Tools and each staff profile, and written to the
  activity log.
- Badges/achievements: 4 starter badges, Admin create/delete badges and
  award/remove them per staff member; shown in directory table,
  leaderboard, podium and profiles.
- Leaderboard podium (top 3, 🥇🥈🥉) + recent points activity on
  Overview (Admin can hide it in Settings > Motion); full leaderboard
  with level progress bars in Staff Tools.

### Staff Tools page (new sidebar page under Resources, all roles)
- Shift clock-in/out timer: personal (saved in own preferences, not
  shared), live elapsed timer, section + note, shift log with
  week/total hours, delete log entries.
- Quota calculator: target / completed / days left / shifts planned →
  remaining, % done, needed per day and per shift, pace status;
  updates live as you type.
- Callsign manager: assign unique callsigns (duplicate check,
  auto NSW-###) — Admin/Editor directory managers only; callsign column
  in the Staff Directory table, plus callsign field in the staff form,
  shown on profiles, podium and leaderboard.

### Testing (Batch A)
- `node --check` on extracted JS: passed. 171 inline handler functions,
  zero missing.
- Headless harness: 785 checks passed — all pages (incl. Staff Tools,
  top-bar pages) × all 4 areas × roles
  Admin/Editor/Viewer/IA/Leadership/Quota; every settings section
  rendered per role with admin-only markup (Batch A visuals card,
  Overnight effects, award card), Settings nav and command-palette
  entries absent for non-admins, present for Admin; functional tests
  for awarding points/badges (incl. non-admin blocked), badge
  create/remove/delete, callsign save/duplicate/auto, clock in/out +
  log, quota maths, levels, visual classes/layers, personal
  off-switches, Reduced Motion stopping particles, click-burst and
  cursor-trail listeners, original navy/gold palette, areas and yellow
  mouse glow (`#ffcf3f`) verified intact.

## Batch B — LOCAL ONLY, awaiting morning push approval

Built and tested locally while Lucas slept (27/12/2026), on top of batches
11–14 and Batch A. **Not pushed**: GitHub pushes need Lucas's approval tap.
Morning action: approve one push of `index.html` + `README.md` (covers
batches 11–14, Batch A and Batch B together), then verify live markers
"SOP Library", "I have read and understood", "Admin: SOP sign-off
dashboard", "Incident Reports", "Patrol Log & Vehicles",
"Training quizzes", "Quiz builder".
Pre-Batch-B backups (outside the repo, not pushed):
`~/workspace/website/backups/index-pre-batchB-20261226-140243.html` and
`README-pre-batchB-20261226-140243.md` in the same folder.

How saving works (same pattern as Requests): shared content (SOPs, news,
vehicles, visibility settings, quizzes) saves to the shared portal like
everything else. Per-user data (SOP acknowledgements, news read state,
quiz attempts/best scores) and staff submissions (incident reports,
patrol logs) save in each account's own profile preferences, because only
Admin/Editor accounts can write the shared portal row. Incident and
patrol lists combine every account's submissions; IA/Admin status
changes or deletions of someone else's report are stored as overrides in
the manager's preferences and merged (latest wins), so they work without
needing to edit another person's profile. As with the rest of the
portal, role visibility is enforced in the page/navigation; it is not a
separate database-level lock.

### SOP / Policy library (new sidebar page under Resources)
- Admin creates/edits/deletes SOPs: title, markdown body, area
  (All sections / General Staff / IA / Leadership / Quota), role
  visibility, version number. Editing with "Require
  re-acknowledgement" ticked bumps the version and staff must sign off
  again. Seeded with a starter "Code of Conduct" (v1).
- Staff see SOPs for their role, filter by area, and click
  "I have read and understood" — stored per user with the version and
  date. Overview shows a red reminder card while acknowledgements are
  outstanding.
- Admin sign-off dashboard on the same page: per SOP, acknowledged
  count, % complete with progress bar, who is still outstanding, and a
  per-person acknowledged/not-yet list with dates.

### News feed (new sidebar page + Overview widget)
- Admin posts: title, markdown body, pinned, role visibility, optional
  expiry date (expired posts hide from staff, Admin still sees them
  marked Expired). Seeded with a pinned welcome post.
- News page + "Latest news" Overview widget (top 3, pinned first) with
  unread count; per-user read/unread, Mark read and Mark all read.

### Incident Reports (new sidebar page, IA-restricted by default)
- Only IA and Admin see the page/nav/search entry by default; Admin can
  change the visible roles on the page itself ("Admin: who can see
  incident reports").
- Submit report: type (Misconduct, Use of force, Vehicle incident,
  Safety issue, Complaint, Property damage, Other), location,
  description, involved staff. List with status filter and counts;
  status open / reviewing / closed, changeable by Admin or IA
  (attributed); delete own report (Admin/IA can delete any);
  Export CSV of all reports.

### Patrol Log & Vehicles (new sidebar page)
- Log patrols: unit/vehicle (with register suggestions), area,
  start/end date-time (end must be after start), notes; combined list
  with durations and totals; delete your own entries (Admin any).
- Vehicle/unit register: name, linked callsign (suggestions from staff
  callsigns), status available / in use / maintenance, notes. Admin
  adds/edits/deletes and changes status; all staff can view by default,
  and Admin can restrict viewing to ticked roles on the page.
  Seeded with two example vehicles.

### Training quizzes (on the Training page)
- Admin quiz builder per training module: pass mark %, multiple-choice
  questions (options one per line, pick the correct answer),
  add/remove questions; validation requires question text and at least
  two options.
- Staff take/retake quizzes in a modal, auto-scored with per-question
  feedback; attempts, best score, last score and passed state save per
  user and show on the Training page.
- Admin completion summary: per module, attempted/passed counts,
  average best score, and each staff member's best score and attempts.

### Admin switches
- Settings > Content & Directory gains a "Batch B pages (Admin only)"
  card: show/hide SOP Library, News, Overview news widget, Incident
  Reports and Patrol Log pages for everyone.

### Testing (Batch B)
- `node --check` on extracted JS: passed. 208 inline handler functions
  referenced, zero missing.
- Headless harness: 694 checks passed — all 19 pages × all 4 areas ×
  roles Admin/Editor/Viewer/IA/Leadership/Quota, every settings section
  per role, full `render()` (sidebar/topbar) per role on the new pages;
  admin-only markup (SOP dashboard/create, news create, vehicle add,
  patrol/incident visibility cards, quiz builder, Batch B settings
  card) absent for non-admins and present for Admin; Incident Reports
  nav/search/page absent for Viewer/Editor/Leadership/Quota and present
  for IA/Admin; functional tests for SOP create/visibility/
  acknowledge/version-bump re-acknowledgement/dashboard %,
  news publish/pin/expiry/role visibility/read+mark-all/Overview
  widget, incident submit/status change by Admin and IA on another
  user's report/CSV/visibility widening/delete, patrol log duration/
  invalid times/vehicle CRUD+status/visibility toggle/delete, quiz
  builder/save validation/scoring at and below pass mark/attempts+best/
  admin summary, non-admin blocks on every admin action, and the
  original navy/gold palette, four areas, yellow mouse glow (`#ffcf3f`)
  and reduced-motion support verified intact.

## Batch C — LOCAL ONLY, awaiting morning push approval

Built and tested locally while Lucas slept (27/12/2026), on top of batches
11–14, Batch A and Batch B. **Not pushed**: GitHub pushes need Lucas's
approval tap. Morning action: approve one push of `index.html` +
`README.md` (covers batches 11–14, A, B and C together), then verify live
markers "My profile & status", "Org chart", "Bulk role assign",
"Data health check", "Settings presets", "Scheduled maintenance window".
Pre-Batch-C backups (outside the repo, not pushed):
`~/workspace/website/backups/index-pre-batchC-20261226-140557.html` and
`README-pre-batchC-20261226-140557.md` in the same folder.

How saving works: personal data (profile banner/emoji/title, status
message, availability, pinned notes, to-dos, dashboard layout, search
history, touch/focus/reading preferences) saves in each account's own
profile preferences — so availability/status shows to other staff in the
directory status board, org chart, contact cards and your sidebar.
Shared admin data (inactive threshold, settings presets, scheduled
maintenance window) saves in the shared portal state for everyone.
Admin cards and actions are Admin-only and blocked for other roles;
role visibility of pages/search results is unchanged.

### Personal (My Settings + Overview)
- Profile banner colour + emoji, title field, status message and
  availability (Available / Busy / On patrol / Off duty), shown on your
  Overview banner, in the directory (status board, org chart, contact
  cards, staff profile) and in your sidebar.
- Pinned personal notes (pin/unpin, pinned stay on top) and a to-do
  list with due dates — overdue items highlight red with a count —
  managed in My Settings and shown on Overview when they have items.
- Dashboard layout choice: Standard / Compact / Wide (personal).

### Directory
- View switcher: List / Org chart (tree grouped by the editable rank
  hierarchy) / Contact cards (rank, callsign, Roblox, area, title,
  status). The existing card/list toggle still works underneath.
- Export vCards (.vcf download) for the whole directory or one person
  from their contact card / profile.
- Inactive flag: staff with no staff action, points change or rank
  change within the threshold (Admin setting in Settings > Content &
  Directory, default 30 days) get a red "Inactive" pill and are listed
  in a summary at the top of the directory.

### Admin (Admin only)
- Bulk role assign (Settings > Accounts & Requests): tick accounts,
  pick a role, add/remove it for all at once. Removing Admin from
  yourself or from every Admin is blocked.
- Data health check (Settings > Advanced): duplicate staff (name or
  Roblox), missing ranks, missing callsigns, pending accounts, empty
  pages, expired news and expired announcements/messages, each with
  counts, names and a Fix link to the right place.
- Settings presets (Settings > Advanced): save/load/delete named
  snapshots of the whole shared configuration (max 12, stored in shared
  state; accounts never included, presets kept across a load).
- Scheduled maintenance window (Settings > Portal Controls): start,
  end and message; an auto banner shows before and during the window.
  Staff keep access — the existing Maintenance mode still locks it.

### Search (Ctrl K)
- Filter chips by type (All / Pages / Staff / Settings / Sections /
  Tools) with counts, highlighted matches, staff/news/SOP results
  (role visibility respected; settings results stay Admin/delegated
  only), recent searches and saved searches (personal, deletable).

### Mobile & accessibility
- Bottom navigation bar on mobile (Home, Directory, Search,
  My Settings, Menu) with safe-area padding.
- Larger touch targets toggle (personal, 48px minimum).
- Focus mode hides sidebar/top bar with a floating exit button.
- Reading mode + Read page aloud / Stop reading (speechSynthesis)
  toolbar on content pages (pages, top-bar pages, News, SOP Library,
  Changelog, FAQ, Training); also in My Settings.

### Testing (Batch C)
- `node --check` on extracted JS: passed. 230 inline handler functions
  referenced, zero missing.
- Headless harness: 750 checks passed — 22 pages × all 4 areas × roles
  Admin/Editor/Viewer/IA/Leadership/Quota (528 views), full `render()`
  per role (bottom nav, sidebar status, maintenance banner), every
  settings section per role; admin-only markup (bulk roles, data
  health, presets, maintenance, inactive threshold) absent for
  non-admins and present for Admin, and every admin action blocked for
  non-admins; functional tests for profile/status save + directory/
  sidebar display, notes pin/delete, to-do overdue highlight, dashboard
  layout classes, org chart order, contact cards, vCard content/export,
  inactive threshold, bulk add/remove role (incl. self-Admin block),
  all seven health checks with fix links, preset save/load/delete
  (accounts + presets preserved, shared payload verified), maintenance
  active/upcoming/invalid/clear, search filters/highlight/recent/saved,
  bottom nav, large touch, focus/reading modes and text-to-speech
  start/stop; original navy/gold palette, four areas, yellow mouse
  glow (`#ffcf3f`) and reduced-motion support verified intact.

## Batch D — LOCAL ONLY, awaiting morning push approval

Prepared locally on top of Batches 11–14 + A + B + C. **Not pushed**:
GitHub pushes need Lucas's approval tap. In the morning, push everything
local (Batches 11–14, A, B, C and D together), then verify live markers
"Meetings", "Forms", "Gallery", "Promotion Eligibility",
"Ambient background", "Melbourne weather" and "Batch D update".

Pre-Batch-D backups (outside the repo, not pushed):
`~/workspace/website/backups/index-pre-batchD-20261226-140808.html` and
`README-pre-batchD-20261226-140808.md`.

Shared data (meetings, form definitions, gallery, server/Discord/weather
cards, promotion criteria, widget sizes) saves in the shared portal
state like everything else. Form responses are stored in each
submitter's profile preferences (like poll votes) so non-admin
submissions persist; admins see them aggregated across accounts.
Sound choices and personal widget show/hide/size are per-account
preferences. Navy/gold palette, the four areas (General Staff / IA /
Leadership / Quota), yellow mouse glow, admin-only controls, role
visibility, shared/personal saving and reduced motion are preserved.

### Sound expansion (My Settings, personal)
- Ambient background toggle with generated WebAudio styles — warm pads,
  rain, police-radio static — plus its own volume slider. Starts on
  toggle/click (browser autoplay rules), stops when turned off.
- Typing sounds toggle: soft clicks while typing in the editor and
  other text boxes.
- Success fanfare toggle: a short fanfare replaces the normal success
  sound. Test button included.
- Different notification chimes for news, requests, polls and
  announcements, each with its own on/off switch and test button;
  chimes play when a new item of that type is posted.
- All of it respects the interface-sounds switch, sound volume and
  quiet hours. No audio files — everything is generated.

### Meeting tools (new Meetings page)
- Create/edit meetings (Admin/Editor): title, date/time, agenda items,
  attendees ticked from the staff directory (plus extra names),
  decisions and actions, role visibility.
- Minutes templates: Standard, Leadership, IA review and Training
  debrief fill the agenda for you.
- Search meetings; view formatted minutes; export minutes as a text
  file or print them. Admin-only delete.

### Form builder (new Forms page)
- Admin builds custom forms: title, description, fields defined one per
  line (`Label | text/select/checkbox/textarea | options | required`),
  role visibility and open/closed.
- Staff fill in and submit forms they can see; required fields are
  validated; "You submitted" badge on forms you've completed.
- Admin views all responses per form, deletes individual responses,
  and exports responses to CSV. Deleting a form removes its responses.

### Gallery (new Gallery page)
- Admin adds image URLs with captions, albums and role visibility
  (http/https URLs only). Album filter chips, lazy-loaded grid,
  lightbox with Prev/Next and counter.
- Optional Overview widget showing the latest four visible photos
  (Admin toggle in Settings > Content & Directory, personal hide in
  My Settings).

### Dashboard extras (Overview)
- Server status cards (Admin editable name, status, player count,
  note; add/edit/delete in Settings > Content & Directory).
- Discord card: manual member count and invite link.
- Melbourne weather card: manual temperature/condition/note, clearly
  labelled "Set manually by admins — not a live forecast", with an
  editable placeholder until an admin sets it.
- Widget size options (compact/standard/wide) for the dashboard and
  gallery widgets — Admin sets the portal default, each person can
  override size and hide either widget in My Settings.

### Promotion eligibility checker (new Promotions page)
- Admin sets criteria: minimum points, minimum training %, minimum
  quota %, and whether all SOP acknowledgements are required.
- Every directory member is checked: points from the directory,
  training % and SOP sign-off from their linked portal account
  (matched by display name/Roblox username), quota % from their
  Quota-area staff actions against the quota target.
- Each person shows Eligible / Not yet eligible with a ✓/✗ reason per
  criterion (including "no linked account — cannot verify"). Search,
  eligible-only filter, Admin CSV export.

### Admin controls
- Settings > Content & Directory gains a "Dashboard cards & Batch D
  pages (Admin only)" card: page toggles (Meetings/Forms/Gallery/
  Promotions), Overview widget toggles, widget sizes, server cards,
  Discord and weather values.
- Ctrl K search gains Meetings, Forms, Gallery and Promotion
  Eligibility. What's New gains a Batch D card.

### Testing (Batch D)
- `node --check` on extracted JS: passed. 252 inline handler functions
  referenced, zero missing.
- Headless harness: 214 checks passed — 14 pages × all 4 areas ×
  Admin/Viewer/IA roles, full `render()` per role (nav includes the
  new pages), admin-only markup absent for non-admins and present for
  Admin, and admin actions blocked for non-admins (meeting create,
  form save, widget size, promotion criteria); functional tests for
  meeting create with directory attendees + template + minutes text,
  form build/submit (incl. required-field validation) + aggregated
  responses + CSV content, gallery add/bad-URL rejection/lightbox/
  role visibility/Overview widget, dashboard card save + widget size
  + personal hide, server card add, promotion eligibility pass/fail
  with reasons and criteria flipping the result, sound settings
  markup/chime types/safe no-AudioContext behaviour; original
  navy/gold palette, four areas, yellow mouse glow (`#ffcf3f`) and
  reduced-motion support verified intact.

## Batch E — LOCAL ONLY, awaiting morning push approval

Prepared locally on top of Batches 11–14 + A + B + C + D. **Not pushed**:
GitHub pushes need Lucas's approval tap. In the morning, push everything
local (Batches 11–14, A, B, C, D and E together), then verify live markers
"Awards Ceremony", "Surveys", "Knowledge Base", "Quick links",
"Emergency contacts", "Document versions" and "Batch E update".

Pre-Batch-E backups (outside the repo, not pushed):
`~/workspace/website/backups/index-pre-batchE-20261226-141052.html` and
`README-pre-batchE-20261226-141052.md`.

Shared data (spotlight/awards, survey definitions, KB articles, quick
links, emergency contacts, page versions) saves in the shared portal
state like everything else. Personal data (streak, achievements, survey
answers, KB votes, editor drafts, hide toggles) lives in each account's
preferences, like poll votes and form responses. Navy/gold palette, the
four areas (General Staff / IA / Leadership / Quota), yellow mouse glow,
admin-only controls, role visibility, shared/personal saving and reduced
motion are preserved (confetti is disabled under Reduced Motion).

### Awards ceremony / spotlight rotation (new Awards page + Overview)
- Admin picks the spotlight staff of the week from the directory (or a
  typed name), with award title, week-of date, celebration message and
  an optional celebration banner shown on Overview and Awards.
- "Rotate spotlight" moves to the next staff member alphabetically and
  adds the outgoing winner to the past-winners honour roll.
- Confetti cannon button (two-sided burst + fanfare) on Overview and
  Awards; respects Reduced Motion.
- Birthdays and work anniversaries: optional birthday and joined-date
  fields added to the staff directory form. Today's celebrations show
  on Overview/Awards with a Celebrate button; upcoming ones (14 days)
  are listed on Awards.

### Streaks & auto achievements (Overview + My Settings)
- Personal login/activity streak: current streak, best streak and
  active days, updated once per day when you visit.
- Auto badges with toast + confetti on unlock: First Steps (first
  action), Getting Busy (10 actions), Quota Crusher (quota target hit),
  Fully Trained (all training complete), By the Book (all SOPs
  acknowledged), On a Roll (3-day streak), Week Warrior (7-day streak).
  Checked automatically after logging actions, training ticks and SOP
  acknowledgements, and on page loads.

### Document versions & draft recovery (Page Editor)
- Every page save automatically snapshots the previous version (last 25
  kept, shared). Version history per page with restore (current version
  is snapshotted first, so nothing is lost) and a diff summary: word
  counts, word-count change, line counts, and added/removed words.
- Manual "Snapshot now" from the editor and version history.
- Autosave draft recovery: typing in the page editor autosaves a
  personal draft; reopening the page offers Restore/Discard, and drafts
  are listed under "Document versions & drafts" in the Page Editor.

### Survey builder (new Surveys page, distinct from Polls)
- Admin builds multi-question surveys: single choice, multi choice,
  free text and 1–5 star rating questions, role visibility, open/closed,
  and whether staff can see results. (Polls remain the one-question
  quick vote.)
- Anonymous toggle: names/emails are hidden in results and CSV exports
  (answers are stored in the submitter's profile like poll votes, but
  never displayed or exported with identity when anonymous).
- Results with bar charts per option, rating average + distribution,
  written answers list, response counts, and Admin CSV export.
  Staff can update their answers; "You responded" badge shown.

### Knowledge base (new Knowledge Base page)
- Searchable help articles with category filter chips and role
  visibility; three starter articles seeded (Getting Started, Requests,
  Discord).
- Admin CRUD (title, category, markdown body, visibility).
- "Was this helpful?" 👍/👎 votes per person (toggleable), with counts
  aggregated across accounts.

### Quick links & emergency contacts (Overview)
- Quick links bar on Overview: admin-editable label/URL/icon with
  per-link role visibility and reordering (Settings > Content &
  Directory). Only http(s) URLs accepted.
- Emergency contacts card on Overview: admin-editable name/role/
  contact/note with per-contact role visibility.
- Admin page toggles for Awards/Surveys/Knowledge Base/quick links/
  emergency contacts in Settings > Content & Directory; personal hide
  toggles in My Settings. Ctrl K search gains Awards, Surveys,
  Knowledge Base, streak and KB articles. What's New gains a Batch E
  card.

### Testing (Batch E)
- `node --check` on extracted JS: passed. 278 inline handler functions
  referenced, zero missing.
- Headless harness: 375 checks passed — 23 pages × all 4 areas ×
  Admin/Viewer/IA roles, full `render()` per role (nav includes Awards
  and Knowledge Base; Overview shows quick links, emergency contacts,
  streak and birthday celebration), admin-only markup absent for
  non-admins and present for Admin, and admin actions blocked for
  non-admins (survey/KB/quick-link/emergency save, spotlight rotation,
  deletes, version snapshot); functional tests for spotlight
  save/rotation/honour roll, birthday+anniversary detection, confetti
  cannon and its Reduced Motion block, streak increment and all seven
  achievement unlocks (incl. no re-award), version snapshot-on-save,
  diff word counts, manual snapshot, restore with pre-restore snapshot,
  draft autosave/restore/discard, survey build/take/validation,
  anonymous identity stripping in stats/results/CSV, results bars and
  rating average, survey role visibility, KB create/search/category
  filter/edit/helpful-vote toggle and cross-account aggregation, quick
  link and emergency contact save, bad-URL rejection, and per-item role
  visibility for Viewer vs IA; original navy/gold palette, four areas,
  yellow mouse glow (`#ffcf3f`) and reduced-motion support verified
  intact.

### Batch F — Swaps/availability, mentoring, equipment, leave, reviews, idea box (local, pending push approval)
- Shift Swaps page: swap board (post from your rostered shifts, claim,
  admin approve/reject — approved swaps update the roster), personal
  availability calendar (click a day: available/unavailable), and
  Admin-only roster coverage warnings for understaffed days
  (minimum rostered + days-ahead settings, also shown on Roster).
- Mentoring page: Admin assigns mentor/buddy pairings with a progress
  checklist; mentor/mentee tick progress and add notes; staff only
  see their own pairing (matched by display name or account email).
- Equipment page: Admin uniform/equipment register (category, serial,
  condition, issued/due dates), overdue highlighting and mark-returned
  tracking; staff see only items issued to them.
- Leave page: staff submit leave/absence dates + reason, Admin
  approves/rejects with an optional note, approved-leave calendar
  overlay list (also on Calendar; reasons stay private).
- Performance Reviews page: Admin creates reviews (Professionalism,
  Communication, Teamwork, Reliability, Knowledge ratings, comments,
  goals) with per-staff history; staff see only their own reviews.
- Idea Box page: submit ideas (anonymous option), upvote, Admin sets
  status new/reviewing/planned/done/rejected.
- Staff submissions save on their own account (like Requests/Polls);
  admin decisions and the mentoring/equipment/review registers save
  shared for everyone. Each page can be hidden in
  Settings > Content & Directory (Admin only).
## Batch G — LOCAL ONLY, awaiting morning push approval

Prepared locally on top of Batches 11–14 + A + B + C + D + E + F.
**Not pushed**: GitHub pushes need Lucas's approval tap. In the morning,
push everything local (Batches 11–14, A, B, C, D, E, F and G together),
then verify live markers "Radio Codes", "Penal Codes", "Warrant & BOLO",
"Evidence Locker", "Court Dates", "Training Scenarios" and
"Batch G update".

Pre-Batch-G backups (outside the repo, not pushed):
`~/workspace/website/backups/index-pre-batchG-20261226-141603.html` and
`README-pre-batchG-20261226-141603.md`.

How saving works: radio codes, offences and training scenarios are
Admin-edited and save in the shared portal state for everyone. Warrant /
BOLO notices, evidence items and court dates are managed by Admin or IA:
Admin-created records save shared, while IA-created records save in the
creator's own profile preferences and are aggregated across accounts
(only Admin/Editor can write the shared portal row), and IA/Admin edits
or deletions of records they do not own are stored as overrides in the
manager's preferences and merged latest-wins — the same pattern as
Batch B incident reports. Personal data (BOLO acknowledgements, fines
calculator selections, court reminders, scenario completions and
personal debrief notes, evidence custody entries) lives in each
account's preferences and is aggregated for managers. Every record has
role visibility (none ticked = everyone; Admins see everything). Navy/
gold palette, the four areas (General Staff / IA / Leadership / Quota),
yellow mouse glow, admin-only controls, shared/personal saving and
reduced motion are preserved.

### Radio Codes (new sidebar page)
- Seeded reference: full phonetic alphabet (A–Z, 0–9), common 10-codes
  and status codes, grouped by category.
- Search by code/meaning, category filter, and a 📋 Copy button on every
  card (copies "code — meaning").
- Admin add/edit/delete with category, notes and role visibility.

### Penal Codes & Fines Calculator (new sidebar page)
- Admin-editable offences list (name, code/section, category, fine $,
  demerit points, notes, role visibility), seeded with 12 traffic /
  public-order / property offences. Amounts are portal settings for
  roleplay, labelled as not legal advice.
- Select an offence to see its fine/demerits, add it (with quantity) to
  the calculator, adjust quantities, and see the total fine + demerit
  points. Copy-summary and clear buttons; the calculator saves to your
  account. Search + category filter on the offences grid.

### Warrant / BOLO Board (new sidebar page)
- Admin/IA create notices: person, reason, priority
  (Low/Medium/High/Critical), expiry date, status, last seen and role
  visibility. Sorted by priority then expiry.
- Staff see active notices for their roles (expired/cleared hide from
  staff; Admin/IA can filter Active/All/Expired/Cleared) and tap
  "Acknowledge seen"; Admin/IA see how many staff acknowledged and who.
- Mark cleared, edit/delete and CSV export for Admin/IA. Seeded with
  one clearly-labelled example notice.

### Evidence Locker Register (new sidebar page)
- Register items with case reference, stored by, location, status
  (Stored / Checked out / In transit / Released / Destroyed), notes and
  role visibility. Search + status filter with counts.
- Chain-of-custody timeline per item: initial entry on registration,
  Admin/IA add custody notes (with optional location update) and change
  status inline. Admin/IA manage; CSV export. Seeded with one example.

### Court Dates Tracker (new sidebar page)
- Cases with reference, date/time, location, involved staff, status
  (Scheduled/Adjourned/Completed/Cancelled), notes and role visibility.
  Admin/IA manage; CSV export. Seeded with one example.
- "Reminders — upcoming court dates" list (next 30 days, soonest first,
  Today/Tomorrow/in-N-days labels, overdue cases flagged) plus a
  personal 🔔 Remind me toggle per date. Upcoming dates also appear on
  the Calendar page and Overview card.

### Training Scenarios Library (new sidebar page)
- Scenario cards with difficulty (Beginner–Expert filter), participants,
  duration, location, description/objectives and debrief notes; three
  seeded scenarios. Admin add/edit/delete with role visibility.
- Completion tracking: staff mark scenarios completed (personal
  progress bar), add their own debrief note, and Admins see completion
  counts and who completed each scenario. Linked from the Training page.

### Admin switches & integration
- Settings > Content & Directory gains a "Radio, penal codes, BOLO,
  evidence, court & scenarios (Admin only)" card with a show/hide toggle
  per page, record counts and quick links.
- Overview summary card (active/unseen BOLO, upcoming court dates,
  calculator total, evidence count, scenario completion; personal hide
  in My Settings), Ctrl K search entries for all six pages plus active
  BOLO notices, upcoming court dates and scenarios, and a Batch G
  What's New card.

### Testing (Batch G)
- `node --check` on extracted JS: passed. 352 inline handler functions
  referenced, zero missing (36 of them Batch G).
- Headless harness: 1,174 checks passed — 38 pages × all 4 areas ×
  roles Admin/Editor/Viewer/IA/Leadership/Quota, full `render()` per
  role on the six new pages + Overview, admin-only markup (radio/
  offence/scenario create, Batch G settings card) absent for non-admins
  and present for Admin, BOLO/evidence/court create markup present only
  for Admin/IA; functional tests for radio CRUD/search/category filter/
  copy/IA-only visibility, offence CRUD/search/role visibility and
  calculator add/quantity/totals/copy-summary/clear, IA BOLO creation
  in creator preferences vs Admin shared saving, acknowledgement
  tracking, IA override edit of a shared notice, expired/cleared
  hiding, evidence registration/custody chain/status/location, court
  upcoming/overdue reminders and personal reminder toggle, scenario
  completion/debrief notes/admin completion summary, every restricted
  action blocked for Editor/Viewer/Leadership/Quota (and radio/penal/
  scenario editing blocked for IA), page toggles hiding nav/search/
  page, shared-payload contents, XSS escaping, and the original
  navy/gold palette, four areas, yellow mouse glow (`#ffcf3f`) and
  reduced-motion support verified intact.

## Batch H — LOCAL ONLY, awaiting morning push approval

Dispatch/jobs, stations, ranks, commendations/warnings, community
events planner and statistics. Navy/gold palette, the four areas
(General Staff, IA, Leadership, Quota), yellow mouse glow, admin-only
settings, role visibility, shared saving and reduced-motion support are
preserved. **Not pushed — local only.**

Saving model: station locations and rank-guide entries are Admin-edited
shared portal state. Dispatch jobs, commendation/warning records and
event tasks use the aggregated pattern from Batches B/G: Admin-created
records save in shared state, other creators (any staff member for
jobs, Leadership for records, Admin/Editor/Leadership for event tasks)
save in their own profile preferences and are aggregated across
accounts, because only Admin/Editor can write the shared portal row.
Claim/complete/edit/delete of a record you do not own is stored as a
latest-wins override in your preferences. Event/task volunteer
sign-ups and record acknowledgements live in each account's
preferences. Role visibility (none ticked = everyone) applies to jobs,
locations, ranks and event tasks; commendations/warnings are private —
only Admin/Leadership and the named staff member can see a record.

### Dispatch Board (new sidebar page)
- Live jobs board with stat cards (open/claimed/in progress/completed,
  click to filter), search, status/priority/type filters and a
  "My jobs only" toggle; refresh button.
- Create jobs (title, type, location with station suggestions,
  priority, assigned unit/staff, status, notes, role visibility) —
  any staff member can create; creator/Leadership/Admin edit, cancel
  or delete.
- Claim, start/en route, complete and release-claim actions with
  permission checks (claimed/assigned staff, creator, Leadership or
  Admin), priority colour coding, per-job history log and a
  completed/cancelled History section. Seeded with two example jobs.

### Station Directory (new sidebar page)
- Locations with type, address, notes, role visibility and an
  "Open map" link (admin-supplied https link, or a map search for the
  address when blank; non-https links are rejected).
- Search and type filter. Admin-only add/edit/delete. Seeded with
  Central Station, Training Ground and Community Hall examples.

### Uniform & Rank Guide (new sidebar page)
- Rank cards seeded from the portal rank order: insignia emoji in a
  badge-coloured tile, badge colour pill, description, uniform/
  insignia notes, promotion requirements and staff count per rank.
- Search; Admin-only add/edit/delete with duplicate-name protection
  and role visibility. Directory ranks are not changed by guide edits.

### Commendations & Warnings (new sidebar page)
- Admin/Leadership issue commendations or warnings to a staff member
  (title/reason, details; warnings take an expiry date, default
  90 days, blank = never expires).
- Staff see only their own records (matched by display name/directory
  name), with totals, active/expired warning pills and an
  "acknowledge I have seen this" button. Leadership/Admin see all
  records, totals by staff member, acknowledgement counts, search and
  type/status filters, and can edit/delete.

### Community Events Planner (new sidebar page)
- Builds on Calendar events and the existing RSVP system: RSVP
  going/can't-go buttons with going counts, volunteer sign-up with an
  optional role (and withdraw), and a per-event task checklist with
  progress bar.
- Admin/Editor/Leadership add tasks (due date, volunteers needed,
  notes, role visibility); any staff member can volunteer for a task,
  and volunteers/creators/managers can tick tasks off. Upcoming/all
  filter and search; linked from the Calendar page.

### Statistics (new sidebar page)
- CSS bar-chart dashboard: staff by area, staff by rank, staff
  actions by type and by month (last six months), training completion
  per module (accounts finished + item completion), quota progress
  (total and top staff vs the quota target), points distribution
  ranges and dispatch jobs by status, plus summary stat cards.
- Admin controls visibility: show/hide toggle plus a role picker
  (none ticked = everyone) in Settings > Content & Directory; the
  nav entry, Ctrl K entry and page itself respect it.

### Admin switches & integration
- Settings > Content & Directory gains a "Dispatch, stations, ranks,
  register, events & statistics (Admin only)" card with a show/hide
  toggle per page, the Statistics role picker, record counts and
  quick links.
- Overview summary card (open/my jobs, locations, own commendations
  and active warnings, upcoming events/volunteering, statistics;
  personal hide in My Settings), Ctrl K entries for all six pages
  plus open jobs and locations, a My Settings summary card, a
  Calendar planner link and a Batch H What's New card.

### Testing (Batch H)
- `node --check` on extracted JS: passed. 373 inline handler
  functions referenced, zero missing (29 of them Batch H).
- Headless harness: 1,226 checks passed — 44 pages × all 4 areas ×
  roles Admin/Editor/Viewer/IA/Leadership/Quota, full `render()` per
  role on the six new pages, admin-only markup (location/rank create,
  Batch H settings card) absent for non-admins and present for Admin,
  record-issuing markup only for Admin/Leadership; functional tests
  for viewer job creation in creator preferences, Leadership
  claim/start/complete via overrides, claim/release/cancel/delete
  permissions, job filters and history, location CRUD/search/map-link
  validation, rank CRUD/duplicate protection/search, Leadership
  commendation/warning issuing with privacy (staff see only their
  own, Editor sees none), expiry, acknowledgement and totals,
  event-task creation permissions, volunteer sign-up/withdraw, RSVP
  counts and task tick-off, Statistics role visibility (nav, search
  and page) and chart contents, every page toggle hiding nav/page,
  shared-payload contents, XSS escaping, and the original navy/gold
  palette, four areas, yellow mouse glow (`#ffcf3f`) and
  reduced-motion support verified intact.

## Batch I — LOCAL ONLY, awaiting morning push approval

Seven new sidebar pages (Resources group). Saving follows the established
pattern: Admin-created briefings/handovers/vehicle checks/key issues/
shout-outs save in shared portal state, other creators (Leadership for
briefings, any staff member for the rest) save in their own profile
preferences and records are aggregated across accounts, with latest-wins
overrides for edits/returns/resolutions of records you do not own. Budget
entries and wellbeing resources are Admin-edited shared state. Briefing
acknowledgements, handover read marks, shout-out reactions and wellbeing
check-ins are personal preference data, aggregated for display (check-ins
are never shown to anyone else). Role visibility (none ticked = everyone)
applies to briefings, handovers, budget entries and wellbeing resources.

### Briefing Board (new sidebar page)
- Shift briefings with date, area/section (or All areas), priorities,
  hazards & safety notes and other notes. Admin/Leadership create, edit
  and delete; everyone else can only read and acknowledge.
- "I have read this briefing" acknowledgement (undoable) with an
  acknowledged count and names; unacknowledged current briefings are
  counted in the heading, Overview card and My Settings.
- Search, area filter and Upcoming/Today/Past/All filter. Seeded with
  one example briefing.

### Handover Notes (new sidebar page)
- End-of-shift handover form: title, date, area, shift, what happened,
  follow-ups for the next shift and an urgent flag (red highlight,
  sorted first).
- Any staff member can leave a handover; author/Leadership/Admin can
  edit or delete. Mark-as-read (undoable) with reader count/names,
  Unread/Read/All filter, area filter and search. Seeded with one
  example handover.

### Vehicle Checks (new sidebar page)
- Daily inspection checklist per vehicle (pick a registered vehicle
  from the Patrol Log register or type one): date, odometer, fuel,
  roadworthy yes/no and Pass/Fail/N/A for tyres, lights, brakes,
  fluids, body, interior, emergency kit and radio/equipment, plus
  defect and notes fields.
- Any failed item, defect text or "not roadworthy" raises an open
  defect. Stat cards (checked today / not checked today / open
  defects), a "still to check today" list with one-click check
  buttons, and All/Today/Defects/Mine filters plus search.
- Admin/Leadership get an open-defects view at the top and can mark
  defects resolved with a note; regular staff do not see that section
  and cannot resolve defects.

### Keys & Access Register (new sidebar page)
- Record keys/access cards/fobs issued: item, holder (staff datalist),
  access type, issued date, optional due-return date and notes.
- Issued/overdue/returned pills (overdue derived from the due date),
  stat cards, Issued/Overdue/Returned/Mine/All filters and search.
- Holder, issuer, Leadership or Admin can mark a key returned;
  issuer/Leadership/Admin can edit, delete or re-issue.

### Budget & Fund Tracker (new sidebar page)
- Admin-only income/expense entries (description, amount, category,
  date, notes, per-entry role visibility) with CSV export; invalid
  (zero/negative) amounts are rejected.
- Current balance, total income and total expenses stat cards, plus
  income-by-category and expenses-by-category CSS bar charts.
- Search and type/category filters. Admin controls who can see the
  page with a role picker in Settings (none ticked = everyone); the
  nav entry, Ctrl K entry and page itself respect it.

### Shout-Outs Wall (new sidebar page)
- Positive messages to a staff member/team with a category; any staff
  member can post, author/Leadership/Admin can delete.
- Emoji reactions (👏 ❤️ ⭐ 🎉 👍) with aggregated counts; one reaction
  per person per shout-out, tap again to remove. Search. Seeded with
  one example shout-out.

### Wellbeing (new sidebar page)
- Support resources with category, description, phone/contact and an
  optional https website link (non-https links rejected). Admin-only
  add/edit/delete with role visibility. Seeded with Lifeline
  Australia (13 11 14), Beyond Blue (1300 22 4636) and a peer-support
  card for admins to customise.
- Private daily check-in (Great/Good/Okay/Low/Struggling) saved only
  to your own account, with a support prompt on Low/Struggling.
  Search and category filter.

### Admin switches & integration
- Settings > Content & Directory gains a "Briefings, handovers,
  vehicles, keys, budget, shout-outs & wellbeing (Admin only)" card
  with a show/hide toggle per page, the Budget Tracker role picker,
  record counts and quick links.
- Overview summary card (briefings to acknowledge, unread handovers,
  open defects, keys with you/overdue, budget balance; personal hide
  in My Settings), Ctrl K entries for all seven pages plus upcoming
  briefings and (Leadership/Admin) open defects, a My Settings
  summary card and a Batch I What's New card.

### Testing (Batch I)
- `node --check` on extracted JS: passed. 413 inline handler
  functions referenced, zero missing (31 of them Batch I; `Number`/
  `String` are built-ins).
- Headless harness: 1,415 checks passed — 51 pages × all 4 areas ×
  roles Admin/Editor/Viewer/IA/Leadership/Quota, full `render()` per
  role on the seven new pages, restriction markup (briefing create
  only Admin/Leadership, defects view only Admin/Leadership, budget/
  wellbeing create and Batch I settings card Admin-only); functional
  tests for Leadership briefing creation in creator preferences with
  viewer save/delete blocked, acknowledgement aggregation and undo,
  role-visible briefings and filters; handover creation, urgent flag,
  read aggregation, unread filter and stranger-edit blocking; vehicle
  check defect raising, unchecked-today list, viewer resolve blocked
  and Admin resolution of a viewer-owned check via override, clean
  checks and validation; key issue/overdue/return permissions
  (stranger blocked, holder and Leadership returns, re-issue); budget
  Admin CRUD, balance arithmetic ($250.50 − $80 = $170.50), category
  charts, invalid-amount and viewer-save rejection, page-level and
  per-entry role visibility; shout-out posting, reaction
  add/switch/toggle-off aggregation and delete permissions; wellbeing
  Admin CRUD, `javascript:` URL rejection, check-in privacy (not in
  shared payload, not shown to others); every page toggle hiding
  nav/page, shared-payload contents, XSS escaping, and the original
  navy/gold palette, four areas, yellow mouse glow (`#ffcf3f`) and
  reduced-motion support verified intact.

## Batch J — LOCAL ONLY, awaiting morning push approval

Six new sidebar pages (Resources group). Saving follows the established
pattern: Admin-created bookings/lost & found entries/visitor records/
safety reports save in shared portal state, other creators save in
their own profile preferences and records are aggregated across
accounts, with latest-wins overrides for edits/status changes of
records you do not own (Leadership/Admin, a visitor's host, someone
claiming a lost item). Bookable resources and document templates are
Admin-edited shared state. Duty check-ins live in each account's
preferences and are aggregated for the board (Leadership/Admin
check-outs of someone else are stored as overrides); template copy
counts are personal preference data aggregated for display. Role
visibility (none ticked = everyone) applies to resources, templates
and safety reports — a safety reporter always sees their own report.

### Duty Board (new sidebar page)
- "On duty now" board merging today's Roster shifts covering the
  current time (including overnight shifts), duty check-ins, Batch C
  availability/status (Available / On patrol) and the Batch A shift
  clock, each person tagged with their sources. Role-hidden shifts
  stay hidden.
- Check-in board: check yourself in (section + duty note; also sets
  your status to Available) and out (sets Off duty), quick status
  switcher, rostered-today list (On now / Upcoming / Finished, with
  checked-in badges), checked-out-today list, and staff who marked
  themselves available today. Leadership/Admin can check someone
  else out.

### Bookings (new sidebar page)
- Book rooms/equipment in date + start/finish time slots with a
  purpose and attendees. Conflict detection blocks overlapping
  bookings for the same resource (back-to-back bookings are fine),
  with a live free/clash hint in the form; cancelling frees the slot.
- Resource cards show free/in-use-now, today's schedule and a
  one-click Book button. Admins manage resources (add/edit/delete,
  mark unavailable, role visibility); staff cannot create resources
  or book unavailable/restricted ones. Upcoming/Today/Mine/All
  filters, resource filter and search. Seeded with Briefing Room,
  Interview Room 1, Training Room, projector kit and radio kit.

### Lost & Found (new sidebar page)
- Log found or lost items (category, date, location found/last seen,
  description, where held, contact). Found items move
  Unclaimed → Claimed → Returned/Disposed; lost items move
  Still lost → Found → Closed.
- Anyone can claim a found item ("This is mine") or report finding a
  lost item; reporter/Leadership/Admin manage status, edits and
  deletes. Type/status filters, search and stat cards. Seeded with
  one example entry.

### Visitor Log (new sidebar page)
- Sign visitors in with host staff member (staff datalist), company,
  purpose, badge number, sign-in time and expected-out time; sign
  them out with one click (host, person who signed them in,
  Leadership or Admin).
- On-site-now board with overdue flags (expected-out passed, or
  signed in on an earlier day), stat cards, On site/Today/Signed
  out/My visitors/All filters and search.

### Safety Reports (new sidebar page)
- Incident / hazard / near-miss reports: title, date/time, location,
  area, description, immediate action, and likelihood × consequence
  (1–5 each) scored live in the form. New reports default to
  IA + Leadership visibility; the reporter and Admins always see
  their own report.
- Clickable 5×5 risk matrix counting open reports per cell (Low
  1–4, Medium 5–9, High 10–16, Extreme 17–25); clicking a cell
  filters the list. Leadership/Admin set status
  (Open/In progress/Resolved/Closed) and assignee; type/status/area
  filters and search. Seeded with one example hazard.

### Templates (new sidebar page)
- Copy-to-clipboard document templates with categories, search and
  role visibility. "Open & fill" detects [placeholders], lets staff
  fill them in with a live preview, and copies the filled text
  (unfilled placeholders are kept); one-click copy of the original
  is also available, with an aggregated copy count per template.
- Admin-only create/edit/delete. Seeded with a general staff email,
  incident report, warning letter (IA/Leadership/Admin only), meeting
  minutes and leave request email.

### Admin switches & integration
- Settings > Content & Directory gains a "Duty board, bookings, lost
  & found, visitors, safety & templates (Admin only)" card with a
  show/hide toggle per page, record counts and quick links.
- Overview summary card (on duty now, bookings today, open lost &
  found, visitors on site, open/high-risk safety reports; personal
  hide in My Settings), Ctrl K entries for all six pages plus
  on-site visitors, high-risk safety reports and visible templates,
  a My Settings summary card and a Batch J What's New card.

### Testing (Batch J)
- `node --check` on extracted JS: passed. 443 inline handler
  functions referenced, zero missing (36 of them Batch J; the `if`
  in the modal backdrop handler is a pre-existing false positive).
- Headless harness: 1,549 checks passed — 57 pages × all 4 areas ×
  roles Admin/Editor/Viewer/IA/Leadership/Quota, full `render()` per
  role on the six new pages, restriction markup (resource/template
  creation Admin-only, safety status select Leadership/Admin-only,
  Batch J settings card Admin-only, restricted template/resource/
  shift hidden from viewers); functional tests for duty check-in/out
  syncing availability, Leadership force check-out (including removal
  from "on duty now"), roster now/upcoming/finished/overnight
  states; booking creation in creator preferences, clash blocking
  with live hint, back-to-back slots, invalid times, stranger-cancel
  blocking, cancel-and-rebook, self-edit without self-clash, Admin
  resource CRUD, duplicate-name, unavailable and role-restricted
  resources; lost & found claim/return and lost→found flows with
  stranger status-change blocking; visitor sign-in, host sign-out
  via override, stranger sign-out blocking and overdue detection;
  safety risk scoring/bands, matrix counts and cell filtering,
  IA/Leadership default visibility with reporter access, Leadership
  status change on a viewer-owned report and validation; template
  Admin CRUD, viewer creation blocking, clipboard copy and
  fill-in-placeholders copy with copy counts; every page toggle
  hiding nav/Ctrl K/page, shared-payload contents (resources and
  templates shared; check-ins and copy counts personal), XSS
  escaping, and the original navy/gold palette, four areas, yellow
  mouse glow (`#ffcf3f`) and reduced-motion support verified intact.
  Diff against the pre-Batch-J backup is pure additions (0 deleted
  lines).

## Batch K — LOCAL ONLY, awaiting morning push approval

Inbox/messages between staff, noticeboard classifieds, photo of the
day / gallery contest, countdowns & milestones, link
shortener/bookmarks and a daily quote/tip. All six are new sidebar
pages under Resources (Inbox, Noticeboard, Photo Contest,
Countdowns, Bookmarks, Daily Quote), each with an Admin show/hide
toggle. Saving follows the aggregated pattern of Batches B/G/H/I/J:
messages, notices, photo entries and shared bookmarks created by
Admin save in shared state; other creators save in their own profile
preferences and records are aggregated across accounts, with
latest-wins overrides for permitted non-owner edits. Countdowns/
milestones and the quote list are Admin-edited shared state.
Personal bookmarks, inbox read/deleted state, photo votes and
bookmark click counts live in each account's preferences.

### Inbox (new sidebar page)
- Send a private message to one or more approved staff accounts
  (ticked from a list showing name, email, roles and areas), with
  Inbox/Unread/Sent/Broadcasts/Deleted filters, search, unread
  highlighting and stat cards.
- Open a message to read the whole thread (opening marks it read),
  reply with a prefilled subject/recipient, mark read/unread, mark
  all read, delete-for-me/restore, and sender-only
  delete-for-everyone.
- Admin broadcast to a role, an area/section, or everyone;
  recipients are snapshotted at send time. Non-Admins cannot
  broadcast.
- Privacy: a message is only ever shown to its sender and named
  recipients — Admins cannot read other people's mail, and the
  Admin settings card only shows the Admin's own unread count.

### Noticeboard (new sidebar page)
- Staff classifieds: For sale, Wanted to buy, Giveaway, Lost notice
  and General notice, with price, condition, description, contact,
  optional photo URL, role visibility and an expiry date (default
  14 days; past dates rejected).
- Expired notices drop out of the Active list automatically and
  appear under the Expired filter; poster/Leadership/Admin can mark
  sold/claimed/withdrawn, renew for 14 days, edit or delete.
  Type/status filters, search, per-type stat cards and a
  "Message poster" shortcut into the Inbox. Seeded with one example
  giveaway.

### Photo Contest (new sidebar page)
- Photo of the day: staff enter a photo URL with title/caption each
  day; one vote per person per day (tap again to remove, voting for
  another entry moves your vote), and you cannot vote for your own
  entry. Today's leader is highlighted with a gold winner border;
  yesterday's winner is shown once it has at least one vote.
- Admin sets the contest theme/note; entrant/Leadership/Admin can
  edit or delete entries; role visibility, search and
  Today/Mine/All filters.

### Countdowns (new sidebar page)
- Admin-tracked countdowns and milestones: title, icon, date/time,
  area, description, pin-to-top and role visibility, with days
  remaining, today/reached states and progress bars (time-based for
  countdowns, current/target value for milestones).
- Admin create/edit/delete and one-click milestone progress updates;
  Upcoming/Reached/Milestones/All filters and stat cards. Seeded
  with an example countdown and milestone.

### Bookmarks (new sidebar page)
- Personal bookmarks (only visible to you) and shared bookmarks
  (team-wide, with role visibility; adder/Leadership/Admin manage
  them), each with title, URL, category, description and a short
  code (auto-generated from the title or custom, validated and
  unique).
- Copyable short links (`#go/code`): opening one while signed in
  shows an interstitial with the destination before opening it, so
  restricted or unknown codes never resolve for the wrong role.
  Open counts are aggregated from personal preferences. Seeded with
  a shared Discord bookmark (`#go/discord`).

### Daily Quote (new sidebar page)
- Admin-managed quote/tip list (add/edit/enable/disable/delete,
  role visibility) rotating deterministically by date, with an
  Admin "pin for today" override and a coming-up preview.
- Today's quote/tip is shown as an Overview widget (Admin toggle
  plus a personal hide in My Settings). Seeded with five
  quotes/tips.

### Admin switches & integration
- Settings > Content & Directory gains an "Inbox, noticeboard,
  photo contest, countdowns, bookmarks & daily quote (Admin only)"
  card with a show/hide toggle per page, an Overview-quote toggle,
  record counts and quick links.
- Overview gains the quote-of-the-day widget plus a Batch K summary
  card (unread messages, active notices, photo leader, next
  countdown; personal hide in My Settings), Ctrl K entries for all
  six pages plus active notices, upcoming countdowns and shared
  bookmarks, a My Settings summary card and a Batch K What's New
  card.

### Testing (Batch K)
- `node --check` on extracted JS: passed. 35 Batch K inline handler
  functions referenced, zero missing.
- Headless harness: 1,733 checks passed — 63 pages × all 4 areas ×
  roles Admin/Editor/Viewer/IA/Leadership/Quota, full `render()` per
  role on the six new pages plus Overview; inbox send/reply/thread,
  read/unread/mark-all, delete-for-me/restore, sender-only
  delete-for-everyone, Admin role/area broadcasts reaching only the
  right accounts, non-Admin broadcast and no-recipient blocking, and
  privacy (Admin and third parties cannot see or open private mail);
  noticeboard create in creator preferences, stranger edit/status
  blocking, Leadership status override, renew, past-expiry
  rejection, expired filtering, IA-restricted notice visibility and
  message-poster; photo entry, invalid-URL blocking, own-vote
  blocking, vote/change/remove, leader and yesterday's winner,
  Admin-only theme and stranger-delete blocking; Admin-only
  countdown/milestone CRUD, milestone percentages and progress
  updates, restricted countdown visibility; personal bookmark
  privacy, shared bookmarks, duplicate/invalid short-code blocking,
  short-link copy/resolve/open with click counts and restricted-code
  non-resolution; deterministic daily quote rotation, Admin
  add/pin/disable/delete, restricted quotes and Overview widget
  hides; every page toggle hiding nav/Ctrl K/page, Admin-only
  settings card, shared-payload contents (countdowns/quotes/shared
  bookmarks shared; personal bookmarks, inbox state and photo votes
  personal), XSS escaping, and the original navy/gold palette, four
  areas, yellow mouse glow (`#ffcf3f`) and reduced-motion support
  verified intact. Diff against the pre-Batch-K backup is pure
  additions (950 added lines, 0 deleted lines).

## Batch L — LOCAL ONLY, awaiting morning push approval

Six new sidebar pages (69 nav pages total). Same aggregated saving
model as Batches B/G/H/I/J/K: Admin-created records save in shared
state; other creators save in their own profile preferences and
records are aggregated across accounts; manager edits to someone
else's record are latest-wins overrides. Navy/gold palette, the four
areas, yellow mouse glow and reduced-motion support are unchanged;
the diff against the pre-Batch-L backup is pure additions.

### Onboarding (new sidebar page)
- Admin template tasks (title, detail, category, required/optional,
  role visibility, reorder, edit/delete), seeded with eight starter
  tasks. New staff tick tasks off with a progress bar, required-task
  count and an "Up next" highlight; ticks live in each person's
  preferences.
- Admin completion view: every staff member's progress with
  Not started / In progress / Complete filters and search, ticking
  tasks on someone's behalf (stored as Admin overrides) and reset.

### Offboarding (new sidebar page, Admin only)
- Exit cases (staff account, name, last day with countdown, reason,
  handled-by, Admin-only notes, status) that copy the editable
  template checklist (collect gear, revoke roles, remove from
  rosters/groups, settle quota/points, exit conversation, disable
  account). Ticking every task auto-completes the case. The page,
  nav entry, Ctrl K entry and all handlers are Admin-only — staff
  never see it.

### Probation Tracker (new sidebar page)
- Admin records per staff member: start date, length in months
  (Admin-set default), optional end-date override, status
  (Active/Extended/Passed/Not passed/Completed), manager and notes.
- Reviews with date, type (check-in, mid/final, extension), outcome
  and notes; a Passed/Not passed/Extended outcome updates the record
  status. Next-review and ending-soon highlights. Staff see only
  their own record; Admins see everyone.

### Licence Register (new sidebar page)
- Licence/qualification records (first aid, CPR, driver licence,
  WWCC, security licence, RSA/RSG, forklift, firearms, blue card,
  other) with number, issuer, issued/expiry dates and a per-record
  alert window (Admin-set default, 30 days).
- Expired / expiring-soon alert banner and filters, one-click renew
  with a validated new expiry date, expiry-before-issued rejected.
  Staff see and manage only their own records; Admins see the full
  register and can add records for anyone.

### Uniform Register (new sidebar page)
- Per-person size record (shirt, pants, jacket, vest, hat, boots,
  belt, gloves, notes). Staff manage their own; Admins see the full
  size register and can edit/delete any record.
- Order requests (item, size prefilled from your shirt size,
  quantity, reason) that Admins move through Pending → Ordered →
  Ready to collect → Collected (or Declined) with an Admin note
  shown to the staff member. Owners can edit/withdraw pending
  requests only.

### Carpool (new sidebar page)
- Offer-a-lift and need-a-lift posts (from/to, date, time, seats,
  recurring, contact, notes, role visibility), seeded with one
  example offer. Others claim a seat / offer to drive (joins stored
  in each joiner's preferences and aggregated), cars show Full when
  seats are taken, joiners are listed by name, and owners can
  cancel/reopen/edit/delete. Strangers cannot edit or delete posts;
  restricted posts are hidden from other roles.

### Admin switches & integration
- Settings > Content & Directory gains an "Onboarding, offboarding,
  probation, licences, uniforms & carpool (Admin only)" card with a
  show/hide toggle per page, licence alert-window and default
  probation-length settings, record counts and quick links.
- Overview gains a Batch L summary card (onboarding %, licence
  alerts, uniform orders, open carpool posts; exits/probation counts
  for Admins; personal hide in My Settings), Ctrl K entries for all
  six pages plus licence alerts and open carpool posts, a My
  Settings summary card and a Batch L What's New card.

### Testing (Batch L)
- `node --check` on extracted JS: passed. 43 Batch L inline handler
  functions referenced, zero missing.
- Headless harness: 1,824 checks passed — 69 pages × all 4 areas ×
  roles Admin/Editor/Viewer/IA/Leadership/Quota, full `render()` per
  role on the six new pages; onboarding tick/untick in preferences,
  Admin template CRUD/reorder, tick-on-behalf and reset, completion
  view, IA-restricted task visibility and XSS escaping; offboarding
  Admin-only nav/Ctrl K/view/handlers, template copy, ticking,
  auto-complete, reopen, template editing and delete; probation
  Admin-only creation, end-date calculation, review add/outcome/
  delete, own-record-only privacy; licence creation in preferences,
  expiring-soon/expired alerts, renew (valid and invalid dates),
  stranger edit/delete blocking, expiry-before-issued rejection and
  Admin alert-window setting; uniform sizes, Admin register privacy,
  order request lifecycle and status restrictions; carpool
  offer/request creation, seat claiming, Full blocking, leave,
  IA-restricted post visibility, stranger edit/delete blocking and
  owner cancel/reopen/delete; every page toggle hiding nav/page,
  Admin-only settings card, and the original navy/gold palette, four
  areas, yellow mouse glow (`#ffcf3f`) and reduced-motion support
  verified intact. Diff against the pre-Batch-L backup is pure
  additions (1,009 added lines, 0 deleted lines).

## Batch M — LOCAL ONLY, awaiting morning push approval

Six new sidebar pages (75 nav pages total). Same aggregated saving
model as Batches B/G/H/I/J/K/L: Admin-created records save in shared
state; other creators save in their own profile preferences and
records are aggregated across accounts; manager edits to someone
else's record are latest-wins overrides. Navy/gold palette, the four
areas, yellow mouse glow and reduced-motion support are unchanged;
the diff against the pre-Batch-M backup is pure additions.

### Fitness Log (new sidebar page)
- Personal physical training log (activity, date, duration, distance,
  intensity, detail, notes) with monthly/all-time stats. Entries are
  visible only to the owner and Admins.
- Opt-in monthly leaderboard: only staff who tick opt-in appear, and
  only as monthly totals (sessions/minutes/km). Toggle also in
  My Settings.
- Admin PT sessions (title, date/time, location, instructor,
  capacity, notes, role visibility) that staff book into / cancel;
  full sessions block bookings, Admins see who's booked. Seeded with
  one example session.

### Range Scores (new sidebar page)
- Marksmanship log (discipline, course, date, score/maximum,
  distance, instructor, notes) with percentage, pass/fail against the
  Admin-set pass mark (default 70%), personal average/best/passes.
- Visible only to Admin and the staff member; Admins can record
  scores for anyone and see an averages-by-staff table. Scores above
  the maximum and future dates are rejected.

### First Aid Log (new sidebar page)
- Incident assist log (type, date/time, location, person assisted,
  treatment given, outcome, handed over to, follow-up flag, notes).
- Visible to the reporter, Leadership and Admins; Leadership/Admin
  can edit and clear follow-ups. Follow-up-needed filter and stats.

### Community Log (new sidebar page)
- Community engagement log (event, type, date, hours, location, role,
  notes) with Pending → Approved/Declined Admin review.
- Points link: approval awards staff points at the Admin-set rate
  (default 2 pts/hour) to the matching Staff Directory member, with a
  points-history entry; awarded once only, approved entries cannot be
  un-approved. Approved-hours leaderboard and personal totals.

### Awards Nominations (new sidebar page)
- Nominate staff (account or name) by Admin-editable category with a
  reason and optional anonymity from other staff. Self-nominations
  and duplicates are blocked.
- Nominations are private (nominator + Admin) until an Admin
  shortlists them; Admins pick winners (winners panel) or mark not
  selected.
- Optional voting: Admin switch opens voting on shortlisted
  nominees, one vote per category per person, tap again to remove.

### Yearbook (new sidebar page)
- Admin-curated staff stories (title, staff member, year, category,
  story, optional https photo, featured flag, role visibility) in a
  card grid with year/category/featured filters and search. Seeded
  with one example story.
- Staff can submit stories; submissions stay pending (submitter +
  Admin only) until an Admin publishes them.

### Admin switches & integration
- Settings > Content & Directory gains a "Fitness, range, first aid,
  community, nominations & yearbook (Admin only)" card with a
  show/hide toggle per page, community points-per-hour and range
  pass-mark settings, the awards-voting switch, record counts and
  quick links.
- Overview gains a Batch M summary card (personal hide in
  My Settings), Ctrl K entries for all six pages plus upcoming PT
  sessions and award winners, a My Settings summary/opt-in card and
  a Batch M What's New card.

### Testing (Batch M)
- `node --check` on extracted JS: passed. 38 Batch M inline handler
  functions referenced, zero missing.
- Headless harness: 1,885 checks passed — 75 pages × all 4 areas ×
  roles Admin/Editor/Viewer/IA/Leadership/Quota full `render()`;
  fitness logging in creator preferences, leaderboard opt-in/out and
  totals-only privacy, future-date and stranger edit/delete blocking,
  Admin-only PT session creation, booking/full/leave and
  IA-restricted session visibility; range score averages/best/passes,
  score-above-maximum rejection, own/Admin-only privacy,
  Admin-recorded scores and pass-mark setting restrictions; first
  aid logging, reporter/Leadership/Admin visibility, follow-up
  clearing and empty-treatment rejection; community pending →
  Admin approval awarding points once to the matching directory
  member with points history, no double-award, no un-approve,
  invalid-hours rejection and hours leaderboard; nominations with
  self/duplicate blocking, pre-shortlist privacy, Admin
  shortlist/winner, voting off/on with one-vote-per-category toggle
  and Admin category editing; yearbook submission pending privacy,
  Admin publish/feature, published visibility and bad photo-URL
  rejection; every page toggle hiding nav/Ctrl K/page, Admin-only
  settings card, shared-payload contents (PT sessions/yearbook
  shared; personal fitness not shared), XSS escaping, and the
  original navy/gold palette, four areas, yellow mouse glow
  (`#ffcf3f`) and reduced-motion support verified intact. Diff
  against the pre-Batch-M backup is pure additions (933 added lines,
  0 deleted lines).

## Batch N — LOCAL ONLY, awaiting morning push approval

Property/vehicle impound register, a restricted search warrant /
operation planner, a restricted intel board with reliability
grading, Admin media releases, a social media planner calendar and
a recruitment pipeline. Same saving model as earlier batches:
Admin-created records save in shared state; other creators save in
their own profile preferences and records are aggregated across
accounts (only Admin/Editor can write the shared row); manager
edits to someone else's record are latest-wins overrides. Seeded
with one example entry per page.

### Impound Register (new sidebar page)
- Property / vehicle / combined entries: item description, plate
  (auto-uppercased), serial/VIN, owner, seized from, reason, yard
  location/bay, impound date, hold-until date (past-hold warning),
  fees owing, impounding officer, case reference, condition on
  intake, notes and role visibility.
- Statuses Impounded → Held for evidence → Ready for release →
  Released / Disposed / Auctioned, with days-held, held/ready/
  vehicles/fees-owing stats, search and status/type filters.
- Anyone can impound and manage their own entries (Leadership/
  Admin can manage all); releases prompt for who it was released
  to and are signed off by Leadership/Admin only, recording
  released-to/by/date. Future impound dates, hold-before-impound
  and negative fees are rejected.

### Operation Planner (new sidebar page, Leadership/IA/Admin only)
- Search warrants and planned operations: type, target/location,
  date/time, warrant reference (required for search warrants) and
  issuing authority, operation lead, risk level, assigned staff
  (portal account tick-boxes plus free-text names), objectives
  checklist (tick off as done, preserved across edits), equipment,
  briefing notes and outcome.
- Status flow Planning → Approved (Leadership/Admin only) →
  Briefed → In progress → Completed (prompts for outcome) /
  Cancelled, with planning/live/open-warrant/completed stats,
  search and status/type filters.
- Hidden from nav, Ctrl K, Overview and My Settings for everyone
  else, and every view/mutation re-checks the restriction; role
  visibility can narrow an operation further.

### Intel Board (new sidebar page, restricted roles)
- Intel notes for Leadership/IA/Admin only: category, subject,
  detail, source type, Admiralty-style grading — source
  reliability A (completely reliable) to F (cannot be judged) and
  information credibility 1 (confirmed) to 6 (cannot be judged),
  shown as a combined grade (e.g. B2) — date of information,
  review date with review-due warnings, linked case/operation
  and tags.
- Per-note handling: Leadership + IA, IA only, or Leadership only
  (Admins see all). Active → Reviewed → Archived; only the
  reporter or Admins can edit/delete. Stats for active notes,
  A/B-reliable sources, reviews due and extra-restricted notes.

### Media Releases (new sidebar page, Admin draft/publish)
- Admins draft, edit, publish, unpublish, archive and delete
  releases (headline, category, body, media contact, embargo
  date, role visibility for the published release).
- Drafts and archived releases are Admin-only; everyone else sees
  published releases only (subject to role visibility), with
  search, category filters (plus status filters for Admins) and
  a copy-text button.

### Social Planner (new sidebar page)
- Month calendar (Monday-first, prev/next/this-month, today
  highlighted, posts as chips that open the editor) plus a
  searchable post list with platform/status filters and stats.
- Anyone can draft posts (platform, caption, scheduled date/time,
  campaign, hashtags, optional https media link, role
  visibility); drafts/rejected/pending posts are visible only to
  the author, Leadership and Admins. Authors submit for approval;
  Leadership/Admin approve or reject, schedule, and mark
  published (approver recorded). Non-Leadership status choices
  are forced back to Draft/Pending approval.

### Recruitment (new sidebar page, Admin/Leadership only)
- Applicants with contact, role applied for, source, stage
  (Applied → Screening → Interview → Assessment → Offer →
  Accepted / Rejected / Withdrawn), 0–5 star rating, interview
  date/interviewer, reviewer/owner and general notes. Pipeline
  stage counts, active/interviews-upcoming/accepted/acceptance-
  rate stats, search and stage/role filters, and a per-card stage
  dropdown.
- Interview notes are appended per applicant (author, date,
  optional rating) and adding one advances Applied/Screening
  applicants to Interview. Duplicate active applications for the
  same name + role are blocked. Hidden from nav, Ctrl K,
  Overview and My Settings for everyone else.

### Admin switches & integration
- Settings > Content & Directory gains an "Impound, operations,
  intel, media, social & recruitment (Admin only)" card with a
  show/hide toggle per page, record counts and quick links.
- Overview gains a Batch N summary card (restricted counts only
  for eligible roles; personal hide in My Settings), Ctrl K
  entries for all six pages (restricted pages only for eligible
  roles) plus ready-for-release impounds, in-progress operations
  and upcoming scheduled posts, a My Settings summary card and a
  Batch N What's New card.

### Testing (Batch N)
- `node --check` on extracted JS: passed. 32 Batch N inline
  handler functions referenced, zero missing.
- Headless harness: 2,060 checks passed — 81 pages × all 4 areas
  × roles Admin/Editor/Viewer/IA/Leadership/Quota full
  `render()`; impound creation in creator preferences with plate
  uppercasing and XSS escaping, stranger edit/release blocking,
  owner ready-for-release, Leadership release prompt recording
  released-to/by, and future-date/hold/negative-fee rejection;
  operation creation blocked for Viewers, search-warrant
  reference required, assigned staff + objectives checklist,
  IA-cannot-approve vs Leadership approval, start/complete with
  outcome and no title leak to Viewers; intel blocked for
  Viewers, B2 grading, IA-only hidden from Leadership and
  Leadership-only hidden from IA (Admin sees both), reporter-only
  review; media non-Admin blocking, Admin draft hidden from
  staff, publish/unpublish visibility and copy-text; social
  http-media rejection, draft privacy, author submit,
  Leadership approve/schedule/publish with approver, calendar
  month navigation; recruitment blocked for IA/Viewers,
  duplicate-active blocking, stage moves, interview notes
  advancing stage, no applicant leak; every page toggle hiding
  nav/Ctrl K/page and blocking mutations, Admin-only settings
  card, shared-payload contents, and the original navy/gold
  palette, four areas, yellow mouse glow (`#ffcf3f`) and
  reduced-motion support verified intact. Diff against the
  pre-Batch-N backup is pure additions (966 added lines,
  0 deleted lines).

## Batch O — LOCAL ONLY, awaiting morning push approval

Six restricted **roleplay-only** registers: a prisoner/custody log,
a bail conditions tracker, a firearms register, a drug/alcohol
testing log, an IA complaints register and use-of-force reports.
Every page carries a banner saying it is a fictional in-game tool —
character names and in-game references only, never real personal,
medical, legal or identifying details. Activity-log entries are
deliberately generic (no subject names). Same saving model as
earlier batches: Admin-created records save in shared state; other
creators save in their own profile preferences and records are
aggregated across accounts (only Admin/Editor can write the shared
row); manager edits to someone else's record are latest-wins
overrides. Seeded with one clearly-labelled example entry per page.
Restrictions are enforced in the views, sidebar, Ctrl K, Overview,
My Settings and every mutation; role visibility can only narrow
custody/bail/firearms records further inside their gates. Note the
restriction is at portal-UI level like earlier restricted pages —
another reason records must stay fictional roleplay only.

### Custody Log (new sidebar page, Leadership/IA/Admin only)
- Roleplay detainees: character name, in-game ID, cell, station,
  booking officer, reason/roleplay charges, risk level, booked-in
  and release-due date/times, next welfare check due, property
  held, legal-rep and medical flags (roleplay only) and notes.
- Welfare checks are appended per detainee (time, officer, outcome,
  note) and set the next check due; check-due and release-time-
  passed warnings, in-custody/checks-due/release-today/high-risk
  stats, search and status/risk filters.
- Duplicate active custody records for the same character are
  blocked; cell is required while in custody; release/next-check
  before booking-in is rejected. Releases are signed off by
  Leadership/Admin only, recording released notes/by/time.

### Bail Conditions (new sidebar page, Leadership/IA/Admin only)
- Bail records: character, in-game ID, case reference, type
  (police/court bail, conditional release), a conditions list (one
  per line), reporting requirement, curfew, surety, granted /
  expiry / next court dates, officer and notes.
- Statuses Active → Breached / Revoked / Completed / Expired, with
  a breach log (recording a breach flips the status), active/
  breached/court-within-7-days/expiring-soon stats, search and
  status/type filters. At least one condition is required;
  expiry/court before grant and negative surety are rejected;
  completing or revoking bail is Leadership/Admin only.

### Firearms Register (new sidebar page, Leadership/IA/Admin only)
- Roleplay firearms: type, make/model, fictional serial
  (auto-uppercased, duplicates blocked), holder, storage location,
  in-game permit reference, issued/return-due dates, last/next
  audit dates and notes.
- Statuses In armoury → Issued → Maintenance / Lost-stolen
  (roleplay) / Decommissioned, with issue-to and return-to-armoury
  actions, audit checks appended per firearm (date, auditor,
  Pass/Discrepancy/Missing/Damaged result, note) that update the
  last/next audit dates, audit-due warnings, registered/issued/
  in-armoury/audits-due stats, search and status/type filters.

### Testing Log (new sidebar page, IA/Admin only)
- Roleplay drug/alcohol tests of staff characters: test type,
  reason (random, pre-duty, post-incident, reasonable suspicion,
  return to duty), date/time, conducted by, result (Pending /
  Negative / Positive / Refused / Inconclusive), status
  (Open / Referred to IA / Closed), follow-up action and notes.
- Positive/refused results require a follow-up action; future
  test dates are rejected. For privacy inside IA, a record can
  only be edited/closed/deleted by its creator or Admins.
  Hidden from Leadership as well as general staff.

### Complaints Register (new sidebar page, IA/Admin only)
- Roleplay complaints: complainant character (or Anonymous),
  staff character complained about, category, priority, description,
  dates received/incident, investigator, evidence reference, due
  date, investigation status (Received → Assessing →
  Investigating → Awaiting response → Resolved / Dismissed /
  Referred) and outcome (Sustained, Not sustained, Exonerated,
  Unfounded, Mediation, Training, Disciplinary) with outcome notes.
- Investigation updates are appended (author, time) and advance
  Received/Assessing complaints to Investigating; resolving
  requires an outcome and outcome notes, in both the Resolve
  dialog and the editor. Open/investigating/overdue/sustained
  stats, search and status/category/outcome filters. Any IA/Admin
  can work the register; Leadership cannot see it.

### Use of Force (new sidebar page, IA/Leadership/Admin only)
- Roleplay reports: officer and subject characters, date/time,
  in-game location, force types ticked (verbal, hands-on, OC,
  Taser, baton, firearm discharged, vehicle, other), justification,
  injuries, medical offered, supervisor notified, bodycam and case
  references.
- Status Submitted → Under review → Reviewed (justified / not
  justified) / Referred to IA / Closed, with an independent review
  dialog recording reviewer, time and notes — you cannot review
  your own report (Admins excepted), and reviewed reports require
  review notes. Firearm discharges require a case reference and a
  notified supervisor; future incident times are rejected.
  Awaiting-review/under-review/discharges/referred stats, search
  and status/force-type filters.

### Admin switches & integration
- Settings > Content & Directory gains a "Custody, bail, firearms,
  testing, complaints & force (Admin only)" card with a show/hide
  toggle per page, record counts and quick links.
- Overview gains a Batch O summary card (counts only for roles
  allowed on each register; personal hide in My Settings), Ctrl K
  entries for all six pages (only for eligible roles) plus
  custody-checks-due and force-reports-awaiting-review shortcuts,
  a My Settings summary card and a Batch O What's New card.

### Testing (Batch O)
- `node --check` on extracted JS: passed. 38 Batch O inline
  handler functions referenced, zero missing.
- Headless harness: 2,351 checks passed — 87 pages × all 4 areas
  × roles Admin/Editor/Viewer/IA/Leadership/Quota full `render()`;
  the full restriction matrix (nav, Ctrl K, page view, Overview
  and My Settings) for all six pages, including Leadership being
  blocked from testing/complaints and no example-record leaks to
  ineligible roles; custody creation in creator preferences with
  XSS escaping, duplicate-active blocking, release-before-booking
  rejection, welfare-check logging, IA-cannot-release vs
  Leadership release; bail conditions parsing, no-condition and
  negative-surety rejection, breach logging flipping status,
  IA-cannot-complete vs Leadership completion; firearms serial
  uppercasing and duplicate blocking, audit discrepancy logging,
  issue/return, stranger-IA edit blocking; testing blocked for
  Leadership, positive-needs-follow-up, future-date rejection,
  other-IA-cannot-close vs Admin close; complaints blocked for
  Leadership, updates advancing status, resolve requiring outcome
  and notes; use-of-force blocked for Viewers, firearm-discharge
  case/supervisor requirements, self-review blocking, IA review
  with notes, future-incident rejection; role-visibility
  narrowing (IA-only custody record hidden from Leadership);
  every page toggle hiding nav/Ctrl K/page and blocking edits,
  Admin-only settings card, shared-payload contents, generic
  activity-log entries with no subject names, and the original
  navy/gold palette, four areas, yellow mouse glow (`#ffcf3f`)
  and reduced-motion support verified intact. Diff against the
  pre-Batch-O backup is pure additions (1,067 added lines,
  0 deleted lines).

## Batch P — LOCAL ONLY, awaiting morning push approval

Six new sidebar pages (Resources group), all roleplay-only and labelled
as fictional in-game tools on every page (character names / in-game
references only; activity-log entries are generic with no subject
names). Saving follows the aggregated pattern of earlier batches:
Admin-created records save in shared state, other creators save in
their own profile preferences and records aggregate across accounts,
with latest-wins manager overrides. Role visibility (`visibleRoles`)
can narrow any record further. The pursuit log is restricted to
Leadership + IA + Admin in nav, Ctrl K, page view, Overview, My
Settings and every mutation; the other five pages are open to all
staff. Navy/gold palette, the four areas, yellow mouse glow
(`#ffcf3f`) and reduced-motion support are unchanged (new `.bp-`
styles respect `prefers-reduced-motion` and `body.reduced-motion`).
Pre-Batch-P backup outside the repo:
`~/workspace/website/backups/index-pre-batchP-20261227.html`
(+ matching README backup). **Not pushed.**

### Traffic Infringements (new sidebar page, all staff)
- Roleplay infringements: driver character, in-game ID, plate
  (auto-uppercased), offence type, location, date issued, fictional
  fine, demerit points (0–12), status (Issued / Paid / Overdue /
  Disputed / Court election / Withdrawn), payment due date, issuing
  officer and notes, with Mark paid / Dispute quick actions.
- Demerit tracker: per-driver active points with a progress bar —
  warning at 9 points, suspension-risk flag at 13 (roleplay);
  withdrawn and disputed infringements do not count. Unpaid count,
  fines owing and drivers at/over the limit stats, search and
  status/type filters. Future issue dates, due-before-issue,
  negative fines and out-of-range points are rejected; records can
  only be changed by their issuer, Leadership or Admins.

### Pursuit Log (new sidebar page, Leadership/IA/Admin only)
- Roleplay pursuits: primary officer, unit, start/end times (with
  duration), supervisor, authorised-by, reason, route, vehicle,
  outcome (Apprehended / Escaped / Terminated by supervisor /
  Abandoned / Collision / Other), case reference, termination
  reason, damage/injuries and notes.
- Terminated pursuits require a termination reason, collisions
  require damage/injury details, end-before-start and future starts
  are rejected. Independent review (Pending → Under review /
  Reviewed — compliant / Reviewed — concerns / Referred to IA);
  you cannot review your own pursuit (Admins excepted) and reviewed
  outcomes require review notes. Hidden from general staff
  everywhere, including example records.

### K9 Unit (new sidebar page, all staff)
- Roleplay dogs: name, callsign (auto-uppercased, duplicates
  blocked), breed, age, handler, station, specialties ticked
  (general purpose, tracking, detection, SAR, public order…),
  status (Active / In training / Vet rest / Retired / Unavailable),
  next-training and vet-check due dates and notes.
- Training records appended per dog (date, type, result, trainer,
  note; future dates rejected) and deployments appended (date,
  type, location, handler, outcome) — retired dogs cannot be
  deployed. Active/in-training/deployments/training-due stats,
  search and status/specialty filters.

### Drone / Air Wing (new sidebar page, all staff)
- Roleplay flights: aircraft/drone ID (auto-uppercased), type
  (drone, helicopter, fixed wing), pilot/operator, observer,
  purpose, location, start/end times with duration, planned
  altitude, weather and notes. New flights start as Requested.
- Approvals are Leadership/Admin only and you cannot approve your
  own request (Admins excepted); denying requires a decision note,
  and approving is blocked when the same aircraft already has an
  overlapping approved/in-progress flight. Approved → Start flight
  → Complete flow, awaiting-approval/approved/in-progress/flight-
  minutes stats, search and status/type filters, plus a Ctrl K
  flight-approvals shortcut for Leadership/Admin.

### Marine Unit (new sidebar page, all staff)
- Roleplay vessels: name, callsign and fictional registration
  (both auto-uppercased, duplicates blocked), type, base/wharf,
  skipper, capacity, status (In service / On patrol / Maintenance /
  Out of service / Decommissioned), next service due and notes,
  with Start patrol / End patrol actions.
- Patrol log appended per vessel (date, area, crew, hours 0–24,
  boardings, outcome; future dates rejected; maintenance/out-of-
  service/decommissioned vessels cannot patrol). Available/on-
  patrol/patrols/service-due stats, search and status/type filters.

### Search & Rescue (new sidebar page, all staff)
- Roleplay SAR mission planner: title, type (missing person, bush
  search, water/flood/cliff rescue…), last known/search location,
  priority, status (Planning / Active / Suspended / Completed /
  Cancelled), incident controller, teams / search sectors /
  resources as one-per-line lists, start and planned-end times,
  briefing notes and outcome.
- An active mission requires a controller, a location and at least
  one team (in both the editor and the Activate action); completing
  requires an outcome. Mission updates are appended (author, time),
  past-planned-end missions are flagged, and there are
  active/planning/high-priority/overdue stats plus search and
  status/type/priority filters.

### Admin switches & integration
- Settings > Content & Directory gains a "Traffic, pursuits, K9,
  air, marine & SAR (Admin only)" card with a show/hide toggle per
  page, record counts and quick links.
- Overview gains a Batch P summary card (pursuit count only for
  Leadership/IA/Admin; personal hide in My Settings), Ctrl K
  entries for all six pages (pursuit only for eligible roles) plus
  flight-approval and pursuit-review shortcuts, a My Settings
  summary card and a Batch P What's New card.

### Testing (Batch P)
- `node --check` on extracted JS: passed. 30 Batch P inline
  handler functions referenced, zero missing (plus the six
  generated `bpDelete*` handlers).
- Headless harness: 2,371 checks passed — 93 pages × all 4 areas
  × roles Admin/Editor/Viewer/IA/Leadership/Quota full `render()`;
  the pursuit restriction matrix (nav, Ctrl K, page view, Overview
  and My Settings) for every role with no example-record leaks to
  ineligible roles, the other five pages present for all roles and
  the Batch P settings card Admin-only; traffic creation in creator
  preferences with XSS escaping and plate uppercasing, demerit
  totals (14 points / $400 owing) with the suspension-risk flag,
  future/negative/out-of-range rejection, mark-paid dating,
  stranger edit/delete blocking and IA-only role-visibility
  narrowing; pursuit creation blocked for Viewers, end-before-start
  and terminated-without-reason rejection, IA creation in creator
  preferences, self-review blocking, review-notes requirement,
  Leadership review via override and generic activity-log entries;
  K9 callsign uppercasing and duplicate blocking, future-training
  rejection, training and deployment logging; flight request,
  Viewer approval blocking, Leadership approval, overlapping-
  approval blocking, deny-needs-note, deny, and start/complete
  ordering; vessel registration/callsign duplicate blocking,
  start/end patrol and patrol hours/boardings validation; SAR
  active-needs-team rejection, team parsing, activation, updates
  and complete-needs-outcome; every page toggle hiding nav/Ctrl K/
  page, and the original navy/gold palette, four areas, yellow
  mouse glow (`#ffcf3f`) and reduced-motion support verified
  intact. Diff against the pre-Batch-P backup is pure additions
  (1,010 added lines, 0 deleted lines).

## Batch Q — forensics, missing persons, witness statements, exhibits, bodycam, interviews (local only, not pushed)

Backup before Batch Q: `../backups/index-pre-batchQ-20261226-144930.html`
(+ matching README backup). **Not pushed.**

### Forensics / Crime Scene Log (new sidebar page, Leadership/IA/Admin only)
- Roleplay crime scenes: title, type (burglary, assault, vehicle,
  fire, homicide, property damage), in-game location, case
  reference, status (Open / Processing / Awaiting lab results /
  Closed / Cold), priority, lead investigator, forensic team,
  arrived/cleared times, cordon flag, photo and exhibit counts,
  findings and outcome, with appended scene updates.
- Future arrivals, cleared-before-arrived and negative counts are
  rejected; closing a scene requires an outcome (Close scene action
  or the editor). Hidden from general staff everywhere, including
  example records.

### Missing Persons Board (new sidebar page, all staff)
- Roleplay board: character name, alias, age descriptor, risk
  (Low–Critical), last seen time/location, in-game description,
  reporter, contact reference and search areas, with days-missing
  counting, search and status/risk filters.
- Sighting/search updates are appended; Mark found records the
  found status (Found safe / Located / Closed…), found time and
  location and a required found outcome, and appends a found update
  to the board entry. Duplicate active entries for one character,
  future last-seen times and found-before-last-seen are rejected.

### Witness Statements (new sidebar page, Leadership/IA/Admin only)
- Roleplay statements: witness character, in-game ID, case
  reference, type (eyewitness, victim, expert, character), status
  (Draft / Signed / Verified / Filed / Withdrawn), statement date,
  taken-by, location, summary, full statement text, signed flag and
  date, confidential flag and follow-up date.
- Signed/verified/filed requires statement text and the signed
  tick; signed-before-statement, future dates and withdrawn without
  a reason are rejected. Verification is independent — you cannot
  verify a statement you took (Admins excepted) and notes are
  required; only verified statements can be filed. Hidden from
  general staff everywhere, including example records.

### Exhibit / Property Tracking (new sidebar page, all staff)
- Roleplay exhibits with an auto-generated unique barcode-style ID
  (e.g. `EXH-2026-XXXXXX`, rendered as a barcode graphic with the
  code underneath), item, category, case reference, fictional seal
  number (auto-uppercased, duplicates on active exhibits blocked),
  seized from/by/date, storage location, condition and notes.
- Chain of custody: intake is logged automatically and every
  Transfer (to person/location, new status, required reason) is
  appended. Returning to owner or destroying an exhibit requires
  Leadership/Admin sign-off. Future seized dates are rejected;
  in-storage / checked-out / missing-flagged stats plus search by
  item, barcode ID, case, storage or seal.

### Bodycam Footage Log (new sidebar page, all staff)
- Roleplay entries storing an upload reference and optional https
  upload link only (never real footage; non-https links rejected),
  officer character, camera ID (auto-uppercased), category,
  recorded from/to with duration, case reference and notes.
- Retention: retention days (7–730) with a computed keep-until
  date, retention-expiry flagging and a legal-hold flag that blocks
  purging. Independent review (you cannot review footage you
  logged, Admins excepted; notes required; flagging for IA sets the
  flagged status/reason); pending-upload footage cannot be
  reviewed. Purging is Leadership/Admin only, only after retention
  expiry and never on legal hold, and clears the upload reference.

### Interview Rooms (new sidebar page, all staff)
- Room bookings: room, interview type, interviewee character,
  booked-by, start/end with duration, purpose, attendees, recording
  reference and status (Booked / In progress / Completed /
  Cancelled / No-show). Overlapping active bookings for the same
  room are blocked (a different room at the same time is fine);
  end-before-start is rejected.
- Start → Complete flow: completing a booking opens the interview
  log pre-filled from the booking. The interview log records
  interviewee, type, room, case, interviewers, times, caution/
  rights and legal-representative flags, recording reference,
  outcome, required summary and follow-up; suspect interviews
  require the caution tick and follow-up outcomes require the
  follow-up detail.

### Admin switches & integration
- Settings gains a "Forensics, missing persons, witness, exhibits,
  bodycam & interviews (Admin only)" card with a show/hide toggle
  per page, record counts and quick links.
- Overview gains a Batch Q summary card (forensics/witness counts
  only for Leadership/IA/Admin; personal hide in My Settings),
  Ctrl K entries for all six pages (restricted pages only for
  eligible roles) plus missing-persons, witness-verification and
  bodycam-review shortcuts, a My Settings summary card and a
  Batch Q What's New card.

### Testing (Batch Q)
- `node --check` on extracted JS: passed. 31 Batch Q inline
  handler functions referenced, zero missing (plus the 14 generated
  `bqEdit*`/`bqDelete*` handlers).
- Headless harness: 4,971 checks passed — 99 pages × all 4 areas
  × roles Admin/Editor/Viewer/IA/Leadership/Quota full `render()`
  with no forensics/witness example-record leaks to ineligible
  roles; the forensics + witness restriction matrix (nav, Ctrl K,
  page view, Overview, My Settings) for every role, the other four
  pages present for all roles and the Batch Q settings card
  Admin-only; forensics IA creation in creator preferences with XSS
  escaping, future/negative rejection, Leadership update via
  override and close-needs-outcome; missing-person creation,
  duplicate-active blocking, future rejection, found
  before-last-seen/outcome validation, mark-found with appended
  found update and IA-only role-visibility narrowing; witness
  signed-tick/future/withdrawn-reason rejection, self-verify
  blocking, Leadership verification and filing; exhibit barcode
  generation/format/rendering, seal uppercasing and duplicate
  blocking, transfer reason/chain-of-custody and Leadership-only
  return; bodycam https-link rejection, camera uppercasing,
  retention-until computation, end-before-start/retention-range
  rejection, self-review blocking, review notes, pending-upload
  review blocking and purge rules (before expiry, legal hold and
  Viewer all blocked; expired Leadership purge clears references);
  interview room overlap blocking, different-room allowance,
  cancel/start/complete with pre-filled log, suspect-caution and
  summary requirements; stranger delete blocking, every page toggle
  hiding nav/Ctrl K/page, generic activity-log entries, and the
  original navy/gold palette, four areas, yellow mouse glow
  (`#ffcf3f`) and reduced-motion support verified intact. Diff
  against the pre-Batch-Q backup is pure additions (1,081 added
  lines, 0 deleted lines).

## Batch R — armory checkout, fuel log, station maintenance, IT helpdesk, uniform inspections, community projects (local only, not pushed)

Backup before Batch R: `../backups/index-pre-batchR-20261227.html`
(+ matching README backup). **Not pushed.** All six pages are
labelled fictional in-game (roleplay) tools; character names and
in-game references only. Saving follows the same aggregated model
as earlier batches (Admin records in shared state, other creators
in their own profile preferences, manager edits as latest-wins
overrides), with per-record role visibility. Uniform inspections
are restricted to Leadership + Admin everywhere (nav, Ctrl K,
page, Overview, My Settings, mutations, example records); the
other five pages are open to all staff.

### Armory / Equipment Checkout (new sidebar page, all staff)
- Roleplay equipment register: item, category (radio, bodycam,
  torch, handcuffs, breath tester, first aid, keys, vehicle
  equipment), serial, storage location, status (Available /
  Checked out / Maintenance / Lost — flagged / Retired) and notes.
- Barcode-style IDs auto-generated on save (`ARM-…`, rendered as
  bars + code) or entered manually; duplicate barcode IDs are
  blocked (case-insensitive).
- Check out flow: holder character, due-back time (must be in the
  future) and condition out; an item that is not Available cannot
  be checked out again. Checked-out items past their due time are
  flagged Overdue with hours overdue (stat card, pill, red edge,
  Overdue filter, Ctrl K shortcut).
- Return flow (holder, creator, Leadership or Admin): condition
  in plus notes, appended to the item's checkout history.

### Fuel Log (new sidebar page, all staff)
- Roleplay vehicle fills: vehicle, fictional plate (uppercased),
  date (not future), fuel type, litres (0–500), price per litre
  ($0–$10), odometer, driver character, in-game service station
  and notes. Entry total is computed as litres × price.
- Cost totals: total fuel cost, total litres, average price per
  litre, entry count, and a cost-by-vehicle breakdown (fills,
  litres, cost per vehicle). Filter by fuel type or vehicle.

### Station Maintenance (new sidebar page, all staff)
- Roleplay requests: issue, category, priority (Low–Urgent),
  status (Reported / Triaged / Contractor booked / In progress /
  On hold / Completed / Cancelled), in-game location, reported
  and due dates (overdue flag), description, contractor name and
  contractor notes, estimate vs actual cost.
- "Contractor booked" requires a contractor; completing requires
  a resolution (Complete action captures actual cost and extra
  contractor notes); appended updates; open-estimates total stat.

### IT Helpdesk (new sidebar page, all staff, internal)
- Internal roleplay tickets: issue, category, priority, status
  (Open / In progress / Waiting on requester / Resolved / Closed /
  Cancelled), requester, assignee, reported/due dates (overdue
  flag) and description. Never enter real passwords.
- Assign-to-me (open, unassigned tickets only; moves Open →
  In progress), ticket updates, resolve-with-resolution (sets the
  resolved date); Mine / Unassigned / Overdue filters and an
  unassigned Ctrl K shortcut.

### Uniform Inspections / Parade Standards (new sidebar page, Leadership/Admin only)
- Roleplay inspections: member character, rank, date (not
  future), inspector, parade/occasion, notes and follow-up date.
- Eight-item parade standards checklist (hat/cap, shirt &
  insignia, trousers/skirt, boots polished, belt & equipment,
  name badge, hair & grooming, ID card) each marked Pass / Needs
  attention / Fail, with an automatic score (Pass = 1, Needs
  attention = 0.5) shown as a percentage and meter; flagged items
  are listed on the card.
- A checklist Fail cannot be marked "Pass — parade ready";
  remedial / re-inspection results require a follow-up date on or
  after the inspection. Hidden from IA and general staff
  everywhere, including example records.

### Community Projects (new sidebar page, all staff)
- Community policing projects tracker: title, category, status
  (Planning / Active / On hold / Completed / Cancelled), lead,
  team, fictional community partner, in-game location, start and
  target dates, budget vs spent (over-budget flag), progress
  percentage with meter, description and outcome.
- Target-before-start and progress outside 0–100 are rejected;
  completing requires an outcome and sets progress to 100%;
  appended project updates; active-budget and total-spent stats.

### Admin switches & integration
- Settings gains an "Armory, fuel, maintenance, helpdesk,
  inspections & community projects (Admin only)" card with a
  show/hide toggle per page, record counts and quick links.
- Overview gains a Batch R summary card (inspections count only
  for Leadership/Admin; personal hide in My Settings), Ctrl K
  entries for all six pages (inspections only for eligible roles)
  plus overdue-equipment, unassigned-ticket and
  overdue-maintenance shortcuts, a My Settings summary card and a
  Batch R What's New card.

### Testing (Batch R)
- `node --check` on extracted JS: passed. 30 Batch R inline
  handler functions referenced, zero missing (plus the 12 generated
  `brEdit*`/`brDelete*` handlers).
- Headless harness: 1,830 checks passed — 105 pages × all 4 areas
  × roles Admin/Editor/Viewer/IA/Leadership/Quota full `render()`
  (2,520 renders) with no uniform-inspection example-record leaks
  to ineligible roles; the inspections restriction matrix (nav,
  Ctrl K, page view, Overview, My Settings) for every role, the
  other five pages present for all roles and the Batch R settings
  card Admin-only; armory creation in creator preferences with XSS
  escaping, barcode generation/format/rendering and duplicate
  blocking, past-due and double checkout blocking, stranger
  return/delete blocking, holder return with condition/history and
  overdue detection; fuel total computation, plate uppercasing,
  cost-by-vehicle rendering and litres/price/date/odometer
  rejection; maintenance contractor-booked and
  complete-without-resolution blocking, contractor notes,
  Leadership override update and completion with actual cost;
  helpdesk creation, assign-to-me, double-assign and stranger
  resolve blocking, and resolution with date; inspection
  Viewer/IA creation blocking, Fail + parade-ready and
  remedial-without-follow-up rejection, automatic 88% score and
  flagged-item rendering; project target-date/progress rejection,
  over-budget flag, IA-only role-visibility narrowing and
  complete-with-outcome at 100%; every page toggle hiding
  nav/Ctrl K/page, generic activity-log entries, and the original
  navy/gold palette, four areas, yellow mouse glow (`#ffcf3f`) and
  reduced-motion support verified intact. Diff against the
  pre-Batch-R backup is pure additions (972 added lines, 0 deleted
  lines).

## Batch S — court briefs, victim referrals, youth diversion, neighbourhood watch, business liaison, road safety (local only, not pushed)

Backup before Batch S: `../backups/index-pre-batchS-20261227.html`
(+ matching README backup). **Not pushed.** All six pages are
labelled fictional in-game (roleplay) tools; character names,
aliases and in-game references only — never real court matters,
victims, young people, businesses or contact details. Saving
follows the same aggregated model as earlier batches (Admin
records in shared state, other creators in their own profile
preferences, manager edits as latest-wins overrides), with
per-record role visibility. Court briefs and victim support
referrals are restricted to Leadership + Admin everywhere (nav,
Ctrl K, page, Overview, My Settings, mutations, example
records); the other four pages are open to all staff. Activity
log entries are generic (no subject names).

### Court Briefs / Case Files (new sidebar page, Leadership/Admin only)
- Roleplay brief builder: title, case reference (auto-generated
  `CB-…` or manual; duplicates blocked case-insensitively),
  defendant character, charges (one per line), court, mention
  date, officer in charge, prosecutor, status (Draft / In
  preparation / Ready for court / Filed / Adjourned / Finalised /
  Withdrawn), evidence and witness counts, facts summary,
  outcome and updates.
- Six-item completeness checklist (statement of facts, evidence
  list, witness list, exhibits logged, antecedents checked,
  brief served) with automatic percentage and meter; a brief
  must be 100% complete and have a mention date before it can be
  Ready for court or Filed; finalising requires an outcome.
- Mention-soon (next 7 days) and mention-date-passed flags,
  average-completeness stat, and a Brief summary view that
  assembles the whole case file as plain text. Hidden from IA
  and general staff everywhere, including example records.

### Victim Support Referrals (new sidebar page, Leadership/Admin only)
- Roleplay referral log: victim character alias, reference
  (auto-generated `VS-…`; duplicates blocked), support type
  (counselling, housing, financial, legal, medical, safety
  planning, family, other), agency, referred and follow-up
  dates, priority, status (Referred / Awaiting contact /
  Engaged / Completed / Declined / Closed), assigned officer,
  contact attempts and notes.
- Recorded consent is required before a referral can be saved;
  referred date cannot be in the future and follow-up cannot
  precede it. Log-contact-attempt action increments attempts
  and moves Referred → Awaiting contact; overdue follow-ups are
  flagged (stat card, pill, red edge, Ctrl K shortcut). Hidden
  from IA and general staff everywhere, including examples.

### Youth Diversion Programs (new sidebar page, all staff)
- Youth liaison / diversion tracker: young person character
  alias, program (caution, youth justice conference, mentoring,
  school liaison, community service, diversionary, other),
  status (Referred / Accepted / Active / Completed / Breached /
  Withdrawn), liaison officer, guardian character, in-game
  school, start/target dates, sessions total/completed with
  progress meter, notes, outcome and updates.
- Sessions completed cannot exceed sessions total; log-session
  action (blocked once full or closed, moves Referred/Accepted
  → Active); completing requires an outcome and fills sessions;
  completion-rate (of decided records) and sessions-delivered
  stats.

### Neighbourhood Watch (new sidebar page, all staff)
- Watch group directory: group name (duplicate active names
  blocked), in-game suburb, coordinator character, members,
  meeting cadence, status (Forming / Active / On hold /
  Disbanded), police liaison, last/next meeting dates, focus
  areas and notes.
- Log-meeting action with date (not future), attendance and
  notes, updating last/next meeting; overdue-meeting flag for
  active groups; total members and meetings-held stats;
  filter by status or suburb.

### Business Liaison (new sidebar page, all staff)
- Business liaison contacts: fictional business name, type
  (retail, hospitality, licensed premises, industrial, office,
  service station, other), contact character and role, in-game
  address, roleplay phone/email (email format validated),
  liaison officer, status (New / Active / On hold / Closed),
  last contact / next visit dates, concerns and notes.
- Duplicate business-at-address entries blocked; log-contact
  action records the visit (New → Active) and sets the next
  visit; overdue-visit flag with Ctrl K shortcut; licensed
  premises and contacted-in-last-30-days stats.

### Road Safety Campaigns (new sidebar page, all staff)
- Campaign planner with stats: title, focus (speeding, drink /
  drug driving, seatbelts, mobile phones, fatigue, pedestrian,
  cyclist, school zones, other), status (Planning / Active /
  Completed / Cancelled), lead, target audience, in-game
  location, start/end dates, budget vs spent (over-budget
  flag), description, results and updates.
- Enforcement stats per campaign — vehicles stopped,
  infringements, warnings, breath tests, people reached — with
  computed infringement rate (% of vehicles stopped) and cost
  per infringement; infringements cannot exceed vehicles
  stopped; completing requires a results summary. Header stats
  (active campaigns, total infringements, breath tests, reach,
  overall infringement rate, total spent) plus an
  infringements-by-focus breakdown with meters.

### Admin switches & integration
- Settings gains a "Court briefs, victim referrals, youth
  diversion, watch groups, business liaison & road safety
  (Admin only)" card with a show/hide toggle per page, record
  counts and quick links.
- Overview gains a Batch S summary card (court/victim counts
  only for Leadership/Admin; personal hide in My Settings),
  Ctrl K entries for all six pages (restricted pages only for
  eligible roles) plus court-mentions-soon, overdue victim
  follow-up and overdue business-visit shortcuts, a My
  Settings summary card and a Batch S What's New card.

### Testing (Batch S)
- `node --check` on extracted JS: passed. 31 Batch S inline
  handler functions referenced, zero missing (plus the 12
  generated `bsEdit*`/`bsDelete*` handlers).
- Headless harness: 9,954 checks passed — 111 pages × all 4
  areas × roles Admin/Editor/Viewer/IA/Leadership/Quota full
  `render()` (2,664 renders) with no court-brief or
  victim-referral example-record leaks to ineligible roles; the
  restriction matrix (nav, Ctrl K, page view, Overview, My
  Settings, mutations) for every role, the other four pages
  present for all roles and the Batch S settings card
  Admin-only; court incomplete-ready and finalise-without-
  outcome blocking, 100% completeness, duplicate case-ref
  blocking, brief summary and XSS escaping; victim consent
  requirement, auto reference, contact-attempt logging and
  overdue follow-up; youth sessions-over-total, stranger
  edit/session/delete blocking, creator-preferences saving,
  session overflow and complete-with-outcome; watch duplicate
  and future-meeting blocking and meeting logging; business
  email validation, duplicate blocking and log-contact
  New → Active; road infringements-over-stops blocking, 25%
  infringement rate, over-budget flag, stats rendering and
  complete-with-results; IA-only role-visibility narrowing;
  every page toggle hiding nav/Ctrl K/page; generic
  activity-log entries; and the original navy/gold palette,
  four areas, yellow mouse glow (`#ffcf3f`) and reduced-motion
  support verified intact. Diff against the pre-Batch-S backup
  is pure additions (1,043 added lines, 0 deleted lines).

## Batch T — cybercrime, graffiti, abandoned vehicles, noise, parking, school zones (local only, not pushed)

Backup before Batch T: `../backups/index-pre-batchT-20261227.html`
(+ matching README backup). **Not pushed.** All six pages are
labelled fictional in-game (roleplay) tools; character names,
aliases, fictional plates/handles and in-game references only —
never real victims, suspects, passwords, accounts, plates,
addresses or contact details. Saving follows the same aggregated
model as earlier batches (Admin records in shared state, other
creators in their own profile preferences, manager edits as
latest-wins overrides), with per-record role visibility.
Cybercrime / online safety reports are restricted to Leadership +
IA + Admin everywhere (nav, Ctrl K, page, Overview, My Settings,
mutations, example records); the other five pages are open to all
staff. Activity log entries are generic (no subject names).

### Cybercrime / Online Safety Reports (new sidebar page, Leadership/IA/Admin only)
- Roleplay online safety log: title, reference (auto-generated
  `CY-…`; duplicates blocked), type (scam/fraud, account
  compromise, online harassment, threats, impersonation, malware,
  online safety concern, other), platform, reporter character,
  fictional suspect handle, reported/follow-up dates, priority,
  status (Reported / Triaged / Investigating / Evidence preserved
  / Referred / Resolved / Closed), assigned officer, reported
  loss, description and outcome.
- Evidence-preserved and safety-advice flags with one-click
  Preserve evidence / Log safety advice actions; the
  "Evidence preserved" status requires the evidence tick,
  resolving/closing requires an outcome, future reported dates
  and follow-up-before-reported are rejected. Overdue follow-up,
  high/urgent, reported-loss and evidence-preserved-% stats.
  Hidden from general staff everywhere, including examples.

### Graffiti / Vandalism Reports + Cleanup Tracker (new sidebar page, all staff)
- Reports: title, in-game location/suburb, type, surface,
  reported date, priority, status (Reported / Assessed / Cleanup
  scheduled / Cleanup in progress / Cleaned / Closed), cleanup
  crew and scheduled date, estimate vs actual cost, area (m²),
  photo reference, repeat-location flag, description, outcome.
- Schedule-cleanup action (date + crew + estimate; scheduled
  statuses require both) and mark-cleaned action (required
  outcome + actual cost); duplicate open title-at-location
  blocked; overdue-cleanup flag with Ctrl K shortcut and
  cleaned-count / cleanup-cost stats.

### Abandoned Vehicle Reports (new sidebar page, all staff)
- Fictional plate (uppercased; duplicate open plate blocked),
  vehicle/colour, in-game location, first-seen / last-checked
  dates with days-unmoved counting, status (Reported / Tagged /
  Owner contacted / Tow booked / Towed / Claimed by owner /
  Closed), condition, hazard flag, owner-contact note, tow
  company/date and notes.
- Log-check action (sets last checked to today and tags a fresh
  report), mark-towed action (company + date required);
  unmoved-7+-days flag with Ctrl K shortcut, hazard and towed
  stats. Future first-seen and tow-before-first-seen rejected.

### Noise Complaints Log (new sidebar page, all staff)
- Complaints: title, in-game location/suburb, type (party,
  music, vehicle, construction, dog, commercial, alarm, other),
  reported date/time, status (Reported / Attended / Warning
  issued / Infringement issued / Resolved / Closed), priority,
  complainant and attending characters, repeat count, decibel
  reading (0–140), description, outcome and follow-up date.
- Log-attendance action (attended / warning / infringement with
  note and optional repeat increment) and resolve-with-outcome;
  repeat-location and overdue-follow-up flags, warning /
  infringement counts and average decibel reading stats.

### Parking Enforcement Register (new sidebar page, all staff)
- Records: reference (auto-generated `PK-…`; duplicates
  blocked), fictional plate (uppercased), offence (no stopping,
  school zone, disabled bay, expired meter, footpath/driveway,
  clearway, loading zone, other), in-game location, issued
  date/time, officer, fine, demerit points (0–12), status
  (Issued / Warning only / Paid / Disputed / Waived), due date,
  notes and outcome.
- Warning-only records must have a $0 fine and issued records a
  fine above $0; duplicate plate + date + offence blocked;
  mark-paid and waive-with-reason actions; overdue-fine flag
  with Ctrl K shortcut, outstanding/paid totals and a
  records-by-offence breakdown with meters.

### School Zone Patrol Planner (new sidebar page, all staff)
- Patrols: in-game school and crossing location, date, session
  (Morning / Afternoon / Both), start/end times, lead officer,
  team, status (Planned / Confirmed / Completed / Cancelled),
  vehicles observed, infringements, warnings, crossings
  assisted, notes and results.
- Duplicate school + date + session and lead-officer time
  overlap are blocked; end-before-start rejected;
  infringements + warnings cannot exceed vehicles observed;
  complete-patrol action captures counts and a required results
  summary. Today / missed flags with a Ctrl K shortcut and
  completed / infringement / crossings stats.

### Admin switches & integration
- Settings gains a "Cybercrime, graffiti, abandoned vehicles,
  noise, parking & school zones (Admin only)" card with a
  show/hide toggle per page, record counts and quick links.
- Overview gains a Batch T summary card (cybercrime count only
  for Leadership/IA/Admin; personal hide in My Settings),
  Ctrl K entries for all six pages (cybercrime only for eligible
  roles) plus overdue cybercrime follow-up, overdue cleanup,
  unmoved-vehicle, overdue parking fine and patrols-today
  shortcuts, a My Settings summary card and a Batch T What's
  New card.

### Testing (Batch T)
- `node --check` on extracted JS: passed. 37 Batch T inline
  handler functions referenced, zero missing (plus the 6
  generated `btDelete*` handlers).
- Headless harness: 5,809 checks passed — 117 pages × all 4
  areas × roles Admin/Editor/Viewer/IA/Leadership/Quota full
  `render()` (2,808 renders) with no cybercrime example-record
  leaks to ineligible roles; the cybercrime restriction matrix
  (nav, Ctrl K, page view, Overview, My Settings, mutations)
  for every role, the other five pages present for all roles
  and the Batch T settings card Admin-only; cybercrime IA
  creation in creator preferences with XSS escaping, auto
  reference, duplicate/future/evidence-status/resolve-outcome
  blocking and Leadership preserve-evidence / safety-advice
  overrides; graffiti duplicate and schedule-crew blocking,
  stranger edit/delete blocking, schedule and mark-cleaned with
  outcome/cost and overdue flag; abandoned plate uppercasing,
  duplicate-open blocking, tow-company requirement, log-check
  tagging, stranger tow blocking and mark-towed; noise decibel
  range, attendance with repeat increment and
  resolve-with-outcome; parking auto reference, duplicate
  plate/date/offence, warning-only $0 and points-range
  blocking, mark-paid, waive-with-reason and overdue flag;
  school end-time, duplicate-session and lead-overlap blocking,
  counts-over-vehicles and results requirements and completion;
  IA-only role-visibility narrowing; every page toggle hiding
  nav/Ctrl K/page; Admin shared saving; generic activity-log
  entries; and the original navy/gold palette, four areas,
  yellow mouse glow (`#ffcf3f`) and reduced-motion support
  verified intact. Diff against the pre-Batch-T backup is pure
  additions (1,101 added lines, 0 deleted lines).

## Batch U — public order, disaster log, hazard watch, animal control, auction, VIPS (local only, not pushed)

Backup before Batch U: `../backups/index-pre-batchU-20261227.html`
(+ matching README backup). **Not pushed.** All six pages are
labelled fictional in-game (roleplay) tools; character names,
aliases and in-game references only — never real events,
emergencies, warnings, animals, owners, buyers, volunteers or
contact details. The watch board is manual roleplay status only,
never live or official. Saving follows the same aggregated model
as earlier batches (Admin records in shared state, other creators
in their own profile preferences, manager edits as latest-wins
overrides), with per-record role visibility. Public order / major
events security planning is restricted to Leadership + Admin
everywhere (nav, Ctrl K, page, Overview, My Settings, mutations,
example records); the other five pages are open to all staff.
Activity log entries are generic (no subject names).

### Public Order & Major Events (new sidebar page, Leadership/Admin only)
- Roleplay security planner: title, reference (auto-generated
  `PO-…`; duplicates blocked), type (major sporting, concert /
  festival, protest / public assembly, parade, community event,
  VIP visit), in-game location, date and start/end times,
  expected crowd, risk, status (Draft / Planning / Approved /
  Active / Completed / Cancelled), event commander, teams
  (one per line), barriers / traffic, medical, communications
  and contingency plans, actual crowd, incidents and outcome.
- A plan must have a commander, at least one team, a barriers /
  traffic plan and a contingency before it can be Approved or
  Active (editor and Approve action); duplicate open
  title + date + location, end-before-start and negative /
  over-1,000,000 crowds are rejected; completing requires an
  outcome and captures actual crowd and incidents. Within-7-days,
  past-date and plan-incomplete flags plus upcoming / high-risk /
  expected-crowd stats. Hidden from IA and general staff
  everywhere, including example records.

### Disaster & Emergency Log (new sidebar page, all staff)
- Roleplay emergency management log: title, reference
  (auto-generated `EM-…`; duplicates blocked), type (bushfire,
  flood, storm, heatwave, earthquake, HAZMAT, power outage),
  in-game location, status (Monitoring / Activated / Responding /
  Recovery / Closed), severity, priority, incident controller,
  agencies (one per line), evacuation centre, started and review
  dates, people affected, resources, current situation, outcome
  and appended situation updates.
- Future started dates, review-before-started and negative
  affected counts are rejected; activated / responding entries
  need a controller; closing requires an outcome. Activate and
  Close actions, review-overdue flag with Ctrl K shortcut, and
  open / major / affected stats.

### Bushfire & Flood Watch (new sidebar page, all staff, manual status)
- Manual roleplay watch board: area, hazard (bushfire, flood,
  storm, heatwave, high wind), location detail, manual status
  (Advice / Watch / Watch and Act / Emergency Warning / All
  Clear), level (Low–Extreme), source note, issued and review
  dates and instructions, with appended status updates. The page
  is labelled "Not live, not official" — status is set by staff
  by hand and never pulled from any feed.
- Duplicate active area + hazard entries are blocked (update the
  existing entry instead); Emergency Warning requires
  instructions and a review date; review-before-issued is
  rejected. One-click Update status and All clear actions,
  severity sorting, review-overdue flags and warning stats.

### Animal Control & Rangers (new sidebar page, all staff)
- Roleplay ranger reports: title, reference (auto-generated
  `AN-…`; duplicates blocked), animal type (dog, cat, horse,
  livestock, wildlife), description, in-game location/suburb,
  reported date, status (Reported / Attending / Captured / At
  shelter / Reunited / Rehomed / Closed), priority, ranger,
  owner character, fictional microchip reference (auto-
  uppercased; duplicate open chips blocked), dangerous and
  injured flags and outcome.
- Future reported dates are rejected; captured / sheltered
  animals need an assigned ranger; reunited / rehomed / closed
  requires an outcome. Assign-to-me (Reported → Attending),
  mark-captured (ranger + captured/shelter + note) and resolve
  actions, plus open / dangerous / injured / shelter / reunited
  stats.

### Lost Property Auction (new sidebar page, all staff)
- Roleplay unclaimed property tracker: item, lot number
  (auto-generated `LP-…`; duplicates blocked), category, found
  location/date, storage, condition, status (Held for owner /
  Ready for auction / Listed / Sold / Unsold / Returned to
  owner / Disposed), reserve, starting bid, current bid and
  bidder, auction date, sold price, buyer character, notes and
  outcome.
- Future found dates and negative prices are rejected; listed
  items need an auction date and a starting bid above $0; sold
  items need a price, buyer and auction date; returned /
  disposed requires an outcome. List-for-auction, record-bid
  (must beat the current bid and meet the starting bid) and
  mark-sold (not below the current bid) actions, auction-soon /
  date-passed flags and total-raised stats.

### Volunteers (VIPS) (new sidebar page, all staff)
- Roleplay Volunteers in Policing roster: volunteer character,
  ID (auto-generated `VIP-…`; duplicates blocked, duplicate
  active names blocked), status (Active / On leave / Inactive /
  Retired), station/area, coordinator, joined date, skills,
  next shift date and duty, prior hours, notes and a per-
  volunteer shift log (date, hours, duty).
- Future joined dates and prior hours outside 0–10,000 are
  rejected. Log-shift action (date not future or before joining,
  hours above 0 and at most 24, duty required; retired
  volunteers cannot log or be scheduled) and schedule-shift
  action (not in the past). Total hours (prior + logged) with
  meter and 50/100-hour milestones, recent shifts, upcoming /
  missed-shift flags and active / total-hours / shifts stats.

### Admin switches & integration
- Settings gains a "Public order, disaster log, hazard watch,
  animal control, auction & VIPS (Admin only)" card with a
  show/hide toggle per page, record counts and quick links.
- Overview gains a Batch U summary card (event count only for
  Leadership/Admin; personal hide in My Settings), Ctrl K
  entries for all six pages (public order only for eligible
  roles) plus events-soon, overdue emergency review, Emergency
  Warning, dangerous-animal, auction-soon and VIPS-shift
  shortcuts, a My Settings summary card and a Batch U What's
  New card.

### Testing (Batch U)
- `node --check` on extracted JS: passed. 47 Batch U inline
  handler functions referenced, zero missing (including the 12
  generated `buEdit*`/`buDelete*` handlers).
- Headless harness: 3,644 checks passed — 123 pages × all 4
  areas × roles Admin/Editor/Viewer/IA/Leadership/Quota full
  `render()` (2,952 renders) with no public-order example-record
  leaks to ineligible roles; the public-order restriction matrix
  (nav, Ctrl K, page view, Overview, My Settings, mutations) for
  every role, the other five pages present for all roles and the
  Batch U settings card Admin-only; event creation in creator
  preferences with XSS escaping and reference uppercasing,
  duplicate reference / open-plan, end-before-start and negative
  crowd blocking, incomplete-plan approval blocking, approve →
  activate → complete with outcome/actuals and Admin shared
  saving; disaster auto reference, future/review/negative
  blocking, activation, stranger close/delete blocking and
  Leadership close via override; watch duplicate active
  area + hazard blocking, Emergency Warning instruction
  requirement, status update, all-clear and manual/not-official
  labelling; animal chip uppercasing and duplicate-open
  blocking, future-date blocking, assign-to-me, capture and
  resolve-with-outcome; auction auto lot, IA-only role-
  visibility narrowing, list / bid-must-beat-current / sell
  rules and sold/listed/future validation; VIPS auto ID,
  duplicate-name and future-joined blocking, shift date/hours/
  duty rules with hours totalling, scheduling and retired-
  volunteer blocking; every page toggle hiding nav/Ctrl K/page,
  Overview hide preference, generic activity-log entries, and
  the original navy/gold palette, four areas, yellow mouse glow
  (`#ffcf3f`) and reduced-motion support verified intact. Diff
  against the pre-Batch-U backup is pure additions (1,194 added
  lines, 0 deleted lines).

## Batch V — chaplaincy, diversity, reconciliation, sustainability, charity, social club (local only, not pushed)

Backup before Batch V: `../backups/index-pre-batchV-20261227.html`
(+ matching README backup). **Not pushed.** All six pages are
labelled fictional in-game (roleplay) tools; character names,
aliases and in-game references only — never real personal, health,
cultural or financial details, and never real donations or
payments. Saving follows the same aggregated model as earlier
batches (Admin records in shared state, other creators in their
own profile preferences, manager edits as latest-wins overrides),
with per-record role visibility. Chaplaincy / peer support
requests are confidential — each request is visible only to its
creator and Leadership + Admin everywhere (page list, Overview,
My Settings, Ctrl K counts, mutations, example records); the page
stays in nav/Ctrl K so any staff member can make a request and
see their own. The other five pages are open to all staff.
Activity log entries are generic (no names or request details).

### Chaplaincy & Peer Support (new sidebar page, confidential)
- Confidential roleplay support requests: title, reference
  (auto-generated `CH-…`; duplicates blocked), type (chaplaincy,
  peer support, welfare check-in, critical incident debrief,
  family support, referral, other), requester character, station,
  requested/preferred/follow-up dates, preferred in-game contact
  method, priority, status (Requested / Assigned / Contacted /
  Scheduled / Completed / Closed / Withdrawn), assigned supporter,
  brief notes and outcome.
- A confidentiality acknowledgement (fictional details only,
  creator + Leadership/Admin visibility) is required before
  saving; future requested dates and preferred/follow-up dates
  before the requested date are rejected; assigned/scheduled
  requests need a named supporter; completing/closing requires
  an outcome; duplicate open requester + type is blocked.
- Leadership/Admin assign-to-me, log-contact (status, supporter,
  follow-up, brief note) and close-with-outcome actions;
  follow-up-overdue flag with a Ctrl K shortcut (counts only ever
  cover requests the viewer may see). Labelled as not a real
  crisis or counselling service. General staff see only their
  own requests, including in stats; the example request never
  leaks to them.

### Diversity & Inclusion (new sidebar page, all staff)
- Initiatives tracker: title, reference (auto-generated `DI-…`;
  duplicates blocked), focus (recruitment & retention,
  accessibility, gender equity, cultural diversity, LGBTQIA+
  inclusion, disability inclusion, youth engagement, other),
  status (Proposed / Planning / Active / On hold / Completed /
  Cancelled), lead, sponsor, start/target dates, budget vs spent
  (over-budget flag), participants, progress % with meter, goals,
  milestones (one per line) and outcome.
- Progress must be 0–100 and target cannot precede start;
  duplicate open titles blocked; completing requires an outcome
  and sets progress to 100%. Update-progress action (progress,
  participants, spent, required note; Proposed/Planning moves to
  Active), past-target flag with Ctrl K shortcut, and open /
  active / participants / spent / average-progress stats.

### Reconciliation & Culture (new sidebar page, all staff)
- Cultural events planner: title, reference (auto-generated
  `RC-…`; duplicates blocked), type (NAIDOC Week, National
  Reconciliation Week, National Sorry Day reflection, cultural
  awareness training, community yarning circle, Acknowledgement /
  Welcome ceremony, other), date and start/end times, in-game
  location, organiser, cultural advisor / Elder character,
  status (Planning / Confirmed / Completed / Cancelled), expected
  vs actual attendance, budget vs spent, description, cultural
  protocol notes and outcome.
- End-before-start and negative figures rejected; confirmed
  events need an organiser and location; duplicate open
  title + date + location blocked; completing requires an outcome
  and captures actual attendance and final spend. Confirm action,
  within-14-days flag with Ctrl K shortcut, and upcoming /
  confirmed / completed-attendance stats.

### Sustainability Tracker (new sidebar page, all staff)
- Monthly station entries: in-game station, period (YYYY-MM),
  status (Draft / Reported / Verified), reported by, recycling
  kg, landfill kg, energy kWh, solar kWh, water kL, recycling
  target %, green initiatives and notes, with computed recycling
  rate, solar share and target-met / below-target flags.
- Duplicate station + period blocked (edit the existing entry);
  future periods, negative figures, solar above energy use and
  reported entries with no waste figures are rejected; only
  Leadership/Admin can verify an entry (editor and Verify
  action). Header stats (total recycling, overall rate, energy,
  solar, below-target count) plus a recycling-by-station
  breakdown with meters and a below-target Ctrl K shortcut.

### Charity Fundraising (new sidebar page, all staff)
- Campaigns: title, reference (auto-generated `CF-…`; duplicates
  blocked), fictional charity, cause category, status (Planning /
  Active / Completed / Cancelled), lead, start/end dates, goal,
  opening amount raised, description, outcome and a donations
  list (date, donor character or anonymous, amount, in-game
  method, note) with recent donations shown per campaign.
- Donations total across all campaigns in the header stats (and
  Overview / My Settings), per-campaign raised vs goal with
  progress meter, % of goal, amount to go and goal-reached flag.
  Any staff member who can see a campaign can record a fictional
  donation (amount above $0, date not in the future); active
  campaigns need a goal above $0; duplicate open title + charity
  blocked; completing requires an outcome and reports the final
  total. Ending-within-7-days flag with Ctrl K shortcut.

### Staff Social Club (new sidebar page, all staff)
- Social events: title, reference (auto-generated `SC-…`;
  duplicates blocked), type (BBQ / picnic, trivia, sporting,
  family day, social fundraiser, end-of-year function, other),
  date and start/end times, in-game location, organiser, status
  (Planning / Open for RSVP / Confirmed / Completed / Cancelled),
  capacity (0 = unlimited), cost per person, budget, spent,
  description, outcome and an RSVP list (character, Going / Maybe
  / Declined, guests, fictional amount paid, note).
- Any staff member who can see an event can RSVP; re-RSVPing
  under the same character name updates the existing RSVP, and
  Going + guests cannot exceed capacity. Funds per event
  (payments in, spent, net) with header stats for payments in,
  total spent and club funds net; completing requires an outcome
  and final spend, after which RSVPs close. Within-7-days flag
  with Ctrl K shortcut.

### Admin switches & integration
- Settings gains a "Chaplaincy, diversity, reconciliation,
  sustainability, charity & social club (Admin only)" card with a
  show/hide toggle per page, record counts (including the charity
  donations total) and quick links.
- Overview gains a Batch V summary card (support-request count
  covers only requests the viewer may see; personal hide in My
  Settings), Ctrl K entries for all six pages plus overdue
  support follow-up, past-target initiative, cultural-events-
  soon, below-target station, charity-ending-soon and social-
  events-soon shortcuts, a My Settings summary card and a Batch V
  What's New card.

### Testing (Batch V)
- `node --check` on extracted JS: passed. 40 Batch V inline
  handler functions referenced, zero missing (plus the 6
  generated `bvDelete*` handlers).
- Headless harness: 8,482 checks passed — 129 pages × all 4
  areas × roles Admin/Editor/Viewer/IA/Leadership/Quota full
  `render()` (3,096 renders) with no chaplaincy example-record
  leaks to ineligible roles; the chaplaincy confidentiality
  matrix (nav, Ctrl K, page view, Overview, My Settings,
  mutations) for every role, the other five pages present for
  all roles and the Batch V settings card Admin-only; chaplaincy
  creation in creator preferences with XSS escaping, auto
  reference, consent / date-order / duplicate-open blocking,
  stranger (IA) view/edit/delete/assign/update blocking, and
  Leadership assign → log contact → close-with-outcome via
  override visible back to the creator; diversity date/progress
  blocking, stranger edit/progress/delete blocking, progress
  update moving Planning → Active, complete-with-outcome at
  100%, IA-only role-visibility narrowing and Admin shared
  saving; reconciliation end-time and confirmed-location
  blocking, soon flag, confirm and complete with actual
  attendance; sustainability 75% recycling rate and 25% solar
  share, solar-over-energy, duplicate station + period and
  future-period blocking, Leadership-only verification and the
  per-station breakdown; charity stranger donation (zero/future
  blocked), donations totalling to 50% then goal reached,
  complete-with-outcome and donate-after-complete blocking;
  social club stranger RSVP with guests, capacity blocking,
  RSVP replacement freeing places, payments-in / net club funds
  and complete-with-outcome closing RSVPs; every page toggle
  hiding nav/Ctrl K/page, Overview hide preference, generic
  activity-log entries, and the original navy/gold palette, four
  areas, yellow mouse glow (`#ffcf3f`) and reduced-motion
  support verified intact. Diff against the pre-Batch-V backup
  is pure additions (1,239 added lines, 0 deleted lines).

## Batch W — innovation Kanban, risk register, audit & findings, policy review, grants, partnerships/MOUs (local only, not pushed)

Backup before Batch W: `../backups/index-pre-batchW-20261227.html`
(+ matching README backup). **Not pushed.** All six pages are
labelled fictional in-game (roleplay) tools; character names,
fictional organisations and in-game references only — never real
personal, financial or organisational details, and never real
grants, audits or agreements. Saving follows the same aggregated
model as earlier batches (Admin records in shared state, other
creators in their own profile preferences, manager edits as
latest-wins overrides), with per-record role visibility. The
organisational risk register is restricted to Leadership + Admin
everywhere (nav, Ctrl K, page view, Overview, My Settings,
mutations, example records); the other five pages are open to all
staff. Activity log entries are generic (no names or record
details).

### Innovation Board (new sidebar page, all staff)
- Improvement projects Kanban with six columns — Ideas, Assessing,
  Approved, In Progress, Testing, Done. Cards are draggable between
  columns (HTML5 drag-and-drop with drop highlighting) and also have
  ◀ Move / Move ▶ buttons for touch and keyboard users; moving is
  limited to the creator, Leadership or Admins, and every move is
  recorded in the project updates.
- Projects: title, reference (auto-generated `IN-…`; duplicates
  blocked), category, column, priority, owner, sponsor, impact,
  effort, proposed/target dates, fictional budget, description,
  expected benefit and outcome. Future proposed dates, target
  before proposed, negative budgets, duplicate open titles,
  ownerless in-progress projects and Done without an outcome are
  all rejected (including via drag-and-drop).
- Any staff member who can see a project can ♥ support it (toggles);
  cards sort by supporters within a column. Stats for ideas waiting,
  in progress/testing, done, past-target, total supporters and open
  budget; past-target flag with a Ctrl K shortcut.

### Risk Register (new sidebar page, Leadership + Admin only)
- Organisational risks: title, reference (auto-generated `RK-…`;
  duplicates blocked), category, owner, area/station, identified
  date, status (Open / Mitigating / Monitoring / Escalated /
  Accepted / Closed), inherent and residual likelihood ×
  consequence (1–5 each) with computed scores and Low / Medium /
  High / Extreme bands, controls, treatment plan, review date and
  outcome / acceptance rationale.
- Residual score above inherent, future identified dates, review
  before identified, duplicate open title + category and closing /
  accepting without a rationale are rejected. Band summary stats
  (Extreme/High/Medium/Low residual), review-overdue flag with a
  Ctrl K shortcut, and Review risk (residual scores, status, next
  review, required note), Escalate and Close / accept actions.
  General staff never see the page, its counts or its examples.

### Audit Schedule (new sidebar page, all staff)
- Audits: title, reference (auto-generated `AU-…`; duplicates
  blocked), type, area/station, lead auditor, scheduled and report
  due dates, status (Scheduled / In Progress / Fieldwork Complete /
  Report Issued / Closed / Cancelled), rating, scope and outcome,
  each with an embedded findings list.
- Findings tracker: add findings (auto `F-001` refs, severity
  Low–Critical, owner, due date, agreed action; duplicate open
  titles blocked), update findings (status, due date, required
  progress note) and close findings as Implemented/Closed with a
  required closure/evidence note. A combined findings tracker below
  the schedule lists every finding across visible audits, overdue
  first. Issue-report action (rating + summary required); an audit
  cannot close while findings are open, and closing requires a
  rating and outcome. Stats for audits within 30 days, in progress,
  open/overdue/high-critical findings, plus an overdue-findings
  Ctrl K shortcut.

### Policy Review Cycle (new sidebar page, all staff)
- Policies: title, reference (auto-generated `PO-…`; duplicates
  blocked), category, owner, approver, version, status (Draft /
  Under Review / Consultation / Pending Approval / Current /
  Superseded / Archived), effective, last-review and next-review
  dates, review cycle (6–36 months), summary, change notes and
  approval note.
- Computed due-within-30-days and review-overdue flags (with day
  counts and a Ctrl K shortcut); next review must follow last
  review, last review cannot be future-dated, Current policies need
  an approver and approval note, duplicate open titles blocked.
  Start-review action (Under Review / Consultation with a required
  note) and Approve & reset cycle (version bump suggested, approver
  and note required, stamps today as last review and schedules the
  next review one cycle out).

### Grant Applications (new sidebar page, all staff)
- Applications: title, reference (auto-generated `GR-…`;
  duplicates blocked), fictional funder, program/round, lead
  applicant, amounts requested / approved / co-contribution /
  spent, status (Researching / Drafting / Submitted / Under
  Assessment / Approved / Declined / Acquitting / Completed /
  Withdrawn), open, closing, submitted, decision and acquittal-due
  dates, purpose, reporting requirements and outcome.
- Approved above requested, submitted after closing or in the
  future, decision before submitted, acquittal before decision,
  approved without an amount and declined/completed without an
  outcome are rejected; duplicate open title + funder blocked.
  Mark-submitted, record-decision (approve with amount and
  acquittal date, or decline with a required outcome note) and
  complete-acquittal (final spent + outcome) actions, spent-vs-
  approved meter, closing-within-14-days and acquittal-overdue
  flags, requested/approved totals and a Ctrl K shortcut.

### Partnerships & MOUs (new sidebar page, all staff)
- Agreements: fictional partner organisation, title, reference
  (auto-generated `MOU-…`; duplicates blocked), type (MOU,
  partnership / service agreement, sponsorship, community
  partnership, other), status (Proposed / Negotiating / Drafting /
  Active / Renewal Due / Suspended / Expired / Ended), partner
  contact, internal lead, signed/start/expiry/review dates,
  fictional value, purpose, obligations and outcome.
- Expiry must follow start, signed cannot be future-dated, review
  must fall within the term, Active needs a signed date,
  expired/ended need an outcome, and duplicate open partner + type
  is blocked. Sign & activate, Renew (new expiry must extend the
  term, required note, back to Active) and End actions;
  expiring-within-60-days and review-within-30-days flags, active
  value total and a Ctrl K shortcut.

### Admin switches & integration
- Settings gains an "Innovation, risk, audit, policy, grants &
  partnerships (Admin only)" card with a show/hide toggle per page,
  record counts (including open findings and grants approved total)
  and quick links.
- Overview gains a Batch W summary card (risk count only for
  Leadership/Admin; personal hide in My Settings), Ctrl K entries
  for the pages each role may see plus past-target project,
  risk-review-overdue (Leadership), overdue-finding,
  policy-review-overdue, grant-closing-soon and
  partnership-expiring-soon shortcuts, a My Settings summary card
  and a Batch W What's New card.

### Testing (Batch W)
- `node --check` on extracted JS: passed. 55 Batch W inline
  handler functions referenced, zero missing (plus the 6 generated
  `bwDelete*` handlers).
- Headless harness: 3,435 checks passed — 136 pages × all 4 areas
  × roles Admin/Editor/Viewer/IA/Leadership/Quota full `render()`
  (3,264 renders) with no risk-register example-record leaks to
  ineligible roles; the risk restriction matrix (nav, Ctrl K, page
  view, Overview, My Settings, mutations) for every role, the other
  five pages present for all roles and the Batch W settings card
  Admin-only; innovation creation in creator preferences with XSS
  escaping and auto reference, duplicate-open and future-date
  blocking, stranger support but stranger move blocking, move
  buttons, drag-and-drop (including Done-without-outcome blocking),
  IA-only role-visibility narrowing and Admin shared saving; risk
  scoring and bands, residual-above-inherent blocking, review
  lowering residual, escalate and accept-with-rationale; audit
  date-order blocking, finding creation moving the audit to In
  Progress, overdue computation, close-audit blocked by open
  findings, finding update/close with evidence, stranger finding
  blocking, issue report and close; policy overdue computation,
  date-order blocking, start review, version bump and approve
  resetting the cycle 12 months out; grant closing-soon flag,
  approved-above-requested and submit-after-closing blocking,
  stranger decision blocking, Leadership decision via override
  visible back to the creator, and acquittal completion;
  partnership duplicate partner + type blocking, sign-and-activate,
  renew-must-extend and end-with-outcome; every page toggle hiding
  nav/Ctrl K/page, Overview hide preference, generic activity-log
  entries, and the original navy/gold palette, four areas, yellow
  mouse glow (`#ffcf3f`) and reduced-motion support verified
  intact. Diff against the pre-Batch-W backup is pure additions
  (1,419 added lines, 0 deleted lines).

## Batch X — fleet servicing & defects, radio/comms & blackspots, supplies & reorder alerts, cleaning roster & inspections, grounds maintenance, archive retention (local only, not pushed)

Backup before Batch X: `../backups/index-pre-batchX-20261227.html`
(+ matching README backup). **Not pushed.** All six pages are
labelled fictional in-game (roleplay) tools; character names,
fictional callsigns / serials / suppliers and in-game references
only — never real personal, vehicle, equipment or organisational
details, and never real records or retention decisions. Saving
follows the same aggregated model as earlier batches (Admin
records in shared state, other creators in their own profile
preferences, manager edits as latest-wins overrides), with
per-record role visibility. The archive / records retention
tracker is restricted to Leadership + Admin everywhere (nav,
Ctrl K, page view, Overview, My Settings, mutations, example
records); the other five pages are open to all staff. Activity
log entries are generic (no names or record details).

### Fleet Servicing (new sidebar page, all staff)
- Vehicles: callsign/title, reference (auto-generated `FL-…`;
  duplicates blocked), type, in-game station, fictional plate,
  status (In service / In workshop / Off road / Retired),
  odometer, last/next service dates and kilometres, service
  interval (months + km), fictional workshop and notes, each
  with an embedded defect list.
- Computed service-overdue (date or km) and due-soon (within
  30 days or 1,000 km) flags. Defects carry priority
  (Low / Medium / High / Critical), status, reporter, due date
  and resolution, listed open-first by priority; Critical
  defects flag the vehicle to keep off road. Any staff member
  who can see a vehicle can report a defect; resolving needs a
  resolution note. Complete-service action (date, km, workshop,
  required note) returns the vehicle to In service and
  reschedules the next service by its interval. Date-order,
  odometer-below-last-service, duplicate callsign/reference
  and duplicate open defect are rejected. Stats for in-service,
  overdue, due-soon, open/critical/past-due defects, plus a
  Ctrl K fleet-alert shortcut.

### Radio & Comms (new sidebar page, all staff)
- Equipment register: item, reference (auto `RD-…`), type
  (portable / vehicle / base / repeater / antenna / battery /
  headset / other), fictional serial (duplicate active serials
  blocked), in-game location, assigned character/place, status
  (In service / Spare / Faulty / In repair / Lost (roleplay) /
  Retired), channel/talkgroup, last/next test dates, battery
  health % with meter and notes (required when Faulty or Lost).
- Anyone who can see an item can report a fault (marks it
  Faulty); log-test action (pass returns to service and
  schedules the next test 6 months out, fail marks Faulty) and
  return-to-service for creator/Leadership/Admin. Test-overdue
  flags in the list and stats.
- Coverage blackspots log on the same page: in-game location,
  reference (auto `BS-…`), severity (No / Poor / Intermittent
  coverage), area, channel affected, reporter and date, status
  (Open / Investigating / Workaround in place / Resolved),
  report count, workaround, notes and resolution. Anyone can
  add a report to an open blackspot (duplicate locations are
  blocked with a pointer to add a report instead); resolving
  requires how coverage was fixed. No-coverage Ctrl K shortcut.

### Station Supplies (new sidebar page, all staff)
- Inventory items: name, reference (auto `SP-…`), category,
  store location, unit, qty on hand, reorder level, reorder
  qty, fictional unit cost, fictional supplier, last-counted
  date and notes, with computed In stock / Low stock /
  Out of stock state, stock value and a level meter.
- Reorder alerts card lists every low/out item with suggested
  order quantity (reorder qty plus shortfall) and estimated
  cost, flagging anything already on order. Adjust-stock
  (+/− with required reason, cannot go below zero),
  mark-ordered (qty + expected date) and receive-delivery
  (cannot exceed qty on order; clears the order and the alert)
  actions for creator/Leadership/Admin. Duplicate
  item + location, negative figures and future count dates are
  rejected. Stats for items, low/out alerts, orders in transit,
  stock value and reorder cost estimate, plus a Ctrl K
  reorder-alert shortcut.

### Cleaning Roster (new sidebar page, all staff)
- Roster entries: name, reference (auto `CL-…`), zone, in-game
  station, assigned character/team, frequency (Daily / Weekly /
  Fortnightly / Monthly), day/time, status (Active / Paused),
  last-cleaned and next-due dates, a checklist (one item per
  line) and notes, with embedded inspection history.
- Overdue and due-within-2-days flags. Anyone who can see an
  entry can mark it cleaned, which stamps today, counts the
  completion and advances the next due date by its frequency.
  Record-inspection action (creator/Leadership/Admin) scores
  0–100% graded Pass (85+) / Needs attention (70–84) / Fail
  (<70), with notes required below 85%; average and last
  scores with a meter, recent inspections, and header stats
  for active entries, overdue/due-soon cleans, completions,
  inspections and average score. Duplicate zone + station +
  title, future last-cleaned and next-due-before-last-cleaned
  are rejected, plus an overdue Ctrl K shortcut.

### Grounds Maintenance (new sidebar page, all staff)
- Jobs: title, reference (auto `GM-…`), type (lawn/gardens,
  trees, paths/carpark, fencing/gates, irrigation, outdoor
  lighting, signage, other), in-game location, status
  (Scheduled / In progress / Completed / Deferred / Cancelled),
  priority, assigned character/team, scheduled date, recurrence
  (None / Weekly / Monthly / Quarterly / Seasonal), last-done
  and next-due dates, fictional contractor, fictional cost,
  description and outcome.
- Overdue and due-within-14-days flags. Completing a recurring
  job records the outcome/cost and reschedules it one cycle
  out; one-off jobs close as Completed (outcome required
  either way). Defer action needs a later future date and a
  reason. Duplicate open title + location, negative costs and
  future last-done dates are rejected. Stats for open/overdue/
  due-soon/in-progress/completed jobs and logged cost, plus an
  overdue Ctrl K shortcut.

### Archive & Retention (new sidebar page, Leadership + Admin only)
- Record sets: title, reference (auto `AR-…`), category,
  in-game area, custodian character, fictional box/location
  ref, volume, status (Active / Review due / On hold /
  Approved for disposal / Disposed / Transferred to archive),
  sensitivity, records-from date, retention years,
  retention-until date, hold reason, notes and disposal note.
- Retention-due-within-90-days and past-retention flags.
  Place/release hold (reason required; holds block disposal
  approval), approve disposal (approval note required, doubling
  as the override reason before retention ends), record
  disposal/transfer (only from Approved, note/authority
  required) and extend-retention (new date must extend the
  current one, reason required) actions. Duplicate
  title + custodian, retention-before-records, hold without a
  reason and disposed without a note are rejected. General
  staff never see the page, its counts or its examples.

### Admin switches & integration
- Settings gains a "Fleet, comms, supplies, cleaning, grounds
  & archive (Admin only)" card with a show/hide toggle per
  page, record counts (overdue services, critical defects,
  faulty comms, open blackspots, reorder alerts, overdue
  cleans and grounds jobs, record sets past retention) and
  quick links.
- Overview gains a Batch X summary card (archive count only
  for Leadership/Admin; personal hide in My Settings), Ctrl K
  entries for the pages each role may see plus fleet-alert,
  no-coverage-blackspot, reorder-alert, overdue-clean,
  overdue-grounds and past-retention (Leadership) shortcuts, a
  My Settings summary card and a Batch X What's New card.

### Testing (Batch X)
- `node --check` on extracted JS: passed. 58 Batch X inline
  handler functions referenced, zero missing (plus the 7
  generated `bxEdit*`/`bxDelete*` handler pairs).
- Headless harness: 5,802 checks passed — 141 pages × all 4
  areas × roles Admin/Editor/Viewer/IA/Leadership/Quota full
  `render()` (3,384 renders) with no archive example-record
  leaks to ineligible roles; the archive restriction matrix
  (nav, Ctrl K, page view, Overview, My Settings, mutations)
  for every role, the other five pages present for all roles
  and the Batch X settings card Admin-only; fleet creation in
  creator preferences with XSS escaping, auto reference,
  due-soon computation, duplicate-callsign and date-order
  blocking, stranger (IA) critical-defect reporting with
  keep-off-road flag, stranger resolve blocking, creator
  resolve and complete-service advancing date + km, IA-only
  role-visibility narrowing and Admin shared saving; radio
  duplicate-serial and battery-over-100 blocking, stranger
  fault report and test-pass return to service; blackspot
  duplicate blocking, stranger add-report increment and
  resolve-with-note; supplies low-stock alert with suggested
  order quantity, adjust-below-zero and stranger-adjust
  blocking, order, over-receive blocking and delivery clearing
  the alert; cleaning overdue flag, stranger mark-cleaned
  advancing the weekly roster, inspection note requirement
  below 85% and 92% Pass average; grounds defer-to-earlier
  blocking, valid deferral, recurring completion rescheduling
  91 days out and one-off outcome requirement; archive viewer
  creation blocking, Leadership creation past retention, hold
  blocking disposal approval, release, extend-must-extend
  blocking, approve and record disposal; every page toggle
  hiding nav/Ctrl K/page, Overview hide preference, generic
  activity-log entries, and the original navy/gold palette,
  four areas, yellow mouse glow (`#ffcf3f`) and reduced-motion
  support verified intact. Diff against the pre-Batch-X backup
  is pure additions (1,442 added lines, 0 deleted lines).

## Batch Y — final creative batch (local only, not pushed)
Six more roleplay-only pages, all labelled fictional in-game tools
(character names and in-game references only; activity log entries
are generic). Same saving model as earlier batches: Admin-created
records save in shared state, other creators save in their own
profile preferences and records are aggregated across accounts,
with latest-wins overrides for edits to someone else's record.
Navy/gold palette, the four areas (General Staff, IA, Leadership,
Quota), yellow mouse glow, admin-only settings, per-record role
visibility and reduced-motion support are preserved.

### Shift Bidding (new sidebar page, all staff)
- Overtime / extra-shift postings: title, reference (auto `OT-…`),
  type (overtime, extra shift, event duty, backfill, special
  operation, other), date, start/end times with computed hours,
  in-game station, role needed, spots, fictional points, bid
  deadline, status (Open for bids / Closed / Awarded / Cancelled)
  and notes, with an awarded-spots meter.
- Anyone who can see a posting can place one bid (optional note)
  and withdraw it while pending; duplicate bids are blocked.
  Creator/Leadership/Admin award or decline pending bids; spots
  cannot be over-awarded and a fully awarded shift closes itself
  as Awarded. Close/reopen bidding actions. Past shift dates,
  deadlines after the shift, end-before-start, spot/point ranges,
  duplicate references and duplicate open title+date are rejected.
  Stats for open shifts, pending bids, awarded spots, my bids and
  bidding closing within 2 days, plus a Ctrl K closing-soon
  shortcut.

### Course Catalogue (new sidebar page, all staff)
- Training courses: title, reference (auto `CRS-…`), category,
  instructor character, in-game location, start/end dates,
  capacity, enrol-by deadline, status, prerequisites and
  description, with a seats-filled meter.
- Enrol while seats remain; when full, joining puts you on the
  waitlist with a visible queue position. Withdrawing (or a
  manager removing/completing an enrolment, or capacity being
  increased) automatically promotes the longest-waiting person.
  Duplicate enrolments are blocked; creator/Leadership/Admin mark
  completions and remove enrolments. End-before-start,
  enrol-by-after-start, capacity ranges, capacity below current
  enrolments, duplicate references and duplicate open
  title+start-date are rejected. Stats for open courses,
  enrolled, waitlisted, completions and my enrolments, plus a
  Ctrl K seats-available shortcut.

### Exams & Assessments (new sidebar page, results restricted)
- Scheduling: title, reference (auto `EX-…`), type (written,
  practical, scenario, fitness, oral board, other), subject,
  date/time, duration, places, in-game location, examiner
  character, pass mark %, status and notes. Staff register and
  withdraw; registration closes when full or past the date.
- Results are restricted: only Leadership/Admin can record or
  release results, and only they see all results (score, %,
  grade HD/D/C/P, pass/fail against the pass mark, feedback,
  released state). A candidate sees only their own result, and
  only once released (matched by account email entered by
  Leadership). Everyone else sees no results and no result
  counts, in the page, Overview, My Settings, Ctrl K (unreleased
  count is Leadership-only) and the end-of-year report (pass rate
  is Leadership-only, otherwise shown as restricted). Duplicate
  results per candidate, invalid emails and out-of-range scores
  are rejected; activity log entries never include results.

### Conferences & Seminars (new sidebar page, all staff)
- Attendance log: title, reference (auto `CF-…`), type
  (conference, seminar, workshop, webinar, symposium), fictional
  organiser, in-game location, start/end dates, fictional CPD
  hours, fictional cost per person, status and notes.
- Staff register and withdraw; creator/Leadership/Admin mark
  each registration Attended or Absent. Stats for registrations
  open, completed events, attendances logged, my fictional CPD
  hours and fictional attendance cost. End-before-start, future
  events marked Completed, CPD/cost ranges, duplicate references
  and duplicate title+date are rejected.

### Research Library (new sidebar page, Admin-curated)
- Articles: title, reference (auto `RL-…`), category, fictional
  author, published date, summary, body, optional https source
  link, tags, status (Published / Draft / Archived) and a
  featured flag that sorts articles to the top.
- Only Admins create, edit, publish, feature or delete articles;
  drafts are visible to Admins only (page, counts, Ctrl K).
  Everyone else reads published/archived articles (per-article
  role visibility still applies), marks them read/unread and
  votes helpful, with read/helpful counts. Future published
  dates, missing summaries, non-https links, duplicate
  references and duplicate titles are rejected.

### End-of-Year Report (new sidebar page, Leadership-built)
- Report builder: title, reference (auto `EOY-…`), year,
  prepared-by character, status (Draft / Final), introduction,
  highlights, challenges and outlook. Drafts are
  Leadership/Admin only; final reports are shared per role
  visibility. One final report per year; finalising requires an
  introduction; reports can be reopened as drafts.
- The preview auto-generates "Year in numbers" statistics for
  the chosen year from across the portal: staff directory total
  and per-area counts, accounts, staff actions, activity entries,
  announcements, news, polls, events, training modules, SOPs,
  pages, overtime shifts/spots awarded, courses/enrolments/
  completions, exams/registrations, exam results and pass rate
  (Leadership/Admin only — restricted otherwise), conferences/
  attendances/fictional CPD hours and published research.
- Printable: Print report prints just the report document
  (sidebar, top bar, buttons and lists hidden), plus Copy text
  and Download .txt of the same auto-generated report.

### Admin switches & integration
- Settings gains a "Shift bidding, courses, exams, conferences,
  research & end-of-year report (Admin only)" card with a
  show/hide toggle per page, record counts and quick links.
- Overview gains a Batch Y summary card (personal hide in
  My Settings), Ctrl K entries for the six pages plus
  bids-closing, course-seats and unreleased-results (Leadership)
  shortcuts, a My Settings summary card and a Batch Y What's New
  card.

## Overall QA pass (with Batch Y, local only)
- Duplicate page names: none. The Admin sidebar lists 147 pages
  with no duplicates, and the 133 `state.page` view routes have
  no duplicates (core pages are routed by the base view).
  Batch Y page names (Shift Bidding, Course Catalogue, Exams &
  Assessments, Conferences & Seminars, Research Library,
  End-of-Year Report) do not collide with any existing page.
- Toggles: 153 admin `show…` switches, no duplicate flag names.
  Every toggle was flipped off headlessly and verified to change
  the sidebar, Ctrl K, Overview, My Settings or Settings output;
  `showTopBar` (which only affects the full-page chrome) was
  verified separately against a full `render()`. All 153 work.
  Each Batch Y toggle hides its nav entry and Ctrl K entry,
  shows a disabled message on the page, and restores cleanly.
- Inline handlers: 1,006 distinct handler functions referenced
  from markup, zero missing definitions.
- Headless harness: 90 checks passed — 147 pages × all 4 areas
  × roles Admin/Editor/Viewer/IA/Leadership/Quota full `render()`
  (3,528 renders) with no archive or report-draft example leaks
  to ineligible roles; shift bidding creation in shared state
  with XSS escaping, bid/duplicate/withdraw, stranger-award
  blocking, award filling and auto-closing, close/reopen and
  validation; course enrolment, waitlisting when full,
  duplicate blocking, waitlist promotion on withdraw and
  completion marking; exam registration, Leadership-only result
  recording, unreleased/own-released/stranger result visibility
  matrix, duplicate-result blocking, release toggling and
  pass-rate redaction; conference registration and attendance
  marking permissions; research Admin-only curation, draft
  hiding, https-link validation, publish, read/helpful toggles
  and delete blocking; report Leadership-only building, draft
  hiding, auto statistics, finalise/share, print, copy and
  pass-rate restriction; every Batch Y toggle, role-visibility
  narrowing, Overview hide preference, and the original
  navy/gold palette, four areas, yellow mouse glow (`#ffcf3f`)
  and reduced-motion support verified intact.
  `node --check` on the extracted JS passed. Diff against the
  pre-Batch-Y backup is pure additions (1,199 added lines,
  0 deleted lines).

## ⚠️ File size warning
`index.html` is now 2,346,144 bytes (about 2.24 MiB; roughly
512 KB gzipped) and this README is about 195 KB. That is the
accumulated result of Batches 11–14 and A–Z in one single file.

- It is nowhere near GitHub's limits (warnings start at 50 MB,
  pushes are blocked at 100 MB per file) and GitHub Pages serves
  it gzipped, so publishing still works.
- The real costs are elsewhere: first load and JS parsing of a
  2.35 MB file on phones/low-end devices, and the browser
  localStorage quota (about 5 MB in most browsers) that the
  cached portal state and pending shared save also use. The
  Supabase shared-state row grows with records, not with code,
  but large record sets plus this file make every load heavier.
- Before pushing, consider: do not embed base64 images or other
  large blobs in the file; keep example records small; if the
  file approaches ~3–4 MB, split the batches into separate
  JS/CSS files (or minify) rather than growing the single file
  further; and test first load on a phone after publishing.

## Batch Z — final polish / QA + Portal Guide (local only, not pushed)

Backup before Batch Z: `../backups/index-pre-batchZ-20261227.html`
(+ matching README backup, outside the repo). **Not pushed.**
This is the final batch: a full integrity audit, one new page
(Portal Guide), a What's New summary covering Batches A–Y, and
the consolidated morning push checklist below. Navy/gold palette,
the four areas (General Staff, IA, Leadership, Quota), yellow
mouse glow (`#ffcf3f`), admin-only settings, per-record role
visibility and reduced-motion support are preserved.

### Final integrity audit (before adding Batch Z)
- Duplicate IDs in static HTML: none — the static shell has only
  `app`, `toast-wrap`, `modal-root`. No duplicate IDs in any
  rendered page view, full `render()` (sidebar + top bar + page),
  Overview, My Settings, Settings or Changelog, for any role.
  Seven ID literals repeat in the JS source (`staffNames`,
  `cmdSearch`/`cmdResults`, `bkMsgMode`, `blLicAccount`,
  `blUniAccount`, `blOrdAccount`) but each pair is alternative
  branches / different modals and they never co-render.
- Duplicate function definitions: none — 2,403 function
  declarations, all unique (2,409 after Batch Z). No duplicate
  top-level `const`/`let` names. Batch wrappers intentionally
  reassign `view`/`navItems`/`changelogView` etc. via saved
  `_…BatchX` references; that is the established pattern, not a
  duplicate definition.
- Unreachable nav pages: none — 147 sidebar pages (Admin), all
  unique, every one renders its own view (none falls back to
  Overview) in all 4 areas × roles
  Admin/Editor/Viewer/IA/Leadership/Quota (3,528 full renders,
  0 errors, 0 empty pages). 136 `state.page` routes plus the 13
  core pages routed by the base view; no orphan routes (only the
  `top:`/`page:` prefixes). Ctrl K reaches every nav page except
  Settings itself, which is reached via its 12 section entries.
  Per-role nav counts before Batch Z: Admin 147, Leadership 142,
  IA 138, Editor/Viewer/Quota 125 — restricted pages stay hidden.
- Settings sections: all 12 sections (appearance, motion,
  topbar, navigation, departments, accounts, controls, messages,
  content, advanced, access, experience) render for every role
  with no errors and no duplicate IDs. 153 admin `show…` toggles,
  no duplicate flag names (154 after Batch Z).
- Auth screen: sign-in renders email/password/remember-email and
  the create-account mode renders confirm-password. Area picker:
  renders "Choose your section" with the areas each role may
  enter (Admin 4 cards), and `enterAreaByIndex` enters the area
  and clears the picker. Viewer `go('Settings')` redirects to
  My Settings as intended.
- Inline handlers: 1,018 handler names referenced, zero missing
  (one apparent hit, "Volunteers", is the page name inside
  `go('Volunteers (VIPS)')`, not a function).

### Fix applied
- Eight links used the HTML-entity form inside the click handler
  (`go('Warrant &amp; BOLO')` ×3, `go('Commendations &amp;
  Warnings')` ×3, `go('Lost &amp; Found')` ×2). They worked only
  because the browser decodes `&amp;` in the attribute before
  running the handler; normalised to plain `&`, matching every
  other batch. No behaviour change in the browser, but the
  targets now match the page names exactly in static checks.
  These 8 changed lines are the only non-additive part of the
  Batch Z diff. No other real issues were found, so nothing else
  was "fixed" speculatively.

### Portal Guide (new sidebar page, all staff)
- Lists every page the signed-in role can reach in the sidebar,
  grouped into 10 major sections: Start here; News, messages &
  community; Rosters, shifts & people; Training & learning;
  Operations & dispatch; Specialist units; Investigations,
  custody & court; Vehicles, fleet & station; Community, support
  & inclusion; Leadership, governance & reports. Each group has
  a short description and page count; each page is a button that
  opens it. Custom/other pages fall into a "More tools" group.
- Search box (matches page name, group, description and
  keywords, e.g. "fleet" or "evidence") plus a section filter
  dropdown and a clear-search button; empty state when nothing
  matches. Search input is escaped.
- The guide is derived from `navItems()`, so it automatically
  respects admin page toggles and role restrictions — a page
  hidden from your sidebar never appears in your guide (verified:
  Viewer guide excludes Settings, Archive & Retention, Risk
  Register, Custody Log; Admin guide includes them). Admin sees
  148 pages (147 + Portal Guide) across the 10 groups
  (13+17+25+13+21+12+15+12+9+11); Editor/Viewer/Quota 126,
  IA 139, Leadership 143.
- Admin toggle: Settings > Content & Directory gains a
  "Portal Guide (Admin only)" card with the `showPortalGuide`
  show/hide switch and quick links. Off hides the sidebar entry
  (guide sits at the top of Resources when on), the Ctrl K entry
  and the Overview shortcut, and shows a disabled message on the
  page; on restores all of it.
- Overview gains a Portal Guide summary card (personal hide in
  My Settings, `bzHideOverview`), My Settings gains a Portal
  Guide card with the page/section counts for your role, and
  Ctrl K gains a Portal Guide entry.

### What's New summary (Batches A–Y)
- What's New (Changelog) gains a top "Batch Z — final polish,
  Portal Guide & the Batches A–Y summary" card: what the guide
  and audit did, then a one-line summary of every batch A–Y
  (A staff tools/visuals through Y shift bidding, courses, exams,
  conferences, research and the end-of-year report), noting
  roleplay labelling, restricted pages and admin toggles. The
  existing 25 per-batch cards (A–Y) and the overnight card remain
  underneath, unchanged.

### Testing (Batch Z)
- `node --check` on extracted JS: passed. 1,019 inline handler
  names referenced, zero missing (same "Volunteers" false
  positive as above); 154 `show…` toggles, no duplicates.
- Headless harness: audit re-run after Batch Z — 148 Admin nav
  pages, unique, 3,552 full renders (148 × 4 areas × 6 roles),
  0 errors, 0 fallback-to-Overview, 0 empty pages, 0 duplicate
  IDs in any page view; all 12 Settings sections render for all
  roles; auth login/create and area picker verified for all
  roles. Plus 87 Batch Z checks: guide covers each role's nav
  exactly once with no "More tools" fallback for built-in pages,
  restricted pages absent from the Viewer guide and present for
  Admin, search/group-filter/empty-state/XSS-escaping, toggle
  off hiding nav/Ctrl K/Overview and disabling the page and on
  restoring it, admin settings card Admin-only, Overview card +
  personal hide preference, custom page landing in "More tools",
  What's New summary present with all 25 A–Y batch cards, and
  the original palette, four areas, yellow mouse glow and
  reduced-motion support intact.

## ☀️ Morning push checklist (Batches 11–14 + A–Z, one push)

Everything since the last live push is local only. In the
morning, Lucas approves **one** push and it all goes live
together — there is nothing to push batch by batch.

1. Approve one push of **`index.html` + `README.md` only**.
   Do not include the untracked `supabase-*.sql` files unless
   Lucas separately asks for them in the repo.
2. File size at push time: `index.html` is **2,346,144 bytes**
   (about 2.24 MiB; roughly 512 KB gzipped) and this README is
   about 195 KB. That is Batches 11–14 and A–Z in one file —
   nowhere near GitHub's 50 MB warning / 100 MB block, and
   GitHub Pages serves it gzipped. The costs to watch are first
   load/JS parsing on phones and the ~5 MB localStorage quota;
   do not embed base64 images, and if the file approaches
   ~3–4 MB, split batches into separate JS/CSS files or minify
   before growing it further (see the file-size warning above,
   updated for Batch Z).
3. After publishing, hard-refresh the live site and verify these
   markers are present (search the page / use Ctrl K):
   "Aurora" and "RSVP to upcoming events" (Batches 11–14),
   "SOP Library" (B), "Shift Bidding" and "End-of-Year Report"
   (Y), "Portal Guide" and "Batch Z — final polish" (Z), and
   "What Batches A–Y added" at the top of What's New.
4. Smoke-test live: sign in; section picker shows General
   Staff / IA / Leadership / Quota (per your role); open Portal
   Guide from the top of Resources, search "fleet", open Fleet
   Servicing; open What's New and read the Batch Z summary;
   Settings > Content & Directory shows the Portal Guide toggle
   (flip it off/on and confirm the sidebar entry follows);
   check a restricted page (e.g. Archive & Retention) is not in
   a non-Leadership account's sidebar or guide if a test account
   is handy; load once on a phone to check first-load time.
5. If anything looks wrong live, the pre-Batch-Z backup is
   `../backups/index-pre-batchZ-20261227.html` (outside the
   repo), with earlier per-batch backups alongside it — restore
   from the matching backup and push that instead.

## Continue with Discord + sidebar search

- Sign-in and Create account screens show a **Continue with Discord** button
  (Discord blurple, logo, loading state). Admins can hide it or change its
  label in Settings > Portal Controls > Sign-in screen (shared saving).
- Clicking it calls Supabase `signInWithOAuth({provider:'discord'})` with
  scopes `identify email`, returning to the portal. New Discord users are
  created as Viewer/Pending by the existing profile trigger and need admin
  approval like email accounts. Discord name/avatar show in the sidebar and
  connected providers show in My Settings.
- **One-time setup (required before Discord sign-in works):**
  1. Discord Developer Portal (https://discord.com/developers/applications):
     create an application, open OAuth2, add redirect URL
     `https://fqgjzokwlekgevkbtihf.supabase.co/auth/v1/callback`,
     copy the Client ID and Client Secret.
  2. Supabase Dashboard > Authentication > Sign In / Providers > Discord:
     enable it and paste the Client ID and Client Secret. Never put the
     secret in this repo or the website code.
  3. Supabase Authentication > URL Configuration: Site URL and redirect URL
     `https://cxdnzl.github.io/staff-portal-nswrp/` (already set).
  Until step 2 is done, the button shows a friendly "being set up" message
  and email sign-in keeps working.
- **Sidebar search:** a visible "Search anything…" box at the top of the left
  sidebar (including the mobile drawer) searches pages, areas, top-bar and
  custom pages, staff members, announcements, training, calendar events,
  links/documents, FAQ, help/guide and — for admins only — settings
  sections. Live grouped results with counts, keyboard up/down/enter/esc,
  recent searches and a clear button. Role visibility is enforced exactly
  like the Ctrl+K search; normal staff never see admin settings in results.
  Admins can hide it or change the placeholder in Settings > Portal
  Controls; each user can hide it in My Settings.

## Exam scheduling permissions

- **Exams & Assessments is visible to General Staff** and other staff:
  they can view the exam schedule and register/withdraw for open exams.
- **Only Admins can schedule, create, edit or delete exams.** The
  "Schedule exam", Edit and Delete controls are hidden for non-admins,
  and the underlying handlers (`byEditExam`, `bySaveExam`,
  `byDeleteExam`) block non-admins with an "Admins schedule exams — you
  can view the schedule" message. This applies to Viewer, Editor, IA,
  Leadership and Quota accounts unless they also have the Admin role.
- Exam results keep their existing restricted rules: Leadership/Admin
  record, release and see all results; candidates see only their own
  released result.

## Link Discord account

- Signed-in staff see **Link Discord account** in My Settings (and in the
  sidebar profile area while unlinked). Clicking it calls Supabase
  `auth.linkIdentity({provider:'discord'})` with scopes `identify email`,
  taking them to Discord's linking/authorise page and back to the portal.
  On return the portal shows "Discord account linked ✓", the Discord
  name/avatar, and stores the Discord username/id in the user's personal
  preferences. **Unlink Discord** is available in My Settings, with a
  guard that prevents unlinking when Discord is the only sign-in method.
- Admins can hide the button in Settings > Portal Controls >
  "Show Link Discord account button" (admin-only, saves for everyone,
  default on). It is also findable via sidebar search / Ctrl+K.
- **Supabase setup required before linking works:**
  1. Discord Developer Portal: create an application and add OAuth2
     redirect URL
     `https://fqgjzokwlekgevkbtihf.supabase.co/auth/v1/callback`.
  2. Supabase Dashboard > Authentication > Sign In / Providers > Discord:
     enable Discord and paste the Client ID and Client Secret (never put
     the secret in this repo or website code).
  3. Supabase Dashboard > Authentication > Settings (or Sign In /
     Providers settings): enable **Allow manual linking** so signed-in
     users can link an additional identity.
  Until this is done, the button shows a friendly "Discord linking is
  being set up — ask an admin" message and email sign-in keeps working.

## Save fix + Portal icon (27 Dec 2026)

- **Save pending fix:** shared saves now send only what changed from the
  built-in defaults (a settings change is ~1 KB instead of ~90 KB of
  seeded example content). Saves coalesce when changed rapidly, retry
  automatically (3 attempts, then every 15s / when back online / tab
  refocused — no need to sign in again), refresh an expired session once,
  and never let a stale pending save overwrite newer shared data
  (revision check). The real Supabase error code/message is shown in the
  toast and in **Settings > Advanced > Save diagnostics** (last save,
  payload size, account role/status, last error, Retry save now).
  If diagnostics shows a policy error, run `supabase-save-diagnostics.sql`
  in the Supabase SQL Editor.
- **Portal icon:** Settings > Appearance & Colours > Portal identity now
  has **Upload icon** (drag & drop or choose PNG/JPG/WebP/SVG, or paste an
  image URL). Uploads are resized to 256×256 (<80 KB target) so saving
  stays fast. Shape (rounded/circle/square), fit (cover/contain) and
  background colour options. The icon shows at the top of the left
  sidebar, mobile drawer, top bar, sign-in screen and browser tab
  (favicon), saves for everyone, and can be removed to return to the
  crest letters.
- **Right-click add menu:** Right-click anywhere in the portal (or
  long-press on touch) to open **＋ Add things** — quick options to add a
  page, announcement/message, staff member, staff action, event, training
  module, link/document, FAQ, poll, exam (Admin only), top-bar page,
  sidebar page/heading, request, roster shift and award/spotlight, plus
  Search anything, Portal Guide, Overview, My Settings, Settings (Admin
  only), Refresh data and Copy page link. The menu is context-aware:
  right-clicking text (Admin) offers Edit this text, a content page offers
  edit/duplicate/pin/add heading/callout, a staff member offers profile/
  edit/add action, and the sidebar offers add page/heading and rename
  heading. Staff only see options their role allows. Admins can turn it
  off in Settings > Portal Controls; each person can turn it off in
  My Settings. Shift + right-click opens the normal browser menu.

## Organised sidebar sections (nav layout v2)

Sidebar pages are grouped by meaning into collapsible sections with icons and page counts. Each staff member's collapsed/expanded choices are remembered personally; the section containing the current page auto-expands. **Expand all / Collapse all** buttons sit above the sections. Admins can turn organised sections off in Settings (restores Workspace / Resources grouping).

- 🏠 **Main** (8): Overview, Portal Guide, Changelog, Inbox, Noticeboard, Countdowns, Requests, My Settings
- ⭐ **Favourites** and 🕘 **Recent** (personal, shown after Main when present)
- 👥 **People & Staff** (20): Staff Directory, Staff Actions, Staff Tools, Awards, Awards Nominations, Shout-Outs, Mentoring, Onboarding, Offboarding, Probation Tracker, Recruitment, Performance Reviews, Promotions, Commendations & Warnings, Leave, Carpool, Licence Register, Uniform Register, Wellbeing, Chaplaincy & Peer Support
- 🎓 **Training & Exams** (9): Training, Training Scenarios, Course Catalogue, Exams & Assessments, Conferences & Seminars, Research Library, Fitness Log, Range Scores, First Aid Log
- 🚓 **Operations** (31): Dispatch Board, Duty Board, Roster, Shift Swaps, Shift Bidding, Briefing Board, Handover Notes, Patrol Log, Operation Planner, Intel Board, Calendar, Event Planner, Public Order & Events, Bookings, Visitor Log, Keys Register, Lost & Found, Safety Reports, Traffic Infringements, Parking Enforcement, School Zone Patrols, Road Safety Campaigns, Pursuit Log, K9 Unit, Drone / Air Wing, Marine Unit, Search & Rescue, Disaster & Emergency Log, Bushfire & Flood Watch, Animal Control, Volunteers (VIPS)
- 📋 **Records & Reports** (18): Incident Reports, Evidence Locker, Exhibit Tracking, Forensics Log, Bodycam Footage, Interview Rooms, Witness Statements, Missing Persons, Warrant & BOLO, Custody Log, Bail Conditions, Court Dates, Court Briefs, Use of Force, Complaints Register, Testing Log, Firearms Register, Statistics
- 📚 **Resources** (13): SOP Library, Knowledge Base, Links, FAQ, Radio Codes, Penal Codes, Rank Guide, Templates, Forms, Meetings, Page Editor, Bookmarks, Daily Quote
- 🤝 **Community** (25): News, Gallery, Polls, Surveys, Idea Box, Photo Contest, Social Planner, Media Releases, Charity Fundraising, Staff Social Club, Yearbook, Community Log, Community Projects, Victim Support Referrals, Youth Diversion Programs, Neighbourhood Watch, Business Liaison, Diversity & Inclusion, Reconciliation & Culture, Sustainability Tracker, Cybercrime Reports, Graffiti & Vandalism, Abandoned Vehicles, Noise Complaints, Lost Property Auction
- 🛠️ **Admin & Management** (24): Settings (Admin-only), Budget Tracker, Innovation Board, Risk Register, Audit Schedule, Policy Review Cycle, Grant Applications, Partnerships & MOUs, Archive & Retention, End-of-Year Report, IT Helpdesk, Equipment, Vehicle Checks, Fleet Servicing, Fuel Log, Impound Register, Radio & Comms, Station Directory, Station Maintenance, Station Supplies, Cleaning Roster, Grounds Maintenance, Armory Checkout, Uniform Inspections
- 📌 **Custom Pages / custom headings**: admin-created sidebar pages and headings are preserved after the built-in sections; built-in pages are never duplicated from old saved groupings.

All 148 built-in pages appear exactly once. Settings remains Admin-only and hidden from normal staff in the sidebar, search, Ctrl K and Portal Guide. Sidebar search, Ctrl K and the Portal Guide use the same section labels. Information and Discord bots remain top-bar pages.

## Discord sign-in button removed (27/12/2026)
- The **Continue with Discord** button has been removed from the Sign-in and Create account screens at Lucas's request (Discord provider was not enabled in Supabase). Email sign-in is unchanged, with no leftover divider.
- **Link Discord account** in My Settings / sidebar remains for signed-in staff.

## Join our Discord (editable)
- "Link Discord account" has been replaced with **Join our Discord** in My Settings, the sidebar and search. The button opens the Discord invite/server link in a new tab.
- Admins edit it in Settings > Portal Controls > Join our Discord: button label, invite URL, description, button colour, show/hide, and placements (sidebar, My Settings, top bar, sign-in screen). All save shared for everyone.
- Until an invite URL is set, clicking shows "Discord link not set yet — ask an admin".
- The Continue with Discord sign-in button remains removed.

## Shift Leaderboard (Staff Tools)
- A prominent **🏆 Shift Leaderboard** section sits at the top of Staff Tools, with a top-3 podium (crown for #1), ranked list with avatar initials, rank/section badges, progress bars, averages, actions, points and day streaks.
- Tabs: **This Week / This Month / All Time**, and ranking by **shift hours, number of shifts, or points**. Search plus section and rank filters.
- Data sources: each account's shift-clock log, roster shifts (today and past; future shifts do not count yet, overnight shifts wrap past midnight), staff actions and points history, plus Admin manual adjustments.
- All staff can view it. **Admins only** can add/adjust shift hours manually in Staff Tools (staff member, hours, shifts, date, audit note; negative numbers deduct) — adjustments save shared for everyone and are recorded in the activity log.
- Admin settings in Settings > Content & Directory: show/hide the leaderboard, show this week's top 5 on Overview, and choose the default ranking metric.
- Sidebar search / Ctrl K: "Shift Leaderboard" opens Staff Tools.

## Everything in each page + instant registration (27 Dec 2026)
- Every one of the 148 pages now includes an "Everything in …" panel:
  section guide, stats, searchable seeded examples (clearly labelled,
  editable/deletable by Editors/Admins, deletions persist and do not
  resurrect), add/edit/delete, and related-page shortcuts. Seeds live
  in code; only user changes are saved, keeping shared payloads slim.
- Account registration approval is OFF for the time being: new staff
  create an account and enter immediately as Viewer (default role
  setting applies); admins assign roles/sections afterwards. Existing
  Pending accounts auto-activate on sign-in once the backend is
  updated. Admins can re-enable approval in Settings > Portal
  Controls > Require account approval.
- Backend step: run `supabase-instant-registration.sql` once in the
  Supabase SQL Editor so new profiles are created Active and existing
  Pending profiles are activated.
- Security note: instant access means anyone with the portal link can
  register as Viewer. Restricted pages/settings remain role-hidden;
  admins should assign roles promptly and can re-enable approval or
  close registration in Settings at any time.

## Settings search (27 Dec 2026)
- Settings has a prominent sticky "Search every setting…" bar indexing
  every setting control across all sections (label, section, description
  and synonyms like color/discord/exam/registration/icon). Live grouped
  results with count, keyboard navigation, recent searches and
  click-to-jump with scroll, highlight and focus. Admin-only.
- My Settings has its own personal settings search with jump/highlight.

## Distinct area experiences (General Staff / IA / Leadership / Quota)

Each area has its own dashboard on Overview: distinct title, welcome,
notice, accent colour, badge, stat cards, quick actions, featured pages,
widget order/toggles and sidebar section emphasis. Switching area (only
areas your role allows; Admin all) lands on that area's dashboard and
changes accent + sidebar ordering.

- **General Staff** (gold): events, upcoming exams (view-only — Admins
  schedule), roster, training, requests, Join our Discord.
- **IA** (purple, confidential banner): open complaints, use-of-force,
  testing, custody oversight; IA-only pages (Complaints, Testing,
  Incidents) hidden/blocked for others.
- **Leadership** (blue): pending requests/accounts, staff, risks;
  Leadership-only pages (Budget, Risk, Audit, Recruitment, etc.).
- **Quota** (green): quota target progress, roster, leaderboard stats.

Restricted pages are absent from nav/search/guide for unauthorised roles
and blocked at navigation. Admins edit every area profile (title, badge,
icon, accent, welcome, notice, featured pages, quick actions, widget
order/toggles) in Settings > Departments & Roles, where an area
permissions matrix also lives. Changes save shared for everyone.

## Suggestions page

Community > Suggestions (also sidebar search, Ctrl K, right-click
"Add suggestion", top-suggestions Overview widget): staff submit ideas
(title, category, area, priority, optional anonymous), upvote once,
comment, search/filter by status/category/area, sort by votes/newest.
Statuses: New, Under review, Planned, In progress, Done, Declined.
Admin/Leadership change status, give official responses and pin;
Admins can convert a suggestion to an announcement. Staff edit/delete
only their own. IA-confidential suggestions are visible only to
IA/Admin and the submitter. Admin toggles in Settings > Content &
Directory: show page, allow anonymous, Overview widget.

## 30-minute polish (27 Dec 2026)
- Batch 1: "My day" Overview card (next shift/event, training progress,
  points, shift clock, new suggestions, seasonal/anniversary banners,
  AU date formatting), sidebar notification badges (pending accounts
  for Admins, new suggestions/requests/inbox), offline banner with
  auto-retry on reconnect, keyboard shortcuts help (press ?), undo
  toast for favourites, modal draft autosave/restore, debounced
  sidebar search, stronger focus outlines for accessibility.
- Batch 2: Admin Portal health dashboard in Settings > Advanced
  (active/pending accounts, staff, new suggestions, save payload/status,
  last activity), bulk-approve pending accounts, announcement preview,
  health report JSON export, Recently updated card on Overview, and
  friendlier form validation messages.
- Batch 3: loading skeleton, lazy-loaded images, quick shift-clock
  button in the top bar, updated Help (sidebar/settings search,
  right-click menu, area dashboards, Suggestions, My day), keyboard
  activation for clickable cards, saving cursor indicator, unsaved
  modal-text leave warning, tablet/print/reduced-motion polish.
- Batch 4: daily rotating Staff spotlight on Overview, Admin display
  presets (Calm / Colourful / Focus) in Settings > Advanced, build
  marker, What's New entry. Handler audit: 1,051 inline handlers, none
  missing; common-typo scan clean.
- Batch 5: personal Focus mode (press F, hides sidebar), build/version
  footer with shortcut hints, session-age reminder, nicer empty states,
  image alt-text audit, and a fix so Portal health shows the real
  slim shared-payload size (measured ~0.8 KB in tests).
- Batch 6: New staff welcome checklist on Overview (dismissible with
  undo), search synonyms (Discord/exams/leaderboard/suggestions/IA/
  Leadership/portal health), Admin data-quality warnings (duplicate
  staff, missing roles, unset Discord invite, empty directory), and
  A−/A+ text-size buttons in the top bar.
- Batch 7: Admin Share-the-portal card with copy-link, back-to-top
  button, print-page button. Contrast audit of the default palette:
  body text 17.9:1, muted text 7.0:1, gold button text 9.1:1.
- Batch 8: What's-new NEW badge on Changelog until viewed, Admin
  announcement templates (training/event/maintenance/welcome).
  Exhaustive QA: all 153 sidebar pages render for Admin and Viewer
  with no thin pages or errors (170 ms / 77 ms headless).
- Batch 9: Admin Test save + Copy diagnostics in Settings > Advanced,
  restart guided tour button.
- Batch 10: 7-day activity chart in Settings > Advanced (Admin),
  quick display-name edit button in the top bar.
- Batch 11: extra keyboard shortcuts (g then s Suggestions, t Staff
  Tools, r Roster). Final QA and live verification below.

## Personal music player (27 Dec 2026)
- 🎵 Music button at the top right of the portal (animated equaliser
  bars while playing). Click it to search songs and play them — music
  plays for that person only, never shared or synced to other staff.
- Search uses the iTunes catalogue (cover art, title, artist,
  duration) and plays song previews. Paste a YouTube link or direct
  MP3/audio link to play that exact song in full where the source
  allows.
- Controls: play/pause, previous/next, shuffle, repeat, mute, volume
  slider, seek bar, favourites, recently played, now-playing label.
  Volume/mute/favourites/recent are personal preferences only.
- No autoplay on load. Admins can hide the button in Settings >
  Advanced > Music player; each person can hide it in My Settings.

## Music button fix (27 Dec 2026)
- The 🎵 Music button is now a fixed floating "🎵 Music" pill at the
  top right of every screen (sign-in and portal, phone and computer),
  regardless of top-bar show/hide or overflow, so it cannot be missed.
- Any accidentally-hidden music flags are reset once on first load of
  this build; Admins (Settings > Advanced > Music player) and each
  person (My Settings > Hide music button) can hide it again afterwards.
- Panel opens anchored top-right under the button, closes on Esc or
  outside click. Build marker "Music button top right · 27 Dec 2026"
  shows bottom-left and in What's New / Changelog.
- If you cannot see it, hard-refresh: Ctrl+Shift+R (Windows) or
  Cmd+Shift+R (Mac); on phone, close and reopen the tab / pull to
  refresh, then look for the gold 🎵 Music pill at the top right.


## Music button fixed (27 Dec 2026)
The music button is a floating pill fixed at the top right of every screen (sign-in and portal) and always shows - no setting can hide it. Tap it, search a song, and it plays for you only, with pause, mute and volume controls. Build marker bottom-left: Build: Music button fixed - 27 Dec 2026.

## Music player — full songs (27 Dec 2026)
- The 🎵 Music button sits **in the top bar** next to My Settings (fixed top-right only on the sign-in screen, where nothing else is there), so it never covers My Settings/Sign out. It always shows; no setting hides it.
- Search plays **whole songs**: YouTube full results (searched via public Invidious/Piped instances with multiple fallbacks, played in a youtube-nocookie embed with play/pause/mute/volume/seek via the YouTube IFrame API) and Audius full tracks. iTunes rows are labelled **Preview only** and only appear if full sources return nothing. If YouTube search instances are down, the panel offers "Play full on YouTube" / open YouTube search, and pasting a YouTube or MP3 link always plays in full.
- Personal only: each person hears only their own music; volume/mute/favourites/recent are per-person. No API keys.
- Build marker: "Build: Music full songs · 27 Dec 2026".


## Music keeps playing + No ads (27 Dec 2026)

- Music keeps playing when the music panel is closed (Esc, outside click or ✕) and while navigating/switching areas: the YouTube iframe and audio live in a persistent body-level container that is never destroyed or reparented; it morphs via CSS between the panel slot and a bottom-right mini-player (title, play/pause, mute, volume, next, expand, collapse, stop).
- No ads as far as legitimately possible: search prioritises ad-free full sources first — Audius and Internet Archive, badged "No ads · Full" — with a personal "No ads only" toggle (default on). YouTube full rows are badged "May have ads" and official/Topic versions are preferred. The portal cannot remove YouTube ads; YouTube Premium signed in in the browser removes them. Pasted MP3 links are ad-free. No ad-blocking/circumvention is implemented.
- Build marker: "Build: Music keeps playing · 27 Dec 2026".


## Music player simplified (27 Dec 2026)

- A connected music service was removed from the website at admin request: no connect button, no account linking, no Client ID setting, and any previously stored tokens/profile for it are cleared from the browser on load.
- Music remains personal only: YouTube full songs, Audius/Internet Archive ad-free full tracks with the "No ads only" toggle, iTunes previews as a labelled fallback, and paste-a-link playback. Songs keep playing when the panel closes, via the mini-player.
- Build marker: "Build: Music no Spotify · 27 Dec 2026".

- Settings search bar is now static at the top of Settings (scrolls away naturally, does not follow down the screen).

## Mobile sidebar size (27 Dec 2026)
- On phones only (screens up to 768px), the left sidebar drawer now defaults to a smaller 220px instead of up to 320px.
- Quick controls at the top of the sidebar: **⇤ Slim** (narrow icon-style, tap **⇥ Normal** to expand), **Small 190px / Medium 220px / Large 280px**, and a 180–320px slider. Applies instantly, saved per person.
- Same controls in **My Settings > Mobile sidebar size / Slim sidebar on mobile**.
- Admins can set the shared phone default in **Settings > Appearance & Colours > Mobile sidebar width (mobile only)**; staff can override it for themselves.
- Desktop and tablet layout/content are unchanged: size controls only apply under the 768px mobile breakpoint.

## Made by @Monsta credit (27 Dec 2026)
- The portal now shows **Made by @Monsta** on the sign-in screen, at the
  bottom of the left sidebar, in the portal footer/build marker, and in
  Help and What's New / Changelog.
- Admins can edit the credit text or hide it in **Settings > Appearance
  & Colours > Portal identity** using **Made by @Monsta credit** and
  **Show Made by @Monsta credit**. Changes save for everyone.
- Settings search finds it by searching **Monsta**, **@Monsta** or **credit**.
- Credit changed from Monsta to **@Monsta** at Lucas's request; existing saved
  "Made by Monsta" credit migrates once to "Made by @Monsta" and later
  admin edits are respected.

## PC full-width content (28 Dec 2026)

On computers (screens 1024px and wider) the portal content now fits the
whole page area beside the sidebar instead of a narrow centred column,
with slightly larger text (16.5px base, bigger headings) for readability.
Card grids use the extra width with more columns. This is desktop-only:
mobile and tablet layout are unchanged, and colours, areas, settings and
features are untouched. Wide is the default and overrides the old narrow
caps (including reading-mode/compact widths) on PC. Staff can choose
Standard (old centred column) in My Settings > PC content width; admins
can set the shared default in Settings > Appearance & Colours >
Layout & motion > PC content width (PC only).

## Midnight Purple / Hot Pink Gradient theme (28 Dec 2026)

- New theme preset **Midnight Purple · Hot Pink Gradient** in
  **Settings > Appearance & Colours > Theme presets**, with a purple-to-pink
  gradient swatch preview.
- Midnight purple base (#160a2e background, #1e0f3d / #2a1450 panels) with
  hot pink (#ff2e9a / #ff5ec4) accents: gradient background, sidebar, top bar
  and buttons, pink glow/borders, white text.
- Adding it changes nothing by itself: current/default colours and saved
  themes stay exactly as they are until an Admin selects the preset.
  Applying it saves for everyone like the other presets; choosing any
  previous preset or **Reset original colours** restores the old colours.
  Personal light theme and personal accent choices are still respected, and
  per-area accent colours still show in the active nav highlight.
- Settings search finds it by searching **midnight**, **purple**, **pink**
  or **gradient**. Normal staff see the theme once applied but not the
  admin-only Settings section.

## Right-click edit text (28 Dec 2026)

- Right-click (or long-press on touch) any already-created text —
  announcements/messages, events, exams, training, roster shifts,
  suggestions, "Everything in…" items (including seeded examples) and
  other data-backed entries — and choose **✏️ Edit this text** at the
  top of the menu. It opens that item's existing editor prefilled with
  its title/body, and saving uses the normal shared save path
  (Saved / save-pending feedback) so edits persist after reload.
- The announcement banner text and custom/top-bar page text open their
  real editors too. Other plain text can be edited by Admins; the edit
  is stored scoped to that page and that occurrence, so identical text
  elsewhere is untouched.
- Permissions are unchanged: Admins can edit any text, Editors use the
  editors their role already allows, and normal staff can only edit
  their own items (e.g. their own suggestions). Settings/admin-only
  text stays admin-only. Text inputs keep the normal browser
  right-click menu, and Shift + right-click always gives the browser
  menu. Right-clicking empty space still opens the Add things menu.
- In edit pop-ups, Ctrl/⌘ + Enter saves and Esc cancels. Everything
  items now edit title and details together in one pop-up.

## Mouse glow matches portal colours (28 Dec 2026)

- The colour that follows the mouse now matches the portal automatically.
  **Match portal colours (auto)** is on by default in
  Settings > Motion (admin, saves for everyone) and in My Settings
  (personal override).
- The glow centre follows the effective accent colour: theme preset
  (e.g. Midnight Purple · Hot Pink Gradient gives a hot pink centre with
  a purple outer gradient, Emerald Ops gives mint/green, Original
  Navy/Gold gives gold), custom Colour editor accent, an explicit
  per-area accent, or a personal accent colour. The outer gradient
  follows the theme glow colour, tinted by the IA (purple),
  Leadership (blue) or Quota (green) area accent when in those areas.
  Colour changes transition smoothly.
- Picking a manual mouse glow colour (admin or personal) turns Match
  portal colours off and uses that colour instead; turning Match
  portal colours back on (or the Match colours button) resumes auto.
  The old saved yellow is ignored while auto is on. Mouse glow
  on/off, size, intensity, speed, trail and Reduced Motion behave as
  before, and the cursor trail uses the same matching colours.
- Settings search finds it by searching **mouse glow**, **match** or
  **auto**.

## Collapsible sections for everyone (28 Dec 2026)

- Everyone can collapse sections — not only admins. Every signed-in
  role (Viewer, General Staff, IA, Leadership, Quota, Editor, Admin)
  can collapse/expand the sidebar meaning-based sections (Main,
  People & Staff, Training & Exams, Operations, Records & Reports,
  Resources, Community, Admin & Management when visible to that
  person, Custom Pages, Favourites, Recent) by tapping the section
  heading chevron. Expand all / Collapse all buttons in the sidebar
  are visible to everyone, on PC and in the mobile drawer.
- Major page content sections/cards also get a chevron on their
  heading, with Expand all / Collapse all at the top of pages that
  have sections. Header buttons are keyboard accessible with
  `aria-expanded` / `aria-controls`.
- Collapse choices are saved per person only (personal preferences
  plus a local fallback) — never shared and never admin-controlled.
  The section containing the page you are on auto-expands, and
  sidebar / Ctrl-K search still finds pages in collapsed sections.
  Settings search auto-expands page sections so the setting it jumps
  to is never hidden.
- No permission changes: collapsing never reveals admin-only pages
  or Settings to normal staff. Admin Settings sections remain
  admin-only; an admin's collapse choices are personal like
  everyone else's. A "Collapsible sections" card in My Settings
  explains it and offers Expand/Collapse all sidebar sections.
