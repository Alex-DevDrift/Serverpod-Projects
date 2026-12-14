import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'auth_helper.dart';

class ProfileEndpoint extends Endpoint {
  Future<UserProfile> getOrCreateProfile(Session session) async {
    final userId = requireAuthUserId(session);
    final existing = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(userId),
    );
    if (existing != null) return existing;

    final shortId = userId.toString().substring(0, 6);
    return UserProfile.db.insertRow(
      session,
      UserProfile(
        authUserId: userId,
        displayName: 'Member $shortId',
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<UserProfile> updateDisplayName(
    Session session,
    String displayName,
  ) async {
    final trimmed = displayName.trim();
    if (trimmed.isEmpty || trimmed.length > 60) {
      throw ArgumentError('Display name must be 1 to 60 characters.');
    }
    final profile = await getOrCreateProfile(session);
    return UserProfile.db.updateRow(
      session,
      profile.copyWith(displayName: trimmed),
    );
  }
}
