import 'package:flutter/material.dart';
import 'package:workout_log_client/workout_log_client.dart';

import '../services/workout_repository.dart';
import '../theme/app_theme.dart';

class WorkoutHomeScreen extends StatefulWidget {
  const WorkoutHomeScreen({
    super.key,
    required this.repository,
    this.onSignOut,
  });

  final WorkoutRepository repository;
  final VoidCallback? onSignOut;

  @override
  State<WorkoutHomeScreen> createState() => _WorkoutHomeScreenState();
}

class _WorkoutHomeScreenState extends State<WorkoutHomeScreen> {
  bool _loading = true;
  List<Exercise> _exercises = const [];
  List<Workout> _workouts = const [];
  WeeklySummary? _summary;
  String? _prBanner;

  final _exerciseController = TextEditingController();
  final _repsController = TextEditingController(text: '5');
  final _weightController = TextEditingController(text: '60');

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  @override
  void dispose() {
    _exerciseController.dispose();
    _repsController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  Future<void> _loadAll() async {
    setState(() => _loading = true);
    final exercises = await widget.repository.listExercises();
    final workouts = await widget.repository.listWorkouts();
    final summary = await widget.repository.weeklySummary();
    if (!mounted) return;
    setState(() {
      _exercises = exercises;
      _workouts = workouts;
      _summary = summary;
      _loading = false;
    });
  }

  Future<void> _addExerciseAndSet() async {
    final name = _exerciseController.text.trim();
    if (name.isEmpty) return;
    final reps = int.tryParse(_repsController.text.trim()) ?? 5;
    final weight = double.tryParse(_weightController.text.trim()) ?? 0;

    final ex = await widget.repository.createExercise(
      name: name,
      muscleGroup: 'Strength',
    );
    final workout = _workouts.isNotEmpty
        ? _workouts.first
        : await widget.repository.startWorkout('Training Session');
    final logged = await widget.repository.logSet(
      workoutId: workout.id!,
      exerciseId: ex.id!,
      reps: reps,
      weightKg: weight,
    );
    _exerciseController.clear();
    setState(() {
      _prBanner = logged.isPersonalRecord
          ? 'New personal record on ${logged.exerciseName}: ${logged.weightKg} kg'
          : null;
    });
    await _loadAll();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Workout Log'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppTheme.border),
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: _loadAll,
            icon: const Icon(Icons.refresh),
          ),
          if (widget.onSignOut != null)
            IconButton(
              tooltip: 'Sign out',
              onPressed: widget.onSignOut,
              icon: const Icon(Icons.logout),
            ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 880),
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    if (_summary != null)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            '7-Day Summary: ${_summary!.workoutCount} workout(s) • '
                            '${_summary!.totalSets} set(s) • '
                            '${_summary!.totalVolumeKg.toStringAsFixed(1)} kg volume • '
                            '${_summary!.personalRecordsCount} PR(s)',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    if (_prBanner != null) ...[
                      const SizedBox(height: 12),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Text(
                            _prBanner!,
                            style: const TextStyle(
                              color: AppTheme.accent,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Text(
                              'Quick Log Set',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              controller: _exerciseController,
                              decoration: const InputDecoration(
                                labelText: 'Exercise',
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: _repsController,
                                    decoration: const InputDecoration(
                                      labelText: 'Reps',
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextField(
                                    controller: _weightController,
                                    decoration: const InputDecoration(
                                      labelText: 'Weight (kg)',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: _addExerciseAndSet,
                              child: const Text('Log Set'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ..._exercises.map(
                      (e) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Card(
                          child: ListTile(
                            title: Text(e.name),
                            trailing: Text(
                              'PR: ${e.bestWeightKg} kg',
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                color: AppTheme.accent,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
