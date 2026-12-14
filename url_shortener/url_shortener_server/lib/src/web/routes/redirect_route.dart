import 'package:serverpod/serverpod.dart';

import '../../endpoints/link_endpoint.dart';

class RedirectRoute extends Route {
  @override
  Future<Result> handleCall(Session session, Request request) async {
    final segments = request.url.pathSegments;
    final slug = segments.isNotEmpty ? segments.last : '';
    final target = await LinkEndpoint.resolveAndRecordClick(session, slug);
    if (target == null) {
      return Response.notFound(body: Body.fromString('Short link not found.'));
    }
    return Response.found(Uri.parse(target));
  }
}
