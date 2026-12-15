import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Marks a class reminder as delivered exactly once.
class ClassReminderCall extends FutureCall<TimetableEntry> {
  @override
  Future<void> invoke(Session session, TimetableEntry? object) async {
    if (object?.id == null) return;
    final entry = await TimetableEntry.db.findById(session, object!.id!);
    if (entry == null || entry.reminderSentAt != null) return;

    await TimetableEntry.db.updateRow(
      session,
      entry.copyWith(reminderSentAt: DateTime.now().toUtc()),
    );
  }
}
