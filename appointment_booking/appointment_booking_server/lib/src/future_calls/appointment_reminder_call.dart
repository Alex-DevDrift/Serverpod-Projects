import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class AppointmentReminderCall extends FutureCall<AppointmentReminderPayload> {
  @override
  Future<void> invoke(
    Session session,
    AppointmentReminderPayload? object,
  ) async {
    if (object == null) return;
    final appt = await Appointment.db.findById(session, object.appointmentId);
    if (appt == null || appt.status != 'booked') return;

    await AppointmentReminder.db.insertRow(
      session,
      AppointmentReminder(
        appointmentId: appt.id!,
        userId: appt.userId,
        message: 'Upcoming appointment at ${appt.startsAt.toIso8601String()}',
        dueAt: DateTime.now().toUtc(),
        dismissed: false,
      ),
    );
  }
}
