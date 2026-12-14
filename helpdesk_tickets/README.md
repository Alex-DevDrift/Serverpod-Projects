# helpdesk_tickets

A support ticket workflow app with role-scoped access, internal agent notes, and status tracking built with Flutter and Serverpod.

## Idea
Students/staff raise IT or facility tickets; support agents and admins assign and resolve them through `open -> inProgress -> resolved -> closed`.

## Features
- Email/password login + requester/agent/admin roles
- Raise ticket with category, priority, description, and optional photo
- Requester-scoped `My Tickets` vs filterable `Agent Queue`
- Agent assignment and recorded status transitions
- Public comments + agent-only internal notes (`isInternal`) + real-time comment stream

## Screens
Login, My Tickets / Agent Queue, New Ticket, Ticket Detail + Comments.

## Models
`UserProfile`, `Ticket`, `TicketComment`, `TicketDetail`.

## Endpoints
`ProfileEndpoint`, `TicketEndpoint` (`create`, `list`, `getDetail`, `assign`, `setStatus`, `comment`, `streamComments`).

## How to Run
```powershell
cd "D:\My Projects\ServerPod\helpdesk_tickets"
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - `helpdesk_tickets_server` integration tests (`dart test`): **2/2 passed** (greeting, requester isolation + internal notes hidden + assignee-only resolve + recorded status changes).
  - `helpdesk_tickets_flutter` widget test (`flutter test --no-pub`): **1/1 passed** (submit ticket flow).
- **UNVERIFIED:**
  - Live GUI run (`serverpod start` / `flutter run -d windows`).

## Known Limits
- Out of scope for v1: email integration, SLA billing, and chatbots.
