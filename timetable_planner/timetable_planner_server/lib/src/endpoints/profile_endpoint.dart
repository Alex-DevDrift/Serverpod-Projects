import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Manages the authenticated user's profile.
class ProfileEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  String _requireUserId(Session session) {
    final userId = session.authenticated?.userIdentifier;
    if (userId == null || userId.isEmpty) {
      throw Exception('Authentication required.');
    }
    return userId;
  }

  /// Returns the current user's profile, creating a default one on first access.
  Future<UserProfile> getProfile(Session session) async {
    final userId = _requireUserId(session);
    final existing = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
    if (existing != null) {
      return existing;
    }
    final now = DateTime.now().toUtc();
    return UserProfile.db.insertRow(
      session,
      UserProfile(
        userId: userId,
        displayName: 'Member',
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  /// Updates the current user's display name.
  Future<UserProfile> updateProfile(
    Session session,
    String displayName,
  ) async {
    final userId = _requireUserId(session);
    final trimmed = displayName.trim();
    if (trimmed.isEmpty) {
      throw Exception('Display name cannot be empty.');
    }
    if (trimmed.length > 80) {
      throw Exception('Display name must be 80 characters or fewer.');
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
