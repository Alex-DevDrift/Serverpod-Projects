# community_exchange

A private-first community marketplace and Lost & Found app built with Flutter and Serverpod.

## Idea
Each school, college, office, housing society, or local market is an isolated community for buying, selling, giving away, wanting, and finding lost items.

## Features
- Community modes: Private (invite code), Approval (moderator approves), Public (open browse)
- Roles: `member`, `moderator`, `admin`
- Listing types (`sell`, `free`, `wanted`, `lost`, `found`) with server-enforced price & zone rules
- Up to 5 local database-stored photos per listing with MIME & size validation
- Favourites & Saved screen
- Real-time in-app chat (`Stream<Message>`) with block & report
- Found-item safety lock: hidden verification question + finder acceptance before chat unlocks
- Moderator queue, listing removal/restoration, member suspension, invite rotation, and audit log
- 30-day automatic listing expiry via Serverpod `FutureCall` + owner renewal

## Screens
Login, My Communities / Join / Create, Feed, Listing Detail, Create Listing, Saved, My Listings, Chats, Chat Thread, Moderator Queue, Profile.

## Models
`UserProfile`, `Community`, `CommunityMember`, `Listing`, `ListingPhoto`, `Favourite`, `Conversation`, `Message`, `Report`, `ModerationAction`, `ExpireListingPayload`.

## Endpoints
`ProfileEndpoint`, `CommunityEndpoint`, `ListingEndpoint`, `ChatEndpoint` (with real-time stream), `ModerationEndpoint`.

## How to Run
```powershell
cd "D:\My Projects\ServerPod\community_exchange"
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - `community_exchange_server` integration tests (`dart test`): **5/5 passed** (greeting, Community A vs B isolation, listing price/photo validation + owner-only edit/delete + moderator removal + audit log, found-item verification lock + non-member stream rejection + block, and listing expiry/renewal).
  - `community_exchange_flutter` widget test (`flutter test --no-pub`): **1/1 passed** (open community feed, empty state, create & publish listing).
- **UNVERIFIED:**
  - Live multi-window GUI run (`serverpod start` / `flutter run`).

## Known Limits
- Out of scope for v1: payments, delivery, ratings/reviews, rent/borrow, services, push notifications, and exact GPS.
