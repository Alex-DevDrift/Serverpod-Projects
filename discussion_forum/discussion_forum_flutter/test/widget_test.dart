import 'package:discussion_forum/screens/forum_home_screen.dart';
import 'package:discussion_forum/services/forum_repository.dart';
import 'package:discussion_forum/theme/app_theme.dart';
import 'package:discussion_forum_client/discussion_forum_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeForumRepository implements ForumRepository {
  final List<Post> _posts = [];
  final List<Answer> _answers = [];
  final _userId = UuidValue.fromString('11111111-1111-4111-8111-111111111111');

  @override
  Future<ForumMember> ensureMember() async => ForumMember(
        id: 1,
        authUserId: _userId,
        role: 'moderator',
        createdAt: DateTime.utc(2026, 1, 1),
      );

  @override
  Future<List<Category>> listCategories() async => [
        Category(
          id: 1,
          name: 'General',
          slug: 'general',
          description: 'General questions',
        ),
      ];

  @override
  Future<List<Post>> listPosts({int? categoryId, String? query}) async =>
      _posts.where((p) => !p.isRemoved).toList();

  @override
  Future<Post> createPost({
    required int categoryId,
    required String title,
    required String body,
  }) async {
    final post = Post(
      id: _posts.length + 1,
      categoryId: categoryId,
      authorId: _userId,
      title: title,
      body: body,
      upvoteCount: 0,
      isRemoved: false,
      createdAt: DateTime.utc(2026, 1, 1),
      updatedAt: DateTime.utc(2026, 1, 1),
    );
    _posts.add(post);
    return post;
  }

  @override
  Future<List<Answer>> listAnswers(int postId) async =>
      _answers.where((a) => a.postId == postId).toList();

  @override
  Future<Answer> addAnswer({required int postId, required String body}) async {
    final ans = Answer(
      id: _answers.length + 1,
      postId: postId,
      authorId: _userId,
      body: body,
      upvoteCount: 0,
      isAccepted: false,
      isRemoved: false,
      createdAt: DateTime.utc(2026, 1, 1),
    );
    _answers.add(ans);
    return ans;
  }

  @override
  Future<Post> acceptBestAnswer({
    required int postId,
    required int answerId,
  }) async =>
      _posts.firstWhere((p) => p.id == postId);

  @override
  Future<int> vote({required String targetType, required int targetId}) async =>
      1;

  @override
  Future<Report> reportContent({
    required String targetType,
    required int targetId,
    required String reason,
  }) async =>
      Report(
        id: 1,
        targetType: targetType,
        targetId: targetId,
        reporterId: _userId,
        reason: reason,
        status: 'open',
        createdAt: DateTime.utc(2026, 1, 1),
      );

  @override
  Future<List<Report>> listOpenReports() async => const [];

  @override
  Future<Post> removePost(int postId) async =>
      _posts.firstWhere((p) => p.id == postId);
}

void main() {
  testWidgets('Create thread and open detail view', (tester) async {
    final repo = _FakeForumRepository();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: ForumHomeScreen(repository: repo),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Ask'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Title'),
      'How do migrations work?',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Details'),
      'Need help applying Serverpod migrations.',
    );
    await tester.tap(find.text('Post Question'));
    await tester.pumpAndSettle();

    expect(find.text('How do migrations work?'), findsOneWidget);
  });
}
