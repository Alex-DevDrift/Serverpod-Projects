import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given DiscussionForum endpoints', (sessionBuilder, endpoints) {
    final modId = UuidValue.fromString(
      '11111111-1111-4111-8111-111111111111',
    );
    final memberId = UuidValue.fromString(
      '22222222-2222-4222-8222-222222222222',
    );

    final modSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        modId.toString(),
        <Scope>{},
      ),
    );
    final memberSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        memberId.toString(),
        <Scope>{},
      ),
    );

    test('author-only accept, one vote per user, and removed posts hidden', () async {
      final modMember = await endpoints.moderation.ensureMember(modSession);
      expect(modMember.role, 'moderator');
      final regularMember = await endpoints.moderation.ensureMember(memberSession);
      expect(regularMember.role, 'member');

      final categories = await endpoints.forum.listCategories(modSession);
      final post = await endpoints.forum.createPost(
        modSession,
        categoryId: categories.first.id!,
        title: 'How do Serverpod migrations work?',
        body: 'Looking for steps to create and apply migrations.',
      );

      final ans = await endpoints.forum.addAnswer(
        memberSession,
        postId: post.id!,
        body: 'Run serverpod create-migration and start the server.',
      );

      // Non-author cannot accept answer.
      await expectLater(
        endpoints.forum.acceptBestAnswer(
          memberSession,
          postId: post.id!,
          answerId: ans.id!,
        ),
        throwsException,
      );

      final acceptedPost = await endpoints.forum.acceptBestAnswer(
        modSession,
        postId: post.id!,
        answerId: ans.id!,
      );
      expect(acceptedPost.acceptedAnswerId, ans.id);

      // One vote per user enforced.
      final votes = await endpoints.forum.vote(
        memberSession,
        targetType: 'answer',
        targetId: ans.id!,
      );
      expect(votes, 1);

      await expectLater(
        endpoints.forum.vote(
          memberSession,
          targetType: 'answer',
          targetId: ans.id!,
        ),
        throwsException,
      );

      // Non-moderator cannot remove post.
      await expectLater(
        endpoints.moderation.removePost(memberSession, post.id!),
        throwsException,
      );

      // Moderator removes post -> hidden from listPosts.
      await endpoints.moderation.removePost(modSession, post.id!);
      final visible = await endpoints.forum.listPosts(
        memberSession,
        categoryId: null,
        query: null,
      );
      expect(visible.where((p) => p.id == post.id), isEmpty);
    });
  });
}
