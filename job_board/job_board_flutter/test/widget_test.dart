import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:job_board/screens/job_home_screen.dart';
import 'package:job_board/services/job_repository.dart';
import 'package:job_board/theme/app_theme.dart';
import 'package:job_board_client/job_board_client.dart';

class FakeJobRepository implements JobRepository {
  @override
  Future<UserProfile> getProfile() async => UserProfile(
        userId: 'c1',
        displayName: 'Candidate 104',
        role: 'candidate',
        createdAt: DateTime.utc(2026, 1, 1),
        updatedAt: DateTime.utc(2026, 1, 1),
      );
  @override
  Future<void> signOut() async {}
  @override
  Future<List<JobPost>> browse({String? search, String? jobType}) async => [
        JobPost(
          id: 1,
          employerId: 'emp1',
          title: 'Flutter Intern',
          company: 'Tech Lab',
          jobType: 'internship',
          location: 'Remote',
          description: 'Dart & Serverpod',
          deadline: DateTime.utc(2027, 1, 1),
          status: 'approved',
          createdAt: DateTime.utc(2026, 12, 1),
        ),
      ];
  @override
  Future<List<Application>> myApplications() async => [];
  @override
  Future<Application> apply(int jobPostId, String coverNote, String fileName, ByteData pdfBytes) async =>
      throw UnimplementedError();
  @override
  Future<List<JobPost>> myPosts() async => [];
  @override
  Future<List<JobPost>> pendingPosts() async => [];
  @override
  Future<JobPost> approvePost(int jobPostId) async => throw UnimplementedError();
}

void main() {
  testWidgets('Browse displays approved job opening', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        home: JobHomeScreen(repository: FakeJobRepository()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Flutter Intern'), findsOneWidget);
  });
}
