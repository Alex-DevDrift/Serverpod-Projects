import 'package:club_events/screens/events_home_screen.dart';
import 'package:club_events/services/events_repository.dart';
import 'package:club_events/theme/app_theme.dart';
import 'package:club_events_client/club_events_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeEventsRepository implements EventsRepository {
  String? _status;
  int _going = 0;

  @override
  Future<UserProfile> getProfile() async => UserProfile(
        userId: 'm1',
        displayName: 'Member 104',
        role: 'member',
        createdAt: DateTime.utc(2026, 1, 1),
        updatedAt: DateTime.utc(2026, 1, 1),
      );
  @override
  Future<UserProfile> updateProfile(String displayName, {String? role}) async => getProfile();
  @override
  Future<void> signOut() async {}
  @override
  Future<List<EventSummary>> listUpcoming() async => [
        EventSummary(
          event: Event(
            id: 1,
            organiserId: 'org1',
            title: 'Dart Meetup',
            description: 'Weekly session',
            venueZone: 'Hall A',
            startsAt: DateTime.utc(2026, 12, 20),
            endsAt: DateTime.utc(2026, 12, 20, 2),
            capacity: 20,
            createdAt: DateTime.utc(2026, 12, 1),
          ),
          goingCount: _going,
          waitlistedCount: 0,
          myStatus: _status,
        ),
      ];
  @override
  Future<List<EventSummary>> myRsvps() async => [];
  @override
  Future<Event> createEvent({
    required String title,
    required String description,
    required String venueZone,
    required DateTime startsAt,
    required DateTime endsAt,
    required int capacity,
  }) async =>
      throw UnimplementedError();
  @override
  Future<Rsvp> rsvp(int eventId) async {
    _status = 'going';
    _going = 1;
    return Rsvp(
      eventId: eventId,
      userId: 'm1',
      status: 'going',
      createdAt: DateTime.utc(2026, 12, 1),
      updatedAt: DateTime.utc(2026, 12, 1),
    );
  }

  @override
  Future<Rsvp> cancelRsvp(int eventId) async {
    _status = 'cancelled';
    _going = 0;
    return Rsvp(
      eventId: eventId,
      userId: 'm1',
      status: 'cancelled',
      createdAt: DateTime.utc(2026, 12, 1),
      updatedAt: DateTime.utc(2026, 12, 1),
    );
  }

  @override
  Future<List<Rsvp>> attendees(int eventId) async => [];
  @override
  Future<List<EventReminder>> listReminders() async => [];
  @override
  Future<bool> dismissReminder(int reminderId) async => true;
}

void main() {
  testWidgets('RSVP to upcoming event updates going status', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        home: EventsHomeScreen(repository: FakeEventsRepository()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Dart Meetup'), findsOneWidget);
    await tester.tap(find.text('RSVP'));
    await tester.pumpAndSettle();

    expect(find.text('Cancel (going)'), findsOneWidget);
  });
}
