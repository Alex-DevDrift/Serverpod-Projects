import 'package:attendance_checkin_client/attendance_checkin_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart'
    hide UserProfile;

abstract class AttendanceRepository {
  Future<void> signOut();
  Future<AttendanceSession> createSession(String title, {int durationMinutes = 60});
  Future<AttendanceSession> closeSession(int sessionId);
  Future<List<AttendanceSession>> mySessions();
  Future<CheckIn> checkIn(String code, String participantId, String participantName);
  Stream<PresentListUpdate> presentList(int sessionId);
  Future<String> exportCsv(int sessionId);
}

class ServerpodAttendanceRepository implements AttendanceRepository {
  final Client client;
  ServerpodAttendanceRepository(this.client);

  @override
  Future<void> signOut() => client.auth.signOutDevice();
  @override
  Future<AttendanceSession> createSession(String title, {int durationMinutes = 60}) =>
      client.session.create(title, durationMinutes: durationMinutes);
  @override
  Future<AttendanceSession> closeSession(int sessionId) =>
      client.session.close(sessionId);
  @override
  Future<List<AttendanceSession>> mySessions() => client.session.mySessions();
  @override
  Future<CheckIn> checkIn(String code, String participantId, String participantName) =>
      client.session.checkIn(code, participantId, participantName);
  @override
  Stream<PresentListUpdate> presentList(int sessionId) =>
      client.session.presentList(sessionId);
  @override
  Future<String> exportCsv(int sessionId) => client.session.exportCsv(sessionId);
}
