import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given WorkoutEndpoint', (sessionBuilder, endpoints) {
    final userAId = UuidValue.fromString(
      '11111111-1111-4111-8111-111111111111',
    );
    final userBId = UuidValue.fromString(
      '22222222-2222-4222-8222-222222222222',
    );

    final sessionA = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        userAId.toString(),
        <Scope>{},
      ),
    );
    final sessionB = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        userBId.toString(),
        <Scope>{},
      ),
    );

    test('PR only when beaten, weekly totals match logs, owner isolation', () async {
      final squat = await endpoints.workout.createExercise(
        sessionA,
        name: 'Back Squat',
        muscleGroup: 'Legs',
      );
      final w = await endpoints.workout.startWorkout(
        sessionA,
        title: 'Leg Day',
      );

      final s1 = await endpoints.workout.logSet(
        sessionA,
        workoutId: w.id!,
        exerciseId: squat.id!,
        reps: 5,
        weightKg: 80,
      );
      expect(s1.isPersonalRecord, isTrue);

      // Matching 80 kg is NOT a new PR.
      final s2 = await endpoints.workout.logSet(
        sessionA,
        workoutId: w.id!,
        exerciseId: squat.id!,
        reps: 5,
        weightKg: 80,
      );
      expect(s2.isPersonalRecord, isFalse);

      // Beating with 90 kg IS a new PR.
      final s3 = await endpoints.workout.logSet(
        sessionA,
        workoutId: w.id!,
        exerciseId: squat.id!,
        reps: 3,
        weightKg: 90,
      );
      expect(s3.isPersonalRecord, isTrue);

      final summary = await endpoints.workout.weeklySummary(sessionA);
      expect(summary.workoutCount, 1);
      expect(summary.totalSets, 3);
      expect(summary.totalVolumeKg, (5 * 80) + (5 * 80) + (3 * 90));
      expect(summary.personalRecordsCount, 2);

      // User B cannot log to User A's workout or see User A's exercises.
      expect(await endpoints.workout.listExercises(sessionB), isEmpty);
      await expectLater(
        endpoints.workout.logSet(
          sessionB,
          workoutId: w.id!,
          exerciseId: squat.id!,
          reps: 5,
          weightKg: 100,
        ),
        throwsException,
      );
    });
  });
}
