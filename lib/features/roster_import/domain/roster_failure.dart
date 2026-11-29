import 'package:voxo/core/core.dart';

final class RosterUnsupportedFormat extends AppFailure {
  const RosterUnsupportedFormat();
}

final class RosterUnreadable extends AppFailure {
  const RosterUnreadable();
}

final class RosterEmpty extends AppFailure {
  const RosterEmpty();
}

final class RosterNameColumnMissing extends AppFailure {
  const RosterNameColumnMissing();
}
