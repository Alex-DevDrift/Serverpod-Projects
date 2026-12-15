import 'package:serverpod_test/serverpod_test.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Profile and Note endpoints', (sessionBuilder, endpoints) {
    final userASession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        '11111111-1111-1111-1111-111111111111',
        {},
      ),
    );
    final userBSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        '22222222-2222-2222-2222-222222222222',
        {},
      ),
    );

    test('unauthenticated requests are rejected', () async {
      await expectLater(
        endpoints.profile.getProfile(sessionBuilder),
        throwsException,
      );
      await expectLater(
        endpoints.note.list(sessionBuilder),
        throwsException,
      );
      await expectLater(
        endpoints.note.create(sessionBuilder, 'Test', 'Body', pinned: false),
        throwsException,
      );
    });

    test('profile creates default and updates displayName', () async {
      final initial = await endpoints.profile.getProfile(userASession);
      expect(initial.displayName, 'Member');

      final updated = await endpoints.profile.updateProfile(
        userASession,
        'Student Member 104',
      );
      expect(updated.displayName, 'Student Member 104');

      await expectLater(
        endpoints.profile.updateProfile(userASession, '   '),
        throwsException,
      );
    });

    test('note CRUD, pin ordering, and search work', () async {
      final n1 = await endpoints.note.create(
        userASession,
        'Grocery List',
        'Milk, bread, apples',
        pinned: false,
      );
      final n2 = await endpoints.note.create(
        userASession,
        'Project Plan',
        'Finish phase 3',
        pinned: true,
      );
      final n3 = await endpoints.note.create(
        userASession,
        'Book Notes',
        'Chapter 4 summary on apples',
        pinned: false,
      );

      final all = await endpoints.note.list(userASession);
      expect(all.length, 3);
      // Pinned note must appear first even though n3 was created later.
      expect(all.first.id, n2.id);
      expect(all.first.pinned, isTrue);

      final updatedN1 = await endpoints.note.update(
        userASession,
        n1.id!,
        'Grocery List Updated',
        'Milk, bread, apples, oats',
        true,
      );
      expect(updatedN1.pinned, isTrue);
      expect(updatedN1.title, 'Grocery List Updated');

      final searchResults = await endpoints.note.search(userASession, 'apples');
      expect(searchResults.length, 2);
      expect(searchResults.first.id, n1.id);
      expect(searchResults.last.id, n3.id);

      final deleted = await endpoints.note.delete(userASession, n3.id!);
      expect(deleted, isTrue);

      final afterDelete = await endpoints.note.list(userASession);
      expect(afterDelete.length, 2);
    });

    test('User B cannot read, edit, or delete User A notes by ID', () async {
      final secretNote = await endpoints.note.create(
        userASession,
        'Private Note',
        'Only User A should see this',
        pinned: false,
      );

      final userBNotes = await endpoints.note.list(userBSession);
      expect(userBNotes, isEmpty);

      final userBSearch = await endpoints.note.search(userBSession, 'Private');
      expect(userBSearch, isEmpty);

      await expectLater(
        endpoints.note.getById(userBSession, secretNote.id!),
        throwsException,
      );
      await expectLater(
        endpoints.note.update(
          userBSession,
          secretNote.id!,
          'Hacked',
          'Hacked body',
          false,
        ),
        throwsException,
      );
      await expectLater(
        endpoints.note.delete(userBSession, secretNote.id!),
        throwsException,
      );

      // Verify User A's note is untouched.
      final stillThere = await endpoints.note.getById(
        userASession,
        secretNote.id!,
      );
      expect(stillThere.title, 'Private Note');
    });
  });
}
