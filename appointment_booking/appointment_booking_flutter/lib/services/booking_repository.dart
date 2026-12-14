import 'package:appointment_booking_client/appointment_booking_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart'
    hide UserProfile;

abstract class BookingRepository {
  Future<void> signOut();
  Future<List<Provider>> listProviders();
  Future<Provider> upsertProvider(String name, String specialty, String zone);
  Future<AvailabilityRule> addRule(int weekday, int startMin, int endMin, int slotMin);
  Future<List<TimeSlot>> slots(int providerId, String dateYmd);
  Future<Appointment> book(int providerId, DateTime startsAt, DateTime endsAt, {String notes = ''});
  Future<Appointment> cancel(int appointmentId);
  Future<List<Appointment>> myAppointments();
  Future<List<Appointment>> providerSchedule();
  Future<List<AppointmentReminder>> listReminders();
  Future<bool> dismissReminder(int reminderId);
}

class ServerpodBookingRepository implements BookingRepository {
  final Client client;
  ServerpodBookingRepository(this.client);

  @override
  Future<void> signOut() => client.auth.signOutDevice();
  @override
  Future<List<Provider>> listProviders() => client.provider.listProviders();
  @override
  Future<Provider> upsertProvider(String name, String specialty, String zone) =>
      client.provider.upsertProvider(name, specialty, zone);
  @override
  Future<AvailabilityRule> addRule(int weekday, int startMin, int endMin, int slotMin) =>
      client.provider.addAvailabilityRule(weekday, startMin, endMin, slotMin);
  @override
  Future<List<TimeSlot>> slots(int providerId, String dateYmd) =>
      client.appointment.slots(providerId, dateYmd);
  @override
  Future<Appointment> book(int providerId, DateTime startsAt, DateTime endsAt, {String notes = ''}) =>
      client.appointment.book(providerId, startsAt, endsAt, notes: notes);
  @override
  Future<Appointment> cancel(int appointmentId) =>
      client.appointment.cancel(appointmentId);
  @override
  Future<List<Appointment>> myAppointments() =>
      client.appointment.myAppointments();
  @override
  Future<List<Appointment>> providerSchedule() =>
      client.appointment.providerSchedule();
  @override
  Future<List<AppointmentReminder>> listReminders() =>
      client.appointment.listReminders();
  @override
  Future<bool> dismissReminder(int reminderId) =>
      client.appointment.dismissReminder(reminderId);
}
