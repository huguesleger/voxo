import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';

void main() {
  test('takes the initials of the first two words of the name', () {
    const Account account = Account(id: AccountId('a'), email: 'claire@example.test', name: Some('claire  dupont x'));
    expect(account.initials, 'CD');
  });

  test('falls back on the email without a name', () {
    const Account account = Account(id: AccountId('a'), email: 'élise@example.test', name: None());
    expect(account.initials, 'É');
  });
}
