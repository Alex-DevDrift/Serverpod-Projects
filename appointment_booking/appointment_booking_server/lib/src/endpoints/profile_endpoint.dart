import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class ProfileEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static String requireUserId(Session session) {
    final userId = session.authenticated?.userIdentifier;
    if (userId == null || userId.isEmpty) {
      throw Exception('Authentication required.');
    }
    return userId;
  }

  Future<UserProfile> getProfile(Session session) async {
    final userId = requireUserId(session);
    final existing = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
    if (existing != null) return existing;
    final now = DateTime.now().toUtc();
    return UserProfile.db.insertRow(
      session,
      UserProfile(
        userId: userId,
        displayName: 'Member',
        role: 'user',
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<UserProfile> updateProfile(
    Session session,
    String displayName,
  ) async {
    final userId = requireUserId(session);
    final trimmed = displayName.trim();
    if (trimmed.isEmpty || trimmed.length > 80) {
      throw Exception('Display name must be between 1 and 80 characters.');
    }
    final existing = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
    final now = DateTime.now().toUtc();
    if (existing == null) {
      return UserProfile.db.insertRow(
        session,
        UserProfile(
          userId: userId,
          displayName: trimmed,
          role: 'user',
          createdAt: now,
          updatedAt: now,
        ),
      );
    }
    existing.displayName = trimmed;
    existing.updatedAt = now;
    return UserProfile.db.updateRow(session, existing);
  }
}
