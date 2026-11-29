import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/roster_import/data/data_sources/roster_file_data_source.dart';
import 'package:voxo/features/roster_import/domain/entities/roster_table.dart';
import 'package:voxo/features/roster_import/domain/roster_repository.dart';

final class RosterRepositoryImpl implements RosterRepository {
  const RosterRepositoryImpl(this._source);

  final RosterFileDataSource _source;

  @override
  TaskEither<AppFailure, Option<RosterTable>> pickRoster() =>
      _source.pickRows().map((Option<List<List<String>>> rows) => rows.map(RosterTable.new));
}
