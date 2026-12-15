import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../helpers/auth_helper.dart';

class ForumEndpoint extends Endpoint {
  Future<List<Category>> listCategories(Session session) async {
    final existing = await Category.db.find(
      session,
      orderByList: (t) => [t.name.asc()],
    );
    if (existing.isNotEmpty) return existing;

    final defaults = [
      Category(
        name: 'General',
        slug: 'general',
        description: 'General class, club, and office questions.',
      ),
      Category(
        name: 'Coursework',
        slug: 'coursework',
        description: 'Assignments, lectures, and study notes.',
      ),
      Category(
        name: 'Announcements',
        slug: 'announcements',
        description: 'Schedule updates and shared notices.',
      ),
    ];
    return Category.db.insert(session, defaults);
  }

  Future<Category> createCategory(
    Session session, {
    required String name,
    required String description,
  }) async {
    requireAuthUserId(session);
    final cleanName = name.trim();
    if (cleanName.isEmpty || cleanName.length > 60) {
      throw ArgumentError('Category name must be 1 to 60 characters.');
    }
    final slug = cleanName
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-|-$'), '');
    return Category.db.insertRow(
      session,
      Category(
        name: cleanName,
        slug: slug.isEmpty ? 'category' : slug,
        description: description.trim(),
      ),
    );
  }

  Future<List<Post>> listPosts(
    Session session, {
    int? categoryId,
    String? query,
  }) async {
    final q = query?.trim().toLowerCase() ?? '';
    final posts = await Post.db.find(
      session,
      where: (t) => categoryId == null
          ? t.isRemoved.equals(false)
          : t.isRemoved.equals(false) & t.categoryId.equals(categoryId),
      orderByList: (t) => [t.createdAt.desc()],
    );
    if (q.isEmpty) return posts;
    return posts
        .where((p) =>
            p.title.toLowerCase().contains(q) ||
            p.body.toLowerCase().contains(q))
        .toList();
  }

  Future<Post> createPost(
    Session session, {
    required int categoryId,
    required String title,
    required String body,
  }) async {
    final userId = requireAuthUserId(session);
    final cleanTitle = title.trim();
    final cleanBody = body.trim();
    if (cleanTitle.isEmpty || cleanTitle.length > 140) {
      throw ArgumentError('Title must be 1 to 140 characters.');
    }
    if (cleanBody.isEmpty) {
      throw ArgumentError('Post body cannot be empty.');
    }
    final cat = await Category.db.findById(session, categoryId);
    if (cat == null) {
      throw ArgumentError('Category not found.');
    }

    final now = DateTime.now().toUtc();
    return Post.db.insertRow(
      session,
      Post(
        categoryId: categoryId,
        authorId: userId,
        title: cleanTitle,
        body: cleanBody,
        upvoteCount: 0,
        isRemoved: false,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<List<Answer>> listAnswers(Session session, int postId) async {
    final post = await Post.db.findById(session, postId);
    if (post == null || post.isRemoved) {
      throw Exception('Post not found.');
    }
    return Answer.db.find(
      session,
      where: (t) => t.postId.equals(postId) & t.isRemoved.equals(false),
      orderByList: (t) => [t.isAccepted.desc(), t.upvoteCount.desc()],
    );
  }

  Future<Answer> addAnswer(
    Session session, {
    required int postId,
    required String body,
  }) async {
    final userId = requireAuthUserId(session);
    final post = await Post.db.findById(session, postId);
    if (post == null || post.isRemoved) {
      throw Exception('Post not found.');
    }
    final cleanBody = body.trim();
    if (cleanBody.isEmpty) {
      throw ArgumentError('Answer cannot be empty.');
    }
    return Answer.db.insertRow(
      session,
      Answer(
        postId: postId,
        authorId: userId,
        body: cleanBody,
        upvoteCount: 0,
        isAccepted: false,
        isRemoved: false,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<Post> acceptBestAnswer(
    Session session, {
    required int postId,
    required int answerId,
  }) async {
    final userId = requireAuthUserId(session);
    final post = await Post.db.findById(session, postId);
    if (post == null || post.isRemoved) {
      throw Exception('Post not found.');
    }
    if (post.authorId != userId) {
      throw Exception('Only the question author can accept an answer.');
    }
    final answer = await Answer.db.findById(session, answerId);
    if (answer == null || answer.postId != postId || answer.isRemoved) {
      throw Exception('Answer not found for this post.');
    }

    return session.db.transaction((transaction) async {
      final existing = await Answer.db.find(
        session,
        where: (t) => t.postId.equals(postId),
        transaction: transaction,
      );
      for (final a in existing) {
        final shouldAccept = a.id == answerId;
        if (a.isAccepted != shouldAccept) {
          await Answer.db.updateRow(
            session,
            a.copyWith(isAccepted: shouldAccept),
            transaction: transaction,
          );
        }
      }
      return Post.db.updateRow(
        session,
        post.copyWith(
          acceptedAnswerId: answerId,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: transaction,
      );
    });
  }

  Future<int> vote(
    Session session, {
    required String targetType,
    required int targetId,
  }) async {
    final userId = requireAuthUserId(session);
    if (targetType != 'post' && targetType != 'answer') {
      throw ArgumentError('targetType must be "post" or "answer".');
    }

    return session.db.transaction((transaction) async {
      final existing = await Vote.db.findFirstRow(
        session,
        where: (t) =>
            t.targetType.equals(targetType) &
            t.targetId.equals(targetId) &
            t.voterId.equals(userId),
        transaction: transaction,
      );
      if (existing != null) {
        throw Exception('You have already voted on this item.');
      }

      await Vote.db.insertRow(
        session,
        Vote(
          targetType: targetType,
          targetId: targetId,
          voterId: userId,
          createdAt: DateTime.now().toUtc(),
        ),
        transaction: transaction,
      );

      if (targetType == 'post') {
        final post = await Post.db.findById(
          session,
          targetId,
          transaction: transaction,
        );
        if (post == null || post.isRemoved) {
          throw Exception('Post not found.');
        }
        final updated = await Post.db.updateRow(
          session,
          post.copyWith(upvoteCount: post.upvoteCount + 1),
          transaction: transaction,
        );
        return updated.upvoteCount;
      } else {
        final ans = await Answer.db.findById(
          session,
          targetId,
          transaction: transaction,
        );
        if (ans == null || ans.isRemoved) {
          throw Exception('Answer not found.');
        }
        final updated = await Answer.db.updateRow(
          session,
          ans.copyWith(upvoteCount: ans.upvoteCount + 1),
          transaction: transaction,
        );
        return updated.upvoteCount;
      }
    });
  }
}
