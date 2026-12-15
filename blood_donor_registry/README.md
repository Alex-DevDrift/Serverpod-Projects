# 44. Blood Donor Registry (`blood_donor_registry`)

**Status:** Spec only — not scaffolded yet. Independent mini project; build in number order.

**Idea:** Opt-in donor registry searchable by blood group and area.

## MVP
donor opt-in profile, search by group/area, contact request with consent, last-donation date, eligibility reminder.

**Models:** DonorProfile, ContactRequest.

**Endpoints:** DonorEndpoint.

**Serverpod used:** Auth, ORM, future calls.

## Build phases
1. Scaffold with Serverpod (see ../SETUP.md) and run the sample app.
2. Auth/roles and core models + migration.
3. Core feature flow end to end.
4. Edge cases, permissions, and polish with the shared design rules.
5. Acceptance tests below, README update with verified vs unverified, CREDITS.md.

## Acceptance tests
contact details hidden until donor accepts; opt-out removes from search instantly; no medical records stored.

## Rules (same for every project)
- Free and local first: no Serverpod Cloud, no paid services or API keys without explicit approval.
- Build in small phases; run and verify after each phase; label anything untested UNVERIFIED.
- Design: flat simple colours only (white #FFFFFF, ink #1A1A1A, light grey #F2F2F2, grey text #6B7280, border #E5E7EB, accent deep green #166534; red only for danger, amber only for warnings).
- Anti AI-slop UI: no gradients, glassmorphism, neon glow, purple-blue schemes, floating blobs, generic heroes, fake stats, lorem ipsum, AI illustrations, or emoji icons. Real Pexels photos with credits in CREDITS.md; Material Symbols or Lucide icons; Pinterest is a moodboard only, never copy its images.
- No personal data in code, seed data, or README. Generic placeholders only.
- The server enforces all permissions. Never trust the client.
- Setup: see ../SETUP.md. Scaffold inside this folder only when starting the build; this README is the spec.
- Ownership: projects 36-45 are Muse's set. Projects 46-55 are Antigravity's set. Root README is updated by Muse only, once both sets are pushed, to avoid merge clutter.
