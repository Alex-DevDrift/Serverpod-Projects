import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../helpers/auth_helper.dart';

class ShuttleEndpoint extends Endpoint {
  static const String _boardChannel = 'campus_shuttle_board_updates';

  Future<ShuttleOperator> ensureUser(Session session) async {
    final userId = requireAuthUserId(session);
    final existing = await ShuttleOperator.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(userId),
    );
    if (existing != null) return existing;

    final count = await ShuttleOperator.db.count(session);
    return ShuttleOperator.db.insertRow(
      session,
      ShuttleOperator(
        authUserId: userId,
        role: count == 0 ? 'operator' : 'rider',
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<void> _requireOperator(Session session, UuidValue userId) async {
    final op = await ShuttleOperator.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(userId),
    );
    if (op == null || op.role != 'operator') {
      throw Exception('Operator permission required.');
    }
  }

  Future<ShuttleRoute> createRoute(
    Session session, {
    required String code,
    required String name,
    required List<String> stopNames,
  }) async {
    final userId = requireAuthUserId(session);
    await _requireOperator(session, userId);

    return session.db.transaction((transaction) async {
      final route = await ShuttleRoute.db.insertRow(
        session,
        ShuttleRoute(
          code: code.trim().toUpperCase(),
          name: name.trim(),
          isFavourite: false,
          createdAt: DateTime.now().toUtc(),
        ),
        transaction: transaction,
      );
      for (var i = 0; i < stopNames.length; i++) {
        await ShuttleStop.db.insertRow(
          session,
          ShuttleStop(
            routeId: route.id!,
            name: stopNames[i].trim(),
            stopOrder: i,
          ),
          transaction: transaction,
        );
      }
      return route;
    });
  }

  Future<Trip> createTrip(
    Session session, {
    required int routeId,
    required String departureTime,
    required String destinationStop,
  }) async {
    final userId = requireAuthUserId(session);
    await _requireOperator(session, userId);
    final route = await ShuttleRoute.db.findById(session, routeId);
    if (route == null) throw Exception('Route not found.');

    return Trip.db.insertRow(
      session,
      Trip(
        routeId: routeId,
        routeName: route.name,
        departureTime: departureTime.trim(),
        destinationStop: destinationStop.trim(),
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<TripStatus> updateTripStatus(
    Session session, {
    required int tripId,
    required String status,
    int delayMinutes = 0,
    String note = '',
    int ttlMinutes = 60,
  }) async {
    final userId = requireAuthUserId(session);
    await _requireOperator(session, userId);
    if (!{'on_time', 'delayed', 'cancelled'}.contains(status)) {
      throw ArgumentError('Status must be on_time, delayed, or cancelled.');
    }

    final now = DateTime.now().toUtc();
    final expiresAt = now.add(Duration(minutes: ttlMinutes.clamp(1, 720)));
    final existing = await TripStatus.db.findFirstRow(
      session,
      where: (t) => t.tripId.equals(tripId),
    );
    final TripStatus saved;
    if (existing == null) {
      saved = await TripStatus.db.insertRow(
        session,
        TripStatus(
          tripId: tripId,
          status: status,
          delayMinutes: delayMinutes,
          note: note.trim(),
          updatedById: userId,
          updatedAt: now,
          expiresAt: expiresAt,
        ),
      );
    } else {
      saved = await TripStatus.db.updateRow(
        session,
        existing.copyWith(
          status: status,
          delayMinutes: delayMinutes,
          note: note.trim(),
          updatedById: userId,
          updatedAt: now,
          expiresAt: expiresAt,
        ),
      );
    }

    await session.messages.postMessage(_boardChannel, saved);
    return saved;
  }

  Future<List<ShuttleBoardRow>> listBoard(Session session) async {
    final trips = await Trip.db.find(
      session,
      orderByList: (t) => [t.departureTime.asc()],
    );
    final now = DateTime.now().toUtc();
    final rows = <ShuttleBoardRow>[];
    for (final trip in trips) {
      final status = await TripStatus.db.findFirstRow(
        session,
        where: (t) => t.tripId.equals(trip.id!),
      );
      // Stale statuses expire after expiresAt.
      final activeStatus =
          (status != null && status.expiresAt.isAfter(now)) ? status : null;
      rows.add(ShuttleBoardRow(trip: trip, status: activeStatus));
    }
    return rows;
  }

  Stream<TripStatus> watchBoard(Session session) async* {
    final stream = session.messages.createStream<TripStatus>(_boardChannel);
    await for (final ev in stream) {
      yield ev;
    }
  }
}
