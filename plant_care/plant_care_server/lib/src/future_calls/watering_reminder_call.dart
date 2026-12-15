import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Flags a plant as reminder-due when its watering interval elapses.
class WateringReminderCall extends FutureCall<Plant> {
  @override
  Future<void> invoke(Session session, Plant? object) async {
    if (object?.id == null) return;
    final p = await Plant.db.findById(session, object!.id!);
    if (p == null) return;
    if (!DateTime.now().toUtc().isBefore(p.nextWateringAt)) {
      await Plant.db.updateRow(session, p.copyWith(reminderDue: true));
    }
  }
}
