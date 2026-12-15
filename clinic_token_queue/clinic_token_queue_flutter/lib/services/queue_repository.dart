import 'package:clinic_token_queue_client/clinic_token_queue_client.dart';

abstract class QueueRepository {
  Future<CounterCreateResult> createCounter({
    required String name,
    required String code,
    int avgConsultMinutes = 5,
  });
  Future<Token> issueToken({
    required int counterId,
    required String patientLabel,
  });
  Future<Token?> callNext({
    required int counterId,
    required String doctorToken,
  });
  Future<QueueBoardState> getBoard(int counterId);
}

class ServerpodQueueRepository implements QueueRepository {
  ServerpodQueueRepository(this.client);

  final Client client;

  @override
  Future<CounterCreateResult> createCounter({
    required String name,
    required String code,
    int avgConsultMinutes = 5,
  }) =>
      client.queue.createCounter(
        name: name,
        code: code,
        avgConsultMinutes: avgConsultMinutes,
      );

  @override
  Future<Token> issueToken({
    required int counterId,
    required String patientLabel,
  }) =>
      client.queue.issueToken(
        counterId: counterId,
        patientLabel: patientLabel,
      );

  @override
  Future<Token?> callNext({
    required int counterId,
    required String doctorToken,
  }) =>
      client.queue.callNext(counterId: counterId, doctorToken: doctorToken);

  @override
  Future<QueueBoardState> getBoard(int counterId) =>
      client.queue.getBoard(counterId);
}
