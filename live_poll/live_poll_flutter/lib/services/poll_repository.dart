import 'package:live_poll_client/live_poll_client.dart';

abstract class PollRepository {
  Future<Poll> createPoll({
    required String question,
    required List<String> options,
    required bool isQuiz,
    int? correctOptionIndex,
  });
  Future<Participant> joinPoll(String code, String displayName);
  Future<PollResults> vote(String code, String participantToken, int optionId);
  Future<PollResults> closePoll(String code, String hostSecret);
  Future<PollResults> getResults(String code);
  Stream<PollResults> streamResults(String code);
}

class ServerpodPollRepository implements PollRepository {
  final Client client;
  ServerpodPollRepository(this.client);

  @override
  Future<Poll> createPoll({
    required String question,
    required List<String> options,
    required bool isQuiz,
    int? correctOptionIndex,
  }) =>
      client.poll.create(
        question,
        options,
        isQuiz: isQuiz,
        correctOptionIndex: correctOptionIndex,
      );

  @override
  Future<Participant> joinPoll(String code, String displayName) =>
      client.poll.join(code, displayName);

  @override
  Future<PollResults> vote(String code, String participantToken, int optionId) =>
      client.poll.vote(code, participantToken, optionId);

  @override
  Future<PollResults> closePoll(String code, String hostSecret) =>
      client.poll.close(code, hostSecret);

  @override
  Future<PollResults> getResults(String code) => client.poll.getResults(code);

  @override
  Stream<PollResults> streamResults(String code) =>
      client.poll.streamResults(code);
}
