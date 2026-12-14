import 'package:serverpod/serverpod.dart';

import '../generated/future_calls.dart';
import '../generated/protocol.dart';
import 'profile_endpoint.dart';

class JobEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static const _allowedTypes = {'internship', 'fullTime', 'partTime'};

  Future<JobPost> create(
    Session session,
    String title,
    String company,
    String jobType,
    String location,
    String description,
    DateTime deadline,
  ) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final role = await ProfileEndpoint.getRole(session, userId);
    if (role != 'employer' && role != 'moderator') {
      throw Exception('Employer role required to post openings.');
    }
    if (!_allowedTypes.contains(jobType)) {
      throw Exception('Invalid job type.');
    }
    final deadlineUtc = deadline.toUtc();
    if (!deadlineUtc.isAfter(DateTime.now().toUtc())) {
      throw Exception('Deadline must be in the future.');
    }

    final created = await JobPost.db.insertRow(
      session,
      JobPost(
        employerId: userId,
        title: title.trim(),
        company: company.trim(),
        jobType: jobType,
        location: location.trim(),
        description: description.trim(),
        deadline: deadlineUtc,
        status: 'pending',
        createdAt: DateTime.now().toUtc(),
      ),
    );

    await session.serverpod.futureCalls
        .callAtTime(created.deadline, identifier: 'job_expire_${created.id}')
        .expireJobCall
        .invoke(ExpireJobPayload(jobPostId: created.id!));

    return created;
  }

  Future<List<JobPost>> browse(
    Session session, {
    String? search,
    String? jobType,
  }) async {
    ProfileEndpoint.requireUserId(session);
    final now = DateTime.now().toUtc();
    var expr =
        JobPost.t.status.equals('approved') & (JobPost.t.deadline > now);
    if (jobType != null && jobType.isNotEmpty) {
      expr = expr & JobPost.t.jobType.equals(jobType);
    }
    final cleanSearch = search?.trim() ?? '';
    if (cleanSearch.isNotEmpty) {
      final p = '%$cleanSearch%';
      expr = expr & (JobPost.t.title.ilike(p) | JobPost.t.company.ilike(p));
    }
    return JobPost.db.find(
      session,
      where: (_) => expr,
      orderByList: (t) => [t.createdAt.desc()],
    );
  }

  Future<List<JobPost>> myPosts(Session session) async {
    final userId = ProfileEndpoint.requireUserId(session);
    return JobPost.db.find(
      session,
      where: (t) => t.employerId.equals(userId),
      orderByList: (t) => [t.createdAt.desc()],
    );
  }
}
