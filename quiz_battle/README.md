# quiz_battle

A multiplayer live quiz battle app with room codes, timed questions, and real-time leaderboards built with Flutter and Serverpod (free, local-only setup).

## Idea
A host creates a quiz room and adds timed questions, players join with a 6-character room code, late answers score zero, and live scores stream to the leaderboard until the host ends the quiz and freezes results.

## Features
- Host room creation with secret `hostToken`
- Player join by room code with nickname
- Timed question deadlines enforced on the server (late answers earn `0` points)
- Real-time leaderboard stream (`watchLeaderboard`)
- Host-controlled quiz end that freezes submissions

## Screens
- **Quiz Home (`QuizHomeScreen`)**: Host create-room card, player join-by-code card, active room status + end-quiz control, and live leaderboard.

## Models
- `Room` (`code`, `title`, `hostToken`, `status`, `currentQuestionIndex`, `questionDeadlineAt`, `createdAt`)
- `Player` (`roomId`, `nickname`, `playerToken`, `joinedAt`)
- `Question` (`roomId`, `orderIndex`, `prompt`, `optionsJson`, `correctIndex`, `timeLimitSeconds`)
- `Answer` (`roomId`, `questionId`, `playerId`, `selectedIndex`, `pointsAwarded`, `answeredAt`)
- `Score` (`roomId`, `playerId`, `nickname`, `totalPoints`, `updatedAt`)
- `RoomCreateResult`, `PlayerJoinResult` (DTOs)

## Endpoints
- `GameEndpoint`: `createRoom`, `addQuestion`, `joinRoom`, `startNextQuestion`, `submitAnswer`, `endGame`, `leaderboard`, `watchLeaderboard` (stream)

## How to Run
```powershell
cd quiz_battle
dart pub get
cd quiz_battle_server
serverpod generate
serverpod create-migration
cd ..
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - None locally (authored as clean Serverpod + Flutter source without installing `serverpod_cli` or Pub packages on the host PC).
- **UNVERIFIED:**
  - `serverpod generate`, `serverpod create-migration`, `dart test` in `quiz_battle_server`, `flutter test` in `quiz_battle_flutter`, and live `serverpod start`.

## Known Limits
- Out of scope for v1: question banks, team mode, and tie-breaker rounds.
