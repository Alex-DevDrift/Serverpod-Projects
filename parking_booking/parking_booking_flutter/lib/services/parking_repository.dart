import 'package:parking_booking_client/parking_booking_client.dart';

abstract class ParkingRepository {
  Future<List<ParkingSlot>> listSlots({String? zone});
  Future<Booking> bookSlot({
    required int slotId,
    required String vehiclePlate,
    required DateTime startAt,
    required DateTime endAt,
  });
  Future<Booking> cancelBooking(int bookingId);
  Future<List<Booking>> myBookings();
}

class ServerpodParkingRepository implements ParkingRepository {
  ServerpodParkingRepository(this.client);

  final Client client;

  @override
  Future<List<ParkingSlot>> listSlots({String? zone}) =>
      client.parking.listSlots(zone: zone);

  @override
  Future<Booking> bookSlot({
    required int slotId,
    required String vehiclePlate,
    required DateTime startAt,
    required DateTime endAt,
  }) =>
      client.parking.bookSlot(
        slotId: slotId,
        vehiclePlate: vehiclePlate,
        startAt: startAt,
        endAt: endAt,
      );

  @override
  Future<Booking> cancelBooking(int bookingId) =>
      client.parking.cancelBooking(bookingId);

  @override
  Future<List<Booking>> myBookings() => client.parking.myBookings();
}
