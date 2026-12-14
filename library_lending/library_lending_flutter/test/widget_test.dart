import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:library_lending/screens/library_home_screen.dart';
import 'package:library_lending/services/library_repository.dart';
import 'package:library_lending/theme/app_theme.dart';
import 'package:library_lending_client/library_lending_client.dart';

class FakeLibraryRepository implements LibraryRepository {
  @override
  Future<UserProfile> getProfile() async => UserProfile(
        userId: 'm1',
        displayName: 'Member 104',
        role: 'member',
        createdAt: DateTime.utc(2026, 1, 1),
        updatedAt: DateTime.utc(2026, 1, 1),
      );
  @override
  Future<void> signOut() async {}
  @override
  Future<List<ItemAvailability>> listItems({String? search}) async => [
        ItemAvailability(
          item: Item(
            id: 1,
            title: 'Clean Architecture',
            category: 'Book',
            description: 'Software design',
            totalCopies: 3,
            createdAt: DateTime.utc(2026, 1, 1),
          ),
          availableCopies: 2,
          activeLoans: 1,
        ),
      ];
  @override
  Future<Item> createItem(String title, String category, String description, int copies) async =>
      throw UnimplementedError();
  @override
  Future<Loan> issueLoan(int itemId, String memberId, {int loanDays = 14}) async =>
      throw UnimplementedError();
  @override
  Future<Loan> returnLoan(int loanId) async => throw UnimplementedError();
  @override
  Future<List<Loan>> myLoans() async => [];
  @override
  Future<List<Loan>> overdueLoans() async => [];
}

void main() {
  testWidgets('Catalogue displays item availability count', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        home: LibraryHomeScreen(repository: FakeLibraryRepository()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Clean Architecture'), findsOneWidget);
    expect(find.text('2/3 avail'), findsOneWidget);
  });
}
