import 'package:visitor_gate_pass_client/visitor_gate_pass_client.dart';

abstract class PassRepository {
  Future<List<VisitorPass>> listMyPasses();
  Future<VisitorPass> createPass({
    required String visitorLabel,
    required String purpose,
    int validHours = 8,
  });
  Future<List<VisitLog>> insideNow();
  Future<VisitLog> checkIn(String passCode);
  Future<VisitLog> checkOut(int visitLogId);
}

class ServerpodPassRepository implements PassRepository {
  ServerpodPassRepository(this.client);

  final Client client;

  @override
  Future<List<VisitorPass>> listMyPasses() => client.pass.listMyPasses();

  @override
  Future<VisitorPass> createPass({
    required String visitorLabel,
    required String purpose,
    int validHours = 8,
  }) =>
      client.pass.createPass(
        visitorLabel: visitorLabel,
        purpose: purpose,
        validHours: validHours,
      );

  @override
  Future<List<VisitLog>> insideNow() => client.pass.insideNow();

  @override
  Future<VisitLog> checkIn(String passCode) => client.pass.checkIn(passCode);

  @override
  Future<VisitLog> checkOut(int visitLogId) => client.pass.checkOut(visitLogId);
}
