import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'profile_endpoint.dart';

class ProviderEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<Provider> upsertProvider(
    Session session,
    String displayName,
    String specialty,
    String locationZone,
  ) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final cleanName = displayName.trim();
    final cleanSpec = specialty.trim();
    if (cleanName.isEmpty || cleanSpec.isEmpty) {
      throw Exception('Display name and specialty are required.');
    }

    final existing = await Provider.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
    if (existing != null) {
      existing.displayName = cleanName;
      existing.specialty = cleanSpec;
      existing.locationZone = locationZone.trim();
      return Provider.db.updateRow(session, existing);
    }

    return Provider.db.insertRow(
      session,
      Provider(
        userId: userId,
        displayName: cleanName,
        specialty: cleanSpec,
        locationZone: locationZone.trim(),
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<Provider>> listProviders(Session session) async {
    return Provider.db.find(session, orderBy: (t) => t.displayName);
  }

  Future<AvailabilityRule> addAvailabilityRule(
    Session session,
    int weekday,
    int startMinute,
    int endMinute,
    int slotMinutes,
  ) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final provider = await Provider.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
    if (provider == null) {
      throw Exception('Create a provider profile first.');
    }
    if (weekday < 1 || weekday > 7) {
      throw Exception('Weekday must be between 1 (Mon) and 7 (Sun).');
    }
    if (startMinute < 0 || endMinute > 1440 || startMinute >= endMinute) {
      throw Exception('Invalid start/end minutes.');
    }
    if (slotMinutes < 10 || slotMinutes > 240) {
      throw Exception('Slot duration must be between 10 and 240 minutes.');
    }

    return AvailabilityRule.db.insertRow(
      session,
      AvailabilityRule(
        providerId: provider.id!,
        weekday: weekday,
        startMinute: startMinute,
        endMinute: endMinute,
        slotMinutes: slotMinutes,
      ),
    );
  }

  Future<List<AvailabilityRule>> listRules(
    Session session,
    int providerId,
  ) async {
    return AvailabilityRule.db.find(
      session,
      where: (t) => t.providerId.equals(providerId),
      orderBy: (t) => t.weekday,
    );
  }
}
