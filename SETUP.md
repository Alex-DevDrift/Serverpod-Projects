# Setup — Codespaces + Serverpod + AI assistant (resource-light)

Goal: build these projects without burning local PC resources. Specs live in this
repo; scaffold code only for the one project you are actively building.

## Corrections to common setup advice
- `dart pub global activate serverpod_cli` is the OLD install method. Current
  Serverpod docs use `dart install serverpod_cli`. If the old one was installed,
  run `dart pub global deactivate serverpod_cli` first.
- A fresh Codespace does NOT guarantee Flutter. Check `flutter --version` first;
  Serverpod needs Flutter >= 3.44.4. Flutter in Codespaces is web-only
  (no Android emulator, no USB device, no iOS).
- Docker is not the first check. Current `serverpod start` runs the database,
  server, and Flutter app together. Verify Flutter/Dart/Serverpod instead.
- Gemini Code Assist IDE extension stopped serving Google AI Pro / individuals
  on 18 June 2026. Google directs those users to the Antigravity family.
  Do not waste time reinstalling the old extension expecting Pro to work.

## Steps
1. GitHub repo -> Code -> Codespaces -> Create codespace on main.
   Use the smallest machine for spec/README work; stop the codespace when done
   to save quota. Bigger machine only while actually building/running Flutter.
2. In the Codespace terminal, check before installing anything:
   `flutter --version`, `dart --version`, `git --version`.
3. If Flutter is missing, install it in the Codespace (not your PC), then:
   `dart install serverpod_cli` and verify `serverpod version`.
4. Scaffold ONE project at a time, inside its folder, e.g.:
   `serverpod quickstart notes_sync` (follow `serverpod --help` if commands differ),
   then `cd notes_sync && serverpod start`.
   No Serverpod Cloud, no account creation, no deployment.
5. AI assistant: use Muse for specs/reviews, and Google Antigravity
   (the Gemini Pro successor route) inside the Codespace for code generation.
   Paste the project README as the brief; keep the anti-AI-slop design rules.
6. Commit small and often. One project per folder; never scaffold all 35 at once.

## Resource rules
- Specs first (README only) — near-zero compute.
- Scaffold/build one project at a time; delete build artifacts before committing.
- Stop Codespaces when idle; do not leave them running.
- No paid APIs/keys without explicit approval. Project 15 (AI notes search)
  stays optional/local-first for this reason.


## Local service passwords (security fix, 2026-12-16)

Docker Compose files no longer contain hard-coded Postgres/Redis passwords. Copy `.env.example` to `.env`, set new random local-only values, and never commit `.env` or `config/passwords.yaml` (both are gitignored). Any password previously committed must be treated as compromised and never reused, especially in production.
