import 'dart:typed_data';

import 'package:job_board_client/job_board_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart'
    hide UserProfile;

abstract class JobRepository {
  Future<UserProfile> getProfile();
  Future<void> signOut();
  Future<List<JobPost>> browse({String? search, String? jobType});
  Future<List<Application>> myApplications();
  Future<Application> apply(int jobPostId, String coverNote, String fileName, ByteData pdfBytes);
  Future<List<JobPost>> myPosts();
  Future<List<JobPost>> pendingPosts();
  Future<JobPost> approvePost(int jobPostId);
}

class ServerpodJobRepository implements JobRepository {
  final Client client;
  ServerpodJobRepository(this.client);

  @override
  Future<UserProfile> getProfile() => client.profile.getProfile();
  @override
  Future<void> signOut() => client.auth.signOutDevice();
  @override
  Future<List<JobPost>> browse({String? search, String? jobType}) =>
      client.job.browse(search: search, jobType: jobType);
  @override
  Future<List<Application>> myApplications() =>
      client.application.myApplications();
  @override
  Future<Application> apply(int jobPostId, String coverNote, String fileName, ByteData pdfBytes) =>
      client.application.apply(jobPostId, coverNote, fileName, 'application/pdf', pdfBytes);
  @override
  Future<List<JobPost>> myPosts() => client.job.myPosts();
  @override
  Future<List<JobPost>> pendingPosts() => client.moderation.pendingPosts();
  @override
  Future<JobPost> approvePost(int jobPostId) => client.moderation.approvePost(jobPostId);
}
