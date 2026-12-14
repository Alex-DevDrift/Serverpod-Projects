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

  static Future<String> getRole(Session session, String userId) async {
    final p = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
    return p?.role ?? 'candidate';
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
        role: 'candidate',
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<UserProfile> updateProfile(
    Session session,
    String displayName, {
    String? role,
  }) async {
    final userId = requireUserId(session);
    final cleanName = displayName.trim();
    if (cleanName.isEmpty || cleanName.length > 80) {
      throw Exception('Display name must be between 1 and 80 characters.');
    }
    if (role != null &&
        role != 'candidate' &&
        role != 'employer' &&
        role != 'moderator') {
      throw Exception('Role must be candidate, employer, or moderator.');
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
          displayName: cleanName,
          role: role ?? 'candidate',
          createdAt: now,
          updatedAt: now,
        ),
      );
    }
    existing.displayName = cleanName;
    if (role != null) existing.role = role;
    existing.updatedAt = now;
    return UserProfile.db.updateRow(session, existing);
  }
}
