# Serverpod Mini Projects (Flutter + Serverpod)

A collection of 35 full-stack **Flutter + Serverpod** mini-projects built for free, local-first development (no Serverpod Cloud, no paid services, no hardcoded API keys).

Projects 1-15 are scaffolded in this repo. Projects 16-35 are spec-first folders (README brief only) to scaffold one at a time when building, so no compute is wasted upfront. See [SETUP.md](SETUP.md) for the resource-light Codespaces + AI setup.

## Projects

| # | Folder | Description |
|---|--------|-------------|
| 1 | `notes_sync` | Authenticated personal notes with pin, search, and server sync |
| 2 | `community_exchange` | Private community marketplace and Lost & Found with real-time chat, claim verification, moderation, and expiry jobs |
| 3 | `live_poll` | Room-code live polls and quizzes with real-time result streams |
| 4 | `habit_tracker` | Daily habit tracking with streaks, weekly view, and server-scheduled reminder future calls |
| 5 | `expense_splitter` | Group expense sharing using integer cents/paise, balance simplification, and settlements |
| 6 | `club_events` | Club events with capacity limits, automatic waitlist promotion, and reminder jobs |
| 7 | `appointment_booking` | Slot-based booking with transactional conflict prevention and reminders |
| 8 | `library_lending` | Book/equipment catalogue with issue/return tracking and overdue detection |
| 9 | `helpdesk_tickets` | Support tickets with role-based assignment, status workflow, comments, and internal notes |
| 10 | `job_board` | Employer job posts, moderation queue, PDF resume uploads, and deadline expiry |
| 11 | `team_kanban` | Shared Kanban boards with columns, cards, comments, and live real-time updates |
| 12 | `attendance_checkin` | Code-based session check-in with live attendance stream and CSV export |
| 13 | `url_shortener` | Short links with HTTP redirect routes, click counts, and URL safety validation |
| 14 | `secure_file_vault` | File uploads with hashed expiring share links, revocation, and access audit logs |
| 15 | `ai_notes_search` | Private notes search with local vector embeddings, cited chunks, and optional local/external API provider settings |
| 16 | `timetable_planner` | Weekly timetable with clash detection and reminders |
| 17 | `discussion_forum` | Moderated Q&A forum for class/club/office |
| 18 | `quiz_battle` | Multiplayer live quiz with room codes and leaderboard |
| 19 | `team_chat` | Team chat with channels, presence, typing indicators |
| 20 | `recipe_box` | Recipes, weekly meal plan, auto shopping list |
| 21 | `workout_log` | Workout logging with personal records and weekly volume |
| 22 | `budget_tracker` | Income/expense tracker with monthly category budgets |
| 23 | `invoice_maker` | Invoices for freelancers/small shops with PDF export |
| 24 | `shop_stock_manager` | Small-shop inventory with low-stock alerts |
| 25 | `clinic_token_queue` | Token queue with live waiting board |
| 26 | `campus_shuttle_board` | Shuttle schedule with manual live status |
| 27 | `parking_booking` | Parking slots by time window, no double-booking |
| 28 | `room_booking` | Meeting/study room booking with approval flow |
| 29 | `survey_forms` | Build forms/surveys, collect responses, see results |
| 30 | `certificate_generator` | Bulk certificates from a name list with verification codes |
| 31 | `snippet_vault` | Save and search code snippets with tags |
| 32 | `bookmark_manager` | Save links with tags and dead-link checks |
| 33 | `flashcards_srs` | Flashcards with spaced repetition |
| 34 | `plant_care` | Plants, watering schedules, growth photos |
| 35 | `visitor_gate_pass` | Visitor passes with approval and check-in/out log |

## How to Run Any Project

Prerequisites: Flutter (`>= 3.44.4`), Dart, and `serverpod_cli`. See [SETUP.md](SETUP.md).

```powershell
cd <project_folder>
serverpod start
```

See each project's own `README.md` for its models, endpoints, test commands, and `CREDITS.md`.
