import 'package:serverpod/serverpod.dart';

import '../../endpoints/share_endpoint.dart';

class VaultDownloadRoute extends Route {
  @override
  Future<Result> handleCall(Session session, Request request) async {
    final segments = request.url.pathSegments;
    final rawToken = segments.isNotEmpty ? segments.last : '';
    final file = await ShareEndpoint.resolveTokenAndLog(
      session,
      rawToken,
      accessorLabel: 'Web Route Download',
    );
    if (file == null) {
      return Response.forbidden(
        body: Body.fromString('Invalid, expired, or revoked share link.'),
      );
    }
    return Response.ok(
      body: Body.fromData(file.bytes.buffer.asUint8List()),
      headers: Headers.fromMap({
        'content-disposition': ['attachment; filename="${file.fileName}"'],
      }),
    );
  }
}
