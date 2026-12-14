import 'package:library_lending_client/library_lending_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart'
    hide UserProfile;

abstract class LibraryRepository {
  Future<UserProfile> getProfile();
  Future<void> signOut();
  Future<List<ItemAvailability>> listItems({String? search});
  Future<Item> createItem(String title, String category, String description, int copies);
  Future<Loan> issueLoan(int itemId, String memberId, {int loanDays = 14});
  Future<Loan> returnLoan(int loanId);
  Future<List<Loan>> myLoans();
  Future<List<Loan>> overdueLoans();
}

class ServerpodLibraryRepository implements LibraryRepository {
  final Client client;
  ServerpodLibraryRepository(this.client);

  @override
  Future<UserProfile> getProfile() => client.profile.getProfile();
  @override
  Future<void> signOut() => client.auth.signOutDevice();
  @override
  Future<List<ItemAvailability>> listItems({String? search}) =>
      client.item.list(search: search);
  @override
  Future<Item> createItem(String title, String category, String description, int copies) =>
      client.item.create(title, category, description, copies);
  @override
  Future<Loan> issueLoan(int itemId, String memberId, {int loanDays = 14}) =>
      client.loan.issue(itemId, memberId, loanDays: loanDays);
  @override
  Future<Loan> returnLoan(int loanId) => client.loan.returnItem(loanId);
  @override
  Future<List<Loan>> myLoans() => client.loan.myLoans();
  @override
  Future<List<Loan>> overdueLoans() => client.loan.overdue();
}
