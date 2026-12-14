import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class GroupEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static String _requireUserId(Session session) {
    final userId = session.authenticated?.userIdentifier;
    if (userId == null || userId.isEmpty) {
      throw Exception('Authentication required.');
    }
    return userId;
  }

  static String _randomInviteCode() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final rand = Random.secure();
    return List.generate(8, (_) => chars[rand.nextInt(chars.length)]).join();
  }

  static Future<GroupMember> requireMember(
    Session session,
    int groupId,
    String userId,
  ) async {
    final member = await GroupMember.db.findFirstRow(
      session,
      where: (t) => t.groupId.equals(groupId) & t.userId.equals(userId),
    );
    if (member == null) {
      throw Exception('Group membership required.');
    }
    return member;
  }

  Future<ExpenseGroup> createGroup(
    Session session,
    String name,
    String description,
  ) async {
    final userId = _requireUserId(session);
    final cleanName = name.trim();
    if (cleanName.isEmpty || cleanName.length > 100) {
      throw Exception('Group name must be between 1 and 100 characters.');
    }

    return session.db.transaction((transaction) async {
      final now = DateTime.now().toUtc();
      final group = await ExpenseGroup.db.insertRow(
        session,
        ExpenseGroup(
          name: cleanName,
          description: description.trim(),
          inviteCode: _randomInviteCode(),
          createdByUserId: userId,
          createdAt: now,
        ),
        transaction: transaction,
      );
      await GroupMember.db.insertRow(
        session,
        GroupMember(
          groupId: group.id!,
          userId: userId,
          role: 'admin',
          joinedAt: now,
        ),
        transaction: transaction,
      );
      return group;
    });
  }

  Future<ExpenseGroup> joinByInviteCode(
    Session session,
    String inviteCode,
  ) async {
    final userId = _requireUserId(session);
    final code = inviteCode.trim().toUpperCase();
    final group = await ExpenseGroup.db.findFirstRow(
      session,
      where: (t) => t.inviteCode.equals(code),
    );
    if (group == null) {
      throw Exception('Invalid invite code.');
    }

    final existing = await GroupMember.db.findFirstRow(
      session,
      where: (t) => t.groupId.equals(group.id!) & t.userId.equals(userId),
    );
    if (existing == null) {
      await GroupMember.db.insertRow(
        session,
        GroupMember(
          groupId: group.id!,
          userId: userId,
          role: 'member',
          joinedAt: DateTime.now().toUtc(),
        ),
      );
    }
    return group;
  }

  Future<List<ExpenseGroup>> myGroups(Session session) async {
    final userId = _requireUserId(session);
    final memberships = await GroupMember.db.find(
      session,
      where: (t) => t.userId.equals(userId),
    );
    if (memberships.isEmpty) return [];
    final ids = memberships.map((m) => m.groupId).toSet();
    return ExpenseGroup.db.find(
      session,
      where: (t) => t.id.inSet(ids),
      orderByList: (t) => [t.createdAt.desc()],
    );
  }

  Future<List<GroupMember>> listMembers(Session session, int groupId) async {
    final userId = _requireUserId(session);
    await requireMember(session, groupId, userId);
    return GroupMember.db.find(
      session,
      where: (t) => t.groupId.equals(groupId),
      orderBy: (t) => t.joinedAt,
    );
  }
}
