import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/future_calls.dart';
import '../generated/protocol.dart';
import '../helpers/auth_helper.dart';

class PassEndpoint extends Endpoint {
  static const String _insideChannel = 'visitor_gate_inside_now';

  static String _randomCode() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final rng = Random.secure();
    return 'GP-${List.generate(6, (_) => chars[rng.nextInt(chars.length)]).join()}';
  }

  Future<GateRole> ensureRole(
    Session session, {
    String preferredRole = 'host',
  }) async {
    final userId = requireAuthUserId(session);
    final existing = await GateRole.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(userId),
    );
    if (existing != null) return existing;

    final role = preferredRole == 'gate' ? 'gate' : 'host';
    return GateRole.db.insertRow(
      session,
      GateRole(
        authUserId: userId,
        role: role,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<VisitorPass> createPass(
    Session session, {
    required String visitorLabel,
    required String purpose,
    int validHours = 8,
  }) async {
    final userId = requireAuthUserId(session);
    await ensureRole(session, preferredRole: 'host');
    if (visitorLabel.trim().isEmpty) {
      throw ArgumentError('Visitor label is required.');
    }

    final now = DateTime.now().toUtc();
    final expiresAt = now.add(Duration(hours: validHours.clamp(1, 72)));
    final pass = await VisitorPass.db.insertRow(
      session,
      VisitorPass(
        hostId: userId,
        visitorLabel: visitorLabel.trim(),
        purpose: purpose.trim().isEmpty ? 'Visit' : purpose.trim(),
        passCode: _randomCode(),
        status: 'active',
        expiresAt: expiresAt,
        createdAt: now,
      ),
    );

    await session.serverpod.futureCalls
        .callAtTime(expiresAt)
        .passExpiryCall
        .invoke(pass);
    return pass;
  }

  Future<VisitorPass> cancelPass(Session session, int passId) async {
    final userId = requireAuthUserId(session);
    final role = await ensureRole(session);
    final pass = await VisitorPass.db.findById(session, passId);
    if (pass == null) throw Exception('Pass not found.');
    if (pass.hostId != userId && role.role != 'admin') {
      throw Exception('Host or admin permission required to cancel.');
    }
    return VisitorPass.db.updateRow(
      session,
      pass.copyWith(status: 'cancelled'),
    );
  }

  Future<VisitLog> checkIn(Session session, String passCode) async {
    final userId = requireAuthUserId(session);
    final staff = await ensureRole(session, preferredRole: 'gate');
    if (staff.role != 'gate' && staff.role != 'admin') {
      throw Exception('Gate staff permission required.');
    }

    final clean = passCode.trim().toUpperCase();
    final log = await session.db.transaction((transaction) async {
      final pass = await VisitorPass.db.findFirstRow(
        session,
        where: (t) => t.passCode.equals(clean),
        transaction: transaction,
      );
      if (pass == null) throw Exception('Pass not found.');
      final now = DateTime.now().toUtc();
      if (pass.status != 'active' || now.isAfter(pass.expiresAt)) {
        throw Exception('Pass is expired, cancelled, or already used.');
      }

      await VisitorPass.db.updateRow(
        session,
        pass.copyWith(status: 'checked_in'),
        transaction: transaction,
      );
      return VisitLog.db.insertRow(
        session,
        VisitLog(
          passId: pass.id!,
          visitorLabel: pass.visitorLabel,
          passCode: pass.passCode,
          checkedInById: userId,
          checkedInAt: now,
        ),
        transaction: transaction,
      );
    });

    await session.messages.postMessage(_insideChannel, log);
    return log;
  }

  Future<VisitLog> checkOut(Session session, int visitLogId) async {
    requireAuthUserId(session);
    final staff = await ensureRole(session, preferredRole: 'gate');
    if (staff.role != 'gate' && staff.role != 'admin') {
      throw Exception('Gate staff permission required.');
    }

    final log = await VisitLog.db.findById(session, visitLogId);
    if (log == null) throw Exception('Visit log not found.');
    final updated = await VisitLog.db.updateRow(
      session,
      log.copyWith(checkedOutAt: DateTime.now().toUtc()),
    );
    await session.messages.postMessage(_insideChannel, updated);
    return updated;
  }

  Future<List<VisitLog>> insideNow(Session session) async {
    requireAuthUserId(session);
    return VisitLog.db.find(
      session,
      where: (t) => t.checkedOutAt.equals(null),
      orderByList: (t) => [t.checkedInAt.desc()],
    );
  }

  Future<List<VisitorPass>> listMyPasses(Session session) async {
    final userId = requireAuthUserId(session);
    return VisitorPass.db.find(
      session,
      where: (t) => t.hostId.equals(userId),
      orderByList: (t) => [t.createdAt.desc()],
    );
  }

  Stream<VisitLog> watchInside(Session session) async* {
    requireAuthUserId(session);
    final stream = session.messages.createStream<VisitLog>(_insideChannel);
    await for (final ev in stream) {
      yield ev;
    }
  }
}
