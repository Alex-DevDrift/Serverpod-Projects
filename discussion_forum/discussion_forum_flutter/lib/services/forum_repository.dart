import 'package:discussion_forum_client/discussion_forum_client.dart';

abstract class ForumRepository {
  Future<ForumMember> ensureMember();
  Future<List<Category>> listCategories();
  Future<List<Post>> listPosts({int? categoryId, String? query});
  Future<Post> createPost({
    required int categoryId,
    required String title,
    required String body,
  });
  Future<List<Answer>> listAnswers(int postId);
  Future<Answer> addAnswer({required int postId, required String body});
  Future<Post> acceptBestAnswer({required int postId, required int answerId});
  Future<int> vote({required String targetType, required int targetId});
  Future<Report> reportContent({
    required String targetType,
    required int targetId,
    required String reason,
  });
  Future<List<Report>> listOpenReports();
  Future<Post> removePost(int postId);
}

class ServerpodForumRepository implements ForumRepository {
  ServerpodForumRepository(this.client);

  final Client client;

  @override
  Future<ForumMember> ensureMember() => client.moderation.ensureMember();

  @override
  Future<List<Category>> listCategories() => client.forum.listCategories();

  @override
  Future<List<Post>> listPosts({int? categoryId, String? query}) =>
      client.forum.listPosts(categoryId: categoryId, query: query);

  @override
  Future<Post> createPost({
    required int categoryId,
    required String title,
    required String body,
  }) =>
      client.forum.createPost(
        categoryId: categoryId,
        title: title,
        body: body,
      );

  @override
  Future<List<Answer>> listAnswers(int postId) =>
      client.forum.listAnswers(postId);

  @override
  Future<Answer> addAnswer({required int postId, required String body}) =>
      client.forum.addAnswer(postId: postId, body: body);

  @override
  Future<Post> acceptBestAnswer({required int postId, required int answerId}) =>
      client.forum.acceptBestAnswer(postId: postId, answerId: answerId);

  @override
  Future<int> vote({required String targetType, required int targetId}) =>
      client.forum.vote(targetType: targetType, targetId: targetId);

  @override
  Future<Report> reportContent({
    required String targetType,
    required int targetId,
    required String reason,
  }) =>
      client.moderation.reportContent(
        targetType: targetType,
        targetId: targetId,
        reason: reason,
      );

  @override
  Future<List<Report>> listOpenReports() =>
      client.moderation.listOpenReports();

  @override
  Future<Post> removePost(int postId) => client.moderation.removePost(postId);
}
