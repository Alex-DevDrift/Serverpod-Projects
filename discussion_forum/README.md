# discussion_forum

A moderated Q&A discussion forum for classes, clubs, and offices built with Flutter and Serverpod (free, local-only setup).

## Idea
Members post questions in categories, answer threads, upvote helpful posts/answers (once per user), accept the best answer (author-only), search threads, and moderate reported content.

## Features
- Email/password authentication (`serverpod_auth_idp_server` / `serverpod_auth_idp_flutter`)
- Categories, question threads, and answers
- Author-only accepted answer selection
- Server-enforced one-vote-per-user (`Vote` unique index + transaction)
- Keyword search and category filtering
- Content reporting and moderator post removal (`ModerationEndpoint`)

## Screens
- **Login (`SignInScreen`)**: Email/password sign-in card.
- **Threads (`ForumHomeScreen` - Threads tab)**: Searchable thread list with upvote counts and thread detail/answers view.
- **Ask (`ForumHomeScreen` - Ask tab)**: Create a new question thread.
- **Moderation (`ForumHomeScreen` - Moderation tab)**: Moderator queue of open reports and post removal actions.

## Models
- `Category` (`name`, `slug`, `description`)
- `Post` (`categoryId`, `authorId`, `title`, `body`, `acceptedAnswerId`, `upvoteCount`, `isRemoved`, `createdAt`, `updatedAt`)
- `Answer` (`postId`, `authorId`, `body`, `upvoteCount`, `isAccepted`, `isRemoved`, `createdAt`)
- `Vote` (`targetType`, `targetId`, `voterId`, `createdAt`)
- `Report` (`targetType`, `targetId`, `reporterId`, `reason`, `status`, `createdAt`)
- `ForumMember` (`authUserId`, `role`, `createdAt`)

## Endpoints
- `ForumEndpoint`: `listCategories`, `createCategory`, `listPosts`, `createPost`, `listAnswers`, `addAnswer`, `acceptBestAnswer`, `vote`
- `ModerationEndpoint`: `ensureMember`, `reportContent`, `listOpenReports`, `removePost`, `resolveReport`

## How to Run
```powershell
cd discussion_forum
dart pub get
cd discussion_forum_server
serverpod generate
serverpod create-migration
cd ..
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - None locally (authored as clean Serverpod + Flutter source without installing `serverpod_cli` or Pub packages on the host PC).
- **UNVERIFIED:**
  - `serverpod generate`, `serverpod create-migration`, `dart test` in `discussion_forum_server`, `flutter test` in `discussion_forum_flutter`, and live `serverpod start`.

## Known Limits
- Out of scope for v1: nested comment replies, rich text formatting, and image attachments.
