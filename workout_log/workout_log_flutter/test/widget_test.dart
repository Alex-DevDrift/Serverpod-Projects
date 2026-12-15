import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:workout_log/screens/workout_home_screen.dart';
import 'package:workout_log/services/workout_repository.dart';
import 'package:workout_log/theme/app_theme.dart';
import 'package:workout_log_client/workout_log_client.dart';

class _FakeWorkoutRepository implements WorkoutRepository {
  final List<Exercise> _exercises = [];
  final List<Workout> _workouts = [];
  final _userId = UuidValue.fromString('11111111-1111-4111-8111-111111111111');
  double _volume = 0;

  @override
  Future<Exercise> createExercise({
    required String name,
    required String muscleGroup,
  }) async {
    final ex = Exercise(
      id: _exercises.length + 1,
      ownerId: _userId,
      name: name,
      muscleGroup: muscleGroup,
      bestWeightKg: 0,
      createdAt: DateTime.utc(2026, 1, 1),
    );
    _exercises.add(ex);
    return ex;
  }

  @override
  Future<List<Exercise>> listExercises() async => List.of(_exercises);

  @override
  Future<Workout> startWorkout(String title) async {
    final w = Workout(
      id: _workouts.length + 1,
      ownerId: _userId,
      title: title,
      performedAt: DateTime.utc(2026, 1, 1),
      totalVolumeKg: 0,
      createdAt: DateTime.utc(2026, 1, 1),
    );
    _workouts.add(w);
    return w;
  }

  @override
  Future<List<Workout>> listWorkouts() async => List.of(_workouts);

  @override
  Future<WorkoutSet> logSet({
    required int workoutId,
    required int exerciseId,
    required int reps,
    required double weightKg,
  }) async {
    _volume += reps * weightKg;
    final idx = _exercises.indexWhere((e) => e.id == exerciseId);
    final ex = _exercises[idx];
    final isPr = weightKg > ex.bestWeightKg;
    if (isPr) _exercises[idx] = ex.copyWith(bestWeightKg: weightKg);
    return WorkoutSet(
      id: 1,
      workoutId: workoutId,
      exerciseId: exerciseId,
      ownerId: _userId,
      exerciseName: ex.name,
      reps: reps,
      weightKg: weightKg,
      isPersonalRecord: isPr,
      createdAt: DateTime.utc(2026, 1, 1),
    );
  }

  @override
  Future<WeeklySummary> weeklySummary() async => WeeklySummary(
        workoutCount: _workouts.length,
        totalSets: _volume > 0 ? 1 : 0,
        totalVolumeKg: _volume,
        personalRecordsCount: _volume > 0 ? 1 : 0,
        currentStreakDays: 1,
      );
}

void main() {
  testWidgets('Log exercise set and detect personal record', (tester) async {
    final repo = _FakeWorkoutRepository();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: WorkoutHomeScreen(repository: repo),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Exercise'),
      'Deadlift',
    );
    await tester.tap(find.text('Log Set'));
    await tester.pumpAndSettle();

    expect(find.textContaining('New personal record on Deadlift'), findsOneWidget);
  });
}
