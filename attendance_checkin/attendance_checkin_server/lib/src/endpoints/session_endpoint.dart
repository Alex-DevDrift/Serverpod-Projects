import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'profile_endpoint.dart';

class SessionEndpoint extends Endpoint {
  static String _channel(int sessionId) => 'attendance_$sessionId';

  static String _randomCode() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final rand = Random.secure();
    return List.generate(6, (_) => chars[rand.nextInt(chars.length)]).join();
  }

  static String escapeCsv(String value) {
    if (value.contains(',') || value.contains('"') || value.contains('\n')) {
      return '"${value.replaceAll('"', '""')}"';
    }
    return value;
  }

  static String buildCsv(List<CheckIn> checkIns) {
    final buf = StringBuffer('participantId,participantName,checkedInAt\n');
    for (final c in checkIns) {
      buf.writeln(
        '${escapeCsv(c.participantId)},${escapeCsv(c.participantName)},${c.checkedInAt.toIso8601String()}',
      );
    }
    return buf.toString();
  }

  Future<PresentListUpdate> _buildUpdate(
    Session session,
    AttendanceSession attSession,
  ) async {
    final list = await CheckIn.db.find(
      session,
      where: (t) => t.sessionId.equals(attSession.id!),
      orderBy: (t) => t.checkedInAt,
    );
    return PresentListUpdate(session: attSession, checkIns: list);
  }

  Future<AttendanceSession> create(
    Session session,
    String title, {
    int durationMinutes = 60,
  }) async {
    final organiserId = ProfileEndpoint.requireUserId(session);
    final cleanTitle = title.trim();
    if (cleanTitle.isEmpty || cleanTitle.length > 140) {
      throw Exception('Session title must be between 1 and 140 characters.');
    }
    if (durationMinutes < 1 || durationMinutes > 480) {
      throw Exception('Duration must be between 1 and 480 minutes.');
    }
    final now = DateTime.now().toUtc();
    return AttendanceSession.db.insertRow(
      session,
      AttendanceSession(
        organiserId: organiserId,
        title: cleanTitle,
        code: _randomCode(),
        status: 'open',
        expiresAt: now.add(Duration(minutes: durationMinutes)),
        createdAt: now,
      ),
    );
  }

  Future<AttendanceSession> close(Session session, int sessionId) async {
    final organiserId = ProfileEndpoint.requireUserId(session);
    final att = await AttendanceSession.db.findById(session, sessionId);
    if (att == null || att.organiserId != organiserId) {
      throw Exception('Session not found.');
    }
    att.status = 'closed';
    final updated = await AttendanceSession.db.updateRow(session, att);
    final update = await _buildUpdate(session, updated);
    session.messages.postMessage(_channel(sessionId), update);
    return updated;
  }

  Future<List<AttendanceSession>> mySessions(Session session) async {
    final organiserId = ProfileEndpoint.requireUserId(session);
    return AttendanceSession.db.find(
      session,
      where: (t) => t.organiserId.equals(organiserId),
      orderByList: (t) => [t.createdAt.desc()],
    );
  }

  Future<CheckIn> checkIn(
    Session session,
    String code,
    String participantId,
    String participantName,
  ) async {
    final cleanCode = code.trim().toUpperCase();
    final att = await AttendanceSession.db.findFirstRow(
      session,
      where: (t) => t.code.equals(cleanCode),
    );
    if (att == null) {
      throw Exception('Session code not found.');
    }
    if (att.status != 'open' || !att.expiresAt.isAfter(DateTime.now().toUtc())) {
      throw Exception('This session is closed or expired.');
    }

    final cleanPid = participantId.trim();
    final cleanName = participantName.trim();
    if (cleanPid.isEmpty || cleanName.isEmpty) {
      throw Exception('Participant ID and name are required.');
    }

    final existing = await CheckIn.db.findFirstRow(
      session,
      where: (t) =>
          t.sessionId.equals(att.id!) & t.participantId.equals(cleanPid),
    );
    if (existing != null) {
      throw Exception('Participant has already checked in.');
    }

    final created = await CheckIn.db.insertRow(
      session,
      CheckIn(
        sessionId: att.id!,
        participantId: cleanPid,
        participantName: cleanName,
        checkedInAt: DateTime.now().toUtc(),
      ),
    );
    final update = await _buildUpdate(session, att);
    session.messages.postMessage(_channel(att.id!), update);
    return created;
  }

  Stream<PresentListUpdate> presentList(
    Session session,
    int sessionId,
  ) async* {
    final organiserId = ProfileEndpoint.requireUserId(session);
    final att = await AttendanceSession.db.findById(session, sessionId);
    if (att == null || att.organiserId != organiserId) {
      throw Exception('Session not found.');
    }
    yield await _buildUpdate(session, att);
    yield* session.messages.createStream<PresentListUpdate>(_channel(sessionId));
  }

  Future<String> exportCsv(Session session, int sessionId) async {
    final organiserId = ProfileEndpoint.requireUserId(session);
    final att = await AttendanceSession.db.findById(session, sessionId);
    if (att == null || att.organiserId != organiserId) {
      throw Exception('Session not found.');
    }
    final list = await CheckIn.db.find(
      session,
      where: (t) => t.sessionId.equals(sessionId),
      orderBy: (t) => t.checkedInAt,
    );
    return buildCsv(list);
  }
}
