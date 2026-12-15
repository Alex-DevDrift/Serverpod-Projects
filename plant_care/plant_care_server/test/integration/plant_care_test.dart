import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given PlantEndpoint', (sessionBuilder, endpoints) {
    final userId = UuidValue.fromString('11111111-1111-4111-8111-111111111111');
    final sessionA = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        userId.toString(),
        <Scope>{},
      ),
    );

    test('watering resets due date, overdue first, timeline ordered', () async {
      final now = DateTime.now().toUtc();
      final overdue = await endpoints.plant.addPlant(
        sessionA,
        name: 'Fern',
        species: 'Boston Fern',
        wateringIntervalDays: 3,
        nextWateringAt: now.subtract(const Duration(days: 1)),
      );
      await endpoints.plant.addPlant(
        sessionA,
        name: 'Cactus',
        species: 'Succulent',
        wateringIntervalDays: 14,
        nextWateringAt: now.add(const Duration(days: 10)),
      );

      final ordered = await endpoints.plant.listPlants(sessionA);
      expect(ordered.first.name, 'Fern');
      expect(ordered.first.reminderDue, isTrue);

      final watered = await endpoints.plant.waterPlant(
        sessionA,
        plantId: overdue.id!,
        note: 'Soaked soil',
      );
      expect(watered.reminderDue, isFalse);
      expect(watered.nextWateringAt.isAfter(now), isTrue);

      await endpoints.plant.addPhoto(
        sessionA,
        plantId: overdue.id!,
        bytes: ByteData.sublistView(Uint8List.fromList([0xFF, 0xD8, 0xFF])),
        mimeType: 'image/jpeg',
        caption: 'Day 1',
      );
      await endpoints.plant.addPhoto(
        sessionA,
        plantId: overdue.id!,
        bytes: ByteData.sublistView(Uint8List.fromList([0xFF, 0xD8, 0xFF])),
        mimeType: 'image/jpeg',
        caption: 'Day 2',
      );

      final timeline = await endpoints.plant.listPhotoTimeline(
        sessionA,
        overdue.id!,
      );
      expect(timeline.map((p) => p.caption).toList(), ['Day 1', 'Day 2']);
    });
  });
}
