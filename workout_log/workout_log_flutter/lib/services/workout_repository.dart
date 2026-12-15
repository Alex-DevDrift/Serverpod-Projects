import 'package:workout_log_client/workout_log_client.dart';

abstract class WorkoutRepository {
  Future<List<Exercise>> listExercises();
  Future<Exercise> createExercise({
    required String name,
    required String muscleGroup,
  });
  Future<List<Workout>> listWorkouts();
  Future<Workout> startWorkout(String title);
  Future<WorkoutSet> logSet({
    required int workoutId,
    required int exerciseId,
    required int reps,
    required double weightKg,
  });
  Future<WeeklySummary> weeklySummary();
}

class ServerpodWorkoutRepository implements WorkoutRepository {
  ServerpodWorkoutRepository(this.client);

  final Client client;

  @override
  Future<List<Exercise>> listExercises() => client.workout.listExercises();

  @override
  Future<Exercise> createExercise({
    required String name,
    required String muscleGroup,
  }) =>
      client.workout.createExercise(name: name, muscleGroup: muscleGroup);

  @override
  Future<List<Workout>> listWorkouts() => client.workout.listWorkouts();

  @override
  Future<Workout> startWorkout(String title) =>
      client.workout.startWorkout(title: title);

  @override
  Future<WorkoutSet> logSet({
    required int workoutId,
    required int exerciseId,
    required int reps,
    required double weightKg,
  }) =>
      client.workout.logSet(
        workoutId: workoutId,
        exerciseId: exerciseId,
        reps: reps,
        weightKg: weightKg,
      );

  @override
  Future<WeeklySummary> weeklySummary() => client.workout.weeklySummary();
}
