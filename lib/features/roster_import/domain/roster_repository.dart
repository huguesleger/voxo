import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/roster_import/domain/entities/roster_table.dart';

abstract interface class RosterRepository {
  TaskEither<AppFailure, Option<RosterTable>> pickRoster();
}
