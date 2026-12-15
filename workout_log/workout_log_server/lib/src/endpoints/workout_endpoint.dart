import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../helpers/auth_helper.dart';

class WorkoutEndpoint extends Endpoint {
  Future<Exercise> createExercise(
    Session session, {
    required String name,
    required String muscleGroup,
  }) async {
    final userId = requireAuthUserId(session);
    final cleanName = name.trim();
    if (cleanName.isEmpty || cleanName.length > 80) {
      throw ArgumentError('Exercise name must be 1 to 80 characters.');
    }
    return Exercise.db.insertRow(
      session,
      Exercise(
        ownerId: userId,
        name: cleanName,
        muscleGroup: muscleGroup.trim().isEmpty ? 'Full Body' : muscleGroup.trim(),
        bestWeightKg: 0,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<Exercise>> listExercises(Session session) async {
    final userId = requireAuthUserId(session);
    return Exercise.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
      orderByList: (t) => [t.name.asc()],
    );
  }

  Future<Workout> startWorkout(
    Session session, {
    required String title,
    DateTime? performedAt,
  }) async {
    final userId = requireAuthUserId(session);
    final now = DateTime.now().toUtc();
    return Workout.db.insertRow(
      session,
      Workout(
        ownerId: userId,
        title: title.trim().isEmpty ? 'Workout Session' : title.trim(),
        performedAt: (performedAt ?? now).toUtc(),
        totalVolumeKg: 0,
        createdAt: now,
      ),
    );
  }

  Future<WorkoutSet> logSet(
    Session session, {
    required int workoutId,
    required int exerciseId,
    required int reps,
    required double weightKg,
  }) async {
    final userId = requireAuthUserId(session);
    if (reps <= 0 || weightKg < 0) {
      throw ArgumentError('Reps must be > 0 and weight >= 0.');
    }

    return session.db.transaction((transaction) async {
      final workout = await Workout.db.findById(
        session,
        workoutId,
        transaction: transaction,
      );
      if (workout == null || workout.ownerId != userId) {
        throw Exception('Workout not found.');
      }

      final exercise = await Exercise.db.findById(
        session,
        exerciseId,
        transaction: transaction,
      );
      if (exercise == null || exercise.ownerId != userId) {
        throw Exception('Exercise not found.');
      }

      // PR only when strictly beaten!
      final isPr = weightKg > exercise.bestWeightKg;
      if (isPr) {
        await Exercise.db.updateRow(
          session,
          exercise.copyWith(bestWeightKg: weightKg),
          transaction: transaction,
        );
      }

      final addedVolume = reps * weightKg;
      await Workout.db.updateRow(
        session,
        workout.copyWith(totalVolumeKg: workout.totalVolumeKg + addedVolume),
        transaction: transaction,
      );

      return WorkoutSet.db.insertRow(
        session,
        WorkoutSet(
          workoutId: workoutId,
          exerciseId: exerciseId,
          ownerId: userId,
          exerciseName: exercise.name,
          reps: reps,
          weightKg: weightKg,
          isPersonalRecord: isPr,
          createdAt: DateTime.now().toUtc(),
        ),
        transaction: transaction,
      );
    });
  }

  Future<List<Workout>> listWorkouts(Session session) async {
    final userId = requireAuthUserId(session);
    return Workout.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
      orderByList: (t) => [t.performedAt.desc()],
    );
  }

  Future<WeeklySummary> weeklySummary(Session session) async {
    final userId = requireAuthUserId(session);
    final now = DateTime.now().toUtc();
    final weekStart = now.subtract(const Duration(days: 7));

    final workouts = await Workout.db.find(
      session,
      where: (t) =>
          t.ownerId.equals(userId) & t.performedAt.greaterOrEquals(weekStart),
    );
    final workoutIds = workouts.map((w) => w.id).whereType<int>().toSet();
    final sets = await WorkoutSet.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
    );
    final weekSets = sets.where((s) => workoutIds.contains(s.workoutId)).toList();

    final totalVol = workouts.fold<double>(
      0,
      (sum, w) => sum + w.totalVolumeKg,
    );
    final prCount = weekSets.where((s) => s.isPersonalRecord).length;

    final allWorkouts = await Workout.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
      orderByList: (t) => [t.performedAt.desc()],
    );
    final days = allWorkouts
        .map((w) => DateTime.utc(w.performedAt.year, w.performedAt.month, w.performedAt.day))
        .toSet();
    var streak = 0;
    var cursor = DateTime.utc(now.year, now.month, now.day);
    while (days.contains(cursor)) {
      streak++;
      cursor = cursor.subtract(const Duration(days: 1));
    }

    return WeeklySummary(
      workoutCount: workouts.length,
      totalSets: weekSets.length,
      totalVolumeKg: totalVol,
      personalRecordsCount: prCount,
      currentStreakDays: streak,
    );
  }
}
