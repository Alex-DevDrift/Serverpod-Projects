import 'package:campus_shuttle_board_client/campus_shuttle_board_client.dart';

abstract class ShuttleRepository {
  Future<ShuttleOperator> ensureUser();
  Future<List<ShuttleBoardRow>> listBoard();
  Future<ShuttleRoute> createRoute({
    required String code,
    required String name,
    required List<String> stopNames,
  });
  Future<Trip> createTrip({
    required int routeId,
    required String departureTime,
    required String destinationStop,
  });
  Future<TripStatus> updateTripStatus({
    required int tripId,
    required String status,
    int delayMinutes = 0,
    String note = '',
  });
}

class ServerpodShuttleRepository implements ShuttleRepository {
  ServerpodShuttleRepository(this.client);

  final Client client;

  @override
  Future<ShuttleOperator> ensureUser() => client.shuttle.ensureUser();

  @override
  Future<List<ShuttleBoardRow>> listBoard() => client.shuttle.listBoard();

  @override
  Future<ShuttleRoute> createRoute({
    required String code,
    required String name,
    required List<String> stopNames,
  }) =>
      client.shuttle.createRoute(
        code: code,
        name: name,
        stopNames: stopNames,
      );

  @override
  Future<Trip> createTrip({
    required int routeId,
    required String departureTime,
    required String destinationStop,
  }) =>
      client.shuttle.createTrip(
        routeId: routeId,
        departureTime: departureTime,
        destinationStop: destinationStop,
      );

  @override
  Future<TripStatus> updateTripStatus({
    required int tripId,
    required String status,
    int delayMinutes = 0,
    String note = '',
  }) =>
      client.shuttle.updateTripStatus(
        tripId: tripId,
        status: status,
        delayMinutes: delayMinutes,
        note: note,
      );
}
