import 'package:room_booking_client/room_booking_client.dart';

abstract class RoomRepository {
  Future<List<Room>> listRooms();
  Future<RoomBooking> bookRoom({
    required int roomId,
    required String purpose,
    required DateTime startAt,
    required DateTime endAt,
  });
  Future<RoomBooking> cancelBooking(int bookingId);
  Future<List<RoomBooking>> myBookings();
}

class ServerpodRoomRepository implements RoomRepository {
  ServerpodRoomRepository(this.client);

  final Client client;

  @override
  Future<List<Room>> listRooms() => client.room.listRooms();

  @override
  Future<RoomBooking> bookRoom({
    required int roomId,
    required String purpose,
    required DateTime startAt,
    required DateTime endAt,
  }) =>
      client.room.bookRoom(
        roomId: roomId,
        purpose: purpose,
        startAt: startAt,
        endAt: endAt,
      );

  @override
  Future<RoomBooking> cancelBooking(int bookingId) =>
      client.room.cancelBooking(bookingId);

  @override
  Future<List<RoomBooking>> myBookings() => client.room.myBookings();
}
