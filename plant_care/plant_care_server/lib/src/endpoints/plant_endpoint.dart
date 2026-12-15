import 'dart:convert';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/future_calls.dart';
import '../generated/protocol.dart';
import '../helpers/auth_helper.dart';

class PlantEndpoint extends Endpoint {
  static const int maxPhotoBytes = 2 * 1024 * 1024;
  static const Set<String> allowedMimes = {'image/jpeg', 'image/png', 'image/webp'};

  Future<Plant> addPlant(
    Session session, {
    required String name,
    required String species,
    required int wateringIntervalDays,
    DateTime? nextWateringAt,
  }) async {
    final userId = requireAuthUserId(session);
    if (name.trim().isEmpty || wateringIntervalDays < 1) {
      throw ArgumentError('Plant name and positive watering interval required.');
    }
    final now = DateTime.now().toUtc();
    final due = (nextWateringAt ?? now.add(Duration(days: wateringIntervalDays))).toUtc();
    final saved = await Plant.db.insertRow(
      session,
      Plant(
        ownerId: userId,
        name: name.trim(),
        species: species.trim().isEmpty ? 'Houseplant' : species.trim(),
        wateringIntervalDays: wateringIntervalDays,
        nextWateringAt: due,
        reminderDue: !due.isAfter(now),
        createdAt: now,
      ),
    );
    await session.serverpod.futureCalls
        .callAtTime(due.isAfter(now) ? due : now)
        .wateringReminderCall
        .invoke(saved);
    return saved;
  }

  Future<List<Plant>> listPlants(Session session) async {
    final userId = requireAuthUserId(session);
    // Overdue first: earliest nextWateringAt first.
    return Plant.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
      orderByList: (t) => [t.nextWateringAt.asc()],
    );
  }

  Future<Plant> waterPlant(
    Session session, {
    required int plantId,
    String note = 'Watered',
  }) async {
    final userId = requireAuthUserId(session);
    final plant = await Plant.db.findById(session, plantId);
    if (plant == null || plant.ownerId != userId) {
      throw Exception('Plant not found.');
    }

    final now = DateTime.now().toUtc();
    final nextDue = now.add(Duration(days: plant.wateringIntervalDays));
    final updated = await session.db.transaction((transaction) async {
      await CareLog.db.insertRow(
        session,
        CareLog(
          plantId: plantId,
          ownerId: userId,
          action: 'water',
          note: note.trim(),
          loggedAt: now,
        ),
        transaction: transaction,
      );
      return Plant.db.updateRow(
        session,
        plant.copyWith(nextWateringAt: nextDue, reminderDue: false),
        transaction: transaction,
      );
    });

    await session.serverpod.futureCalls
        .callAtTime(nextDue)
        .wateringReminderCall
        .invoke(updated);
    return updated;
  }

  Future<PlantPhoto> addPhoto(
    Session session, {
    required int plantId,
    required ByteData bytes,
    required String mimeType,
    String caption = '',
  }) async {
    final userId = requireAuthUserId(session);
    final plant = await Plant.db.findById(session, plantId);
    if (plant == null || plant.ownerId != userId) {
      throw Exception('Plant not found.');
    }
    if (bytes.lengthInBytes == 0 || bytes.lengthInBytes > maxPhotoBytes) {
      throw ArgumentError('Photo must be 1 byte to 2 MB.');
    }
    final mime = mimeType.trim().toLowerCase();
    if (!allowedMimes.contains(mime)) {
      throw ArgumentError('Photo must be image/jpeg, image/png, or image/webp.');
    }
    final raw = bytes.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes);
    return PlantPhoto.db.insertRow(
      session,
      PlantPhoto(
        plantId: plantId,
        ownerId: userId,
        mimeType: mime,
        bytesBase64: base64Encode(raw),
        caption: caption.trim(),
        takenAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<PlantPhoto>> listPhotoTimeline(
    Session session,
    int plantId,
  ) async {
    final userId = requireAuthUserId(session);
    final plant = await Plant.db.findById(session, plantId);
    if (plant == null || plant.ownerId != userId) {
      throw Exception('Plant not found.');
    }
    return PlantPhoto.db.find(
      session,
      where: (t) => t.plantId.equals(plantId) & t.ownerId.equals(userId),
      orderByList: (t) => [t.takenAt.asc(), t.id.asc()],
    );
  }
}
