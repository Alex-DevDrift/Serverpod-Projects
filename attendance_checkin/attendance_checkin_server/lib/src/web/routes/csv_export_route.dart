import 'package:serverpod/serverpod.dart';

import '../../endpoints/session_endpoint.dart';
import '../../generated/protocol.dart';

class CsvExportRoute extends Route {
  @override
  Future<Result> handleCall(Session session, Request request) async {
    final userId = session.authenticated?.userIdentifier;
    final idStr = request.url.queryParameters['sessionId'];
    final sessionId = int.tryParse(idStr ?? '');
    if (userId == null || sessionId == null) {
      return Response.forbidden(
        body: Body.fromString('Authentication and valid sessionId required.'),
      );
    }

    final att = await AttendanceSession.db.findById(session, sessionId);
    if (att == null || att.organiserId != userId) {
      return Response.notFound(body: Body.fromString('Session not found.'));
    }

    final checkIns = await CheckIn.db.find(
      session,
      where: (t) => t.sessionId.equals(sessionId),
      orderBy: (t) => t.checkedInAt,
    );
    final csv = SessionEndpoint.buildCsv(checkIns);
    return Response.ok(
      body: Body.fromString(csv, mimeType: MimeType.plainText),
      headers: Headers.fromMap({
        'content-disposition': [
          'attachment; filename="attendance_${att.code}.csv"'
        ],
      }),
    );
  }
}
