import 'package:serverpod/serverpod.dart';

import '../generated/future_calls.dart';
import '../generated/protocol.dart';
import '../helpers/auth_helper.dart';

class RoomEndpoint extends Endpoint {
  Future<RoomMember> ensureMember(Session session) async {
    final userId = requireAuthUserId(session);
    final existing = await RoomMember.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(userId),
    );
    if (existing != null) return existing;

    final total = await RoomMember.db.count(session);
    return RoomMember.db.insertRow(
      session,
      RoomMember(
        authUserId: userId,
        role: total == 0 ? 'approver' : 'member',
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<Room>> listRooms(Session session) async {
    final existing = await Room.db.find(
      session,
      orderByList: (t) => [t.name.asc()],
    );
    if (existing.isNotEmpty) return existing;

    final now = DateTime.now().toUtc();
    return Room.db.insert(session, [
      Room(name: 'Study Pod 1', capacity: 4, requiresApproval: false, createdAt: now),
      Room(name: 'Board Room A', capacity: 12, requiresApproval: true, createdAt: now),
    ]);
  }

  Future<RoomBooking> bookRoom(
    Session session, {
    required int roomId,
    required String purpose,
    required DateTime startAt,
    required DateTime endAt,
  }) async {
    final userId = requireAuthUserId(session);
    await ensureMember(session);
    final startUtc = startAt.toUtc();
    final endUtc = endAt.toUtc();
    if (!endUtc.isAfter(startUtc)) {
      throw ArgumentError('End time must be after start time.');
    }

    final booking = await session.db.transaction((transaction) async {
      final room = await Room.db.findById(
        session,
        roomId,
        transaction: transaction,
      );
      if (room == null) throw Exception('Room not found.');

      final overlaps = await RoomBooking.db.find(
        session,
        where: (t) =>
            t.roomId.equals(roomId) &
            t.status.equals('approved') &
            t.startAt.lessThan(endUtc) &
            t.endAt.greaterThan(startUtc),
        transaction: transaction,
      );
      if (overlaps.isNotEmpty) {
        throw Exception('Room already has an approved booking in this window.');
      }

      return RoomBooking.db.insertRow(
        session,
        RoomBooking(
          roomId: roomId,
          userId: userId,
          roomName: room.name,
          purpose: purpose.trim().isEmpty ? 'Meeting' : purpose.trim(),
          startAt: startUtc,
          endAt: endUtc,
          status: room.requiresApproval ? 'pending' : 'approved',
          createdAt: DateTime.now().toUtc(),
        ),
        transaction: transaction,
      );
    });

    if (booking.status == 'approved') {
      final remindAt = startUtc.subtract(const Duration(minutes: 15));
      await session.serverpod.futureCalls
          .callAtTime(remindAt.isAfter(DateTime.now().toUtc()) ? remindAt : DateTime.now().toUtc())
          .roomReminderCall
          .invoke(booking);
    }
    return booking;
  }

  Future<RoomBooking> approveBooking(Session session, int bookingId) async {
    final userId = requireAuthUserId(session);
    final actor = await ensureMember(session);
    if (actor.role != 'approver') {
      throw Exception('Approver permission required.');
    }

    final approved = await session.db.transaction((transaction) async {
      final b = await RoomBooking.db.findById(
        session,
        bookingId,
        transaction: transaction,
      );
      if (b == null) throw Exception('Booking not found.');

      final overlaps = await RoomBooking.db.find(
        session,
        where: (t) =>
            t.roomId.equals(b.roomId) &
            t.status.equals('approved') &
            t.startAt.lessThan(b.endAt) &
            t.endAt.greaterThan(b.startAt),
        transaction: transaction,
      );
      if (overlaps.isNotEmpty) {
        throw Exception('Another approved booking already occupies this slot.');
      }

      return RoomBooking.db.updateRow(
        session,
        b.copyWith(status: 'approved'),
        transaction: transaction,
      );
    });

    final remindAt = approved.startAt.subtract(const Duration(minutes: 15));
    final now = DateTime.now().toUtc();
    await session.serverpod.futureCalls
        .callAtTime(remindAt.isAfter(now) ? remindAt : now)
        .roomReminderCall
        .invoke(approved);
    return approved;
  }

  Future<RoomBooking> cancelBooking(Session session, int bookingId) async {
    final userId = requireAuthUserId(session);
    final b = await RoomBooking.db.findById(session, bookingId);
    if (b == null || b.userId != userId) {
      throw Exception('Booking not found.');
    }
    return RoomBooking.db.updateRow(session, b.copyWith(status: 'cancelled'));
  }

  Future<List<RoomBooking>> myBookings(Session session) async {
    final userId = requireAuthUserId(session);
    return RoomBooking.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      orderByList: (t) => [t.startAt.desc()],
    );
  }
}
