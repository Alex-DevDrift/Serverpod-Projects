import 'package:serverpod/serverpod.dart';

import '../generated/future_calls.dart';
import '../generated/protocol.dart';
import '../helpers/auth_helper.dart';

class ParkingEndpoint extends Endpoint {
  Future<List<ParkingSlot>> listSlots(Session session, {String? zone}) async {
    final existing = await ParkingSlot.db.find(
      session,
      where: (t) => t.isActive.equals(true),
      orderByList: (t) => [t.zone.asc(), t.code.asc()],
    );
    if (existing.isEmpty) {
      final now = DateTime.now().toUtc();
      await ParkingSlot.db.insert(session, [
        ParkingSlot(code: 'A-01', zone: 'Zone A', isActive: true, createdAt: now),
        ParkingSlot(code: 'A-02', zone: 'Zone A', isActive: true, createdAt: now),
        ParkingSlot(code: 'B-01', zone: 'Zone B', isActive: true, createdAt: now),
      ]);
      return listSlots(session, zone: zone);
    }
    final z = zone?.trim().toLowerCase() ?? '';
    if (z.isEmpty) return existing;
    return existing.where((s) => s.zone.toLowerCase() == z).toList();
  }

  Future<ParkingSlot> addSlot(
    Session session, {
    required String code,
    required String zone,
  }) async {
    requireAuthUserId(session);
    return ParkingSlot.db.insertRow(
      session,
      ParkingSlot(
        code: code.trim().toUpperCase(),
        zone: zone.trim(),
        isActive: true,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<Booking> bookSlot(
    Session session, {
    required int slotId,
    required String vehiclePlate,
    required DateTime startAt,
    required DateTime endAt,
  }) async {
    final userId = requireAuthUserId(session);
    final startUtc = startAt.toUtc();
    final endUtc = endAt.toUtc();
    if (!endUtc.isAfter(startUtc)) {
      throw ArgumentError('End time must be after start time.');
    }

    final saved = await session.db.transaction((transaction) async {
      final slot = await ParkingSlot.db.findById(
        session,
        slotId,
        transaction: transaction,
      );
      if (slot == null || !slot.isActive) {
        throw Exception('Parking slot not found or inactive.');
      }

      final active = await Booking.db.find(
        session,
        where: (t) =>
            t.slotId.equals(slotId) &
            t.status.equals('booked') &
            t.startAt.lessThan(endUtc) &
            t.endAt.greaterThan(startUtc),
        transaction: transaction,
      );
      if (active.isNotEmpty) {
        throw Exception('Slot already booked for this time window.');
      }

      return Booking.db.insertRow(
        session,
        Booking(
          slotId: slotId,
          userId: userId,
          slotCode: slot.code,
          vehiclePlate: vehiclePlate.trim().toUpperCase(),
          startAt: startUtc,
          endAt: endUtc,
          status: 'booked',
          createdAt: DateTime.now().toUtc(),
        ),
        transaction: transaction,
      );
    });

    final grace = startUtc.add(const Duration(minutes: 15));
    await session.serverpod.futureCalls
        .callAtTime(grace)
        .noShowExpiryCall
        .invoke(saved);
    return saved;
  }

  Future<Booking> cancelBooking(Session session, int bookingId) async {
    final userId = requireAuthUserId(session);
    final b = await Booking.db.findById(session, bookingId);
    if (b == null || b.userId != userId) {
      throw Exception('Booking not found.');
    }
    return Booking.db.updateRow(session, b.copyWith(status: 'cancelled'));
  }

  Future<List<Booking>> myBookings(Session session) async {
    final userId = requireAuthUserId(session);
    return Booking.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      orderByList: (t) => [t.startAt.desc()],
    );
  }
}
