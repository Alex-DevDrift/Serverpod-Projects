import 'package:club_events_client/club_events_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart'
    hide UserProfile;

abstract class EventsRepository {
  Future<UserProfile> getProfile();
  Future<UserProfile> updateProfile(String displayName, {String? role});
  Future<void> signOut();

  Future<List<EventSummary>> listUpcoming();
  Future<List<EventSummary>> myRsvps();
  Future<Event> createEvent({
    required String title,
    required String description,
    required String venueZone,
    required DateTime startsAt,
    required DateTime endsAt,
    required int capacity,
  });
  Future<Rsvp> rsvp(int eventId);
  Future<Rsvp> cancelRsvp(int eventId);
  Future<List<Rsvp>> attendees(int eventId);
  Future<List<EventReminder>> listReminders();
  Future<bool> dismissReminder(int reminderId);
}

class ServerpodEventsRepository implements EventsRepository {
  final Client client;
  ServerpodEventsRepository(this.client);

  @override
  Future<UserProfile> getProfile() => client.profile.getProfile();
  @override
  Future<UserProfile> updateProfile(String displayName, {String? role}) =>
      client.profile.updateProfile(displayName, role: role);
  @override
  Future<void> signOut() => client.auth.signOutDevice();

  @override
  Future<List<EventSummary>> listUpcoming() => client.event.listUpcoming();
  @override
  Future<List<EventSummary>> myRsvps() => client.event.myRsvps();
  @override
  Future<Event> createEvent({
    required String title,
    required String description,
    required String venueZone,
    required DateTime startsAt,
    required DateTime endsAt,
    required int capacity,
  }) =>
      client.event.create(
        title,
        description,
        venueZone,
        startsAt,
        endsAt,
        capacity,
      );
  @override
  Future<Rsvp> rsvp(int eventId) => client.event.rsvp(eventId);
  @override
  Future<Rsvp> cancelRsvp(int eventId) => client.event.cancelRsvp(eventId);
  @override
  Future<List<Rsvp>> attendees(int eventId) => client.event.attendees(eventId);
  @override
  Future<List<EventReminder>> listReminders() => client.event.listReminders();
  @override
  Future<bool> dismissReminder(int reminderId) =>
      client.event.dismissReminder(reminderId);
}
