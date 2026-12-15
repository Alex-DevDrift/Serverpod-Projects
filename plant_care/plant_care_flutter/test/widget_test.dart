import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plant_care/screens/plant_home_screen.dart';
import 'package:plant_care/services/plant_repository.dart';
import 'package:plant_care/theme/app_theme.dart';
import 'package:plant_care_client/plant_care_client.dart';

class _FakePlantRepository implements PlantRepository {
  final List<Plant> _plants = [];
  final _userId = UuidValue.fromString('11111111-1111-4111-8111-111111111111');

  @override
  Future<Plant> addPlant({
    required String name,
    required String species,
    required int wateringIntervalDays,
  }) async {
    final p = Plant(
      id: _plants.length + 1,
      ownerId: _userId,
      name: name,
      species: species.isEmpty ? 'Houseplant' : species,
      wateringIntervalDays: wateringIntervalDays,
      nextWateringAt: DateTime.utc(2026, 1, 1),
      reminderDue: true,
      createdAt: DateTime.utc(2026, 1, 1),
    );
    _plants.add(p);
    return p;
  }

  @override
  Future<List<Plant>> listPlants() async => List.of(_plants);

  @override
  Future<Plant> waterPlant({
    required int plantId,
    String note = 'Watered',
  }) async {
    final idx = _plants.indexWhere((p) => p.id == plantId);
    _plants[idx] = _plants[idx].copyWith(reminderDue: false);
    return _plants[idx];
  }
}

void main() {
  testWidgets('Add plant and water it to clear due status', (tester) async {
    final repo = _FakePlantRepository();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: PlantHomeScreen(repository: repo),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Plant name'),
      'Monstera',
    );
    await tester.tap(find.text('Save Plant'));
    await tester.pumpAndSettle();

    expect(find.text('Watering due now'), findsOneWidget);
    await tester.tap(find.text('Water'));
    await tester.pumpAndSettle();
    expect(find.text('Every 3 day(s)'), findsOneWidget);
  });
}
