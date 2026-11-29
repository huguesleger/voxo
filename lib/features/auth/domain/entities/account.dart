import 'package:fpdart/fpdart.dart';

extension type const AccountId(String value) {}

final class Account {
  const Account({required this.id, required this.email, required this.name});

  final AccountId id;
  final String email;
  final Option<String> name;

  String get initials => name
      .map((String name) => name.trim().split(RegExp(r'\s+')).where((String part) => part.isNotEmpty))
      .map((Iterable<String> parts) => parts.take(2).map((String part) => String.fromCharCode(part.runes.first)).join())
      .filter((String initials) => initials.isNotEmpty)
      .getOrElse(() => email.isEmpty ? '' : String.fromCharCode(email.runes.first))
      .toUpperCase();
}
