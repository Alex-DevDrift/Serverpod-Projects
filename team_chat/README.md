# team_chat

A team group chat app with channels, presence, typing indicators, unread counts, and message search built with Flutter and Serverpod (free, local-only setup).

## Idea
Team members create private or shared channels, send messages over real-time Serverpod streams, track unread counts per member, view online presence, and search channel history.

## Features
- Email/password authentication (`serverpod_auth_idp_server` / `serverpod_auth_idp_flutter`)
- Create channels and add members (owner-only member management)
- Membership-gated message reading, sending, searching, and live streaming
- Server-tracked unread counts cleared automatically when opening a channel
- Real-time message and typing event stream (`watchChannel`)

## Screens
- **Login (`SignInScreen`)**: Email/password sign-in card.
- **Channels & Thread (`ChatHomeScreen`)**: Channel list with unread badges, channel creation, online member count, ordered message thread, and composer.

## Models
- `Channel` (`name`, `topic`, `ownerId`, `isPrivate`, `createdAt`)
- `ChannelMember` (`channelId`, `userId`, `displayName`, `isOnline`, `lastReadAt`, `lastSeenAt`)
- `ChatMessage` (`channelId`, `senderId`, `senderName`, `body`, `createdAt`)
- `ChannelSummary`, `ChatEvent` (DTOs)

## Endpoints
- `ChatEndpoint`: `createChannel`, `addMember`, `listMyChannels`, `openChannel`, `sendMessage`, `setTyping`, `searchMessages`, `listMembers`, `watchChannel` (stream)

## How to Run
```powershell
cd team_chat
dart pub get
cd team_chat_server
serverpod generate
serverpod create-migration
cd ..
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - None locally (authored as clean Serverpod + Flutter source without installing `serverpod_cli` or Pub packages on the host PC).
- **UNVERIFIED:**
  - `serverpod generate`, `serverpod create-migration`, `dart test` in `team_chat_server`, `flutter test` in `team_chat_flutter`, and live `serverpod start`.

## Known Limits
- Out of scope for v1: file attachments, emoji reactions, and threaded sub-replies.
