import 'package:voxo/core/domain/app_version.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voxo/features/appreciations/data/data_sources/firestore_appreciations_data_source.dart';
import 'package:voxo/features/appreciations/data/repositories/appreciations_repository_impl.dart';
import 'package:voxo/features/appreciations/domain/appreciations_repository.dart';
import 'package:voxo/core/firebase/firebase_connection.dart';
import 'package:voxo/features/account/data/data_sources/firestore_teacher_data_source.dart';
import 'package:voxo/features/account/data/repositories/teacher_data_repository_impl.dart';
import 'package:voxo/features/account/domain/teacher_data_repository.dart';
import 'package:voxo/features/auth/data/data_sources/firebase_auth_data_source.dart';
import 'package:voxo/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:voxo/features/auth/domain/auth_repository.dart';
import 'package:voxo/features/dictation/data/permission_handler_microphone_permission.dart';
import 'package:voxo/features/dictation/data/speech_to_text_recognizer.dart';
import 'package:voxo/features/dictation/domain/microphone_permission.dart';
import 'package:voxo/features/dictation/domain/speech_recognizer.dart';
import 'package:voxo/features/classes/data/data_sources/firestore_classes_data_source.dart';
import 'package:voxo/features/classes/data/repositories/classes_repository_impl.dart';
import 'package:voxo/features/classes/domain/classes_repository.dart';
import 'package:voxo/features/export/data/data_sources/save_file_data_source.dart';
import 'package:voxo/features/export/data/data_sources/share_data_source.dart';
import 'package:voxo/features/export/data/data_sources/spreadsheet_data_source.dart';
import 'package:voxo/features/export/data/repositories/export_repository_impl.dart';
import 'package:voxo/features/export/domain/export_repository.dart';
import 'package:voxo/features/onboarding/data/data_sources/preferences_onboarding_data_source.dart';
import 'package:voxo/features/onboarding/data/repositories/onboarding_repository_impl.dart';
import 'package:voxo/features/onboarding/domain/onboarding_repository.dart';
import 'package:voxo/features/roster_import/data/data_sources/roster_file_data_source.dart';
import 'package:voxo/features/roster_import/data/repositories/roster_repository_impl.dart';
import 'package:voxo/features/roster_import/domain/roster_repository.dart';
import 'package:voxo/features/school_years/data/data_sources/firestore_school_year_data_source.dart';
import 'package:voxo/features/school_years/data/repositories/school_year_repository_impl.dart';
import 'package:voxo/features/school_years/domain/school_year_repository.dart';
import 'package:voxo/features/students/data/data_sources/firestore_students_data_source.dart';
import 'package:voxo/features/students/data/repositories/students_repository_impl.dart';
import 'package:voxo/features/students/domain/students_repository.dart';

final GetIt getIt = GetIt.instance;

void configureDependencies(AppVersion version, SharedPreferencesWithCache preferences) => getIt
  ..registerSingleton<AppVersion>(version)
  ..registerSingleton<SharedPreferencesWithCache>(preferences)
  ..registerLazySingleton<PreferencesOnboardingDataSource>(() => PreferencesOnboardingDataSource(getIt.get()))
  ..registerLazySingleton<OnboardingRepository>(() => OnboardingRepositoryImpl(getIt.get()))
  ..registerLazySingleton<FirebaseConnection>(FirebaseConnection.new)
  ..registerLazySingleton<FirebaseAuthDataSource>(() => FirebaseAuthDataSource(getIt.get()))
  ..registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(getIt.get()))
  ..registerLazySingleton<FirestoreTeacherDataSource>(() => FirestoreTeacherDataSource(getIt.get()))
  ..registerLazySingleton<TeacherDataRepository>(() => TeacherDataRepositoryImpl(getIt.get()))
  ..registerLazySingleton<FirestoreSchoolYearDataSource>(() => FirestoreSchoolYearDataSource(getIt.get()))
  ..registerLazySingleton<SchoolYearRepository>(() => SchoolYearRepositoryImpl(getIt.get()))
  ..registerLazySingleton<FirestoreClassesDataSource>(() => FirestoreClassesDataSource(getIt.get()))
  ..registerLazySingleton<ClassesRepository>(() => ClassesRepositoryImpl(getIt.get()))
  ..registerLazySingleton<FirestoreStudentsDataSource>(() => FirestoreStudentsDataSource(getIt.get()))
  ..registerLazySingleton<StudentsRepository>(() => StudentsRepositoryImpl(getIt.get()))
  ..registerLazySingleton<RosterFileDataSource>(RosterFileDataSource.new)
  ..registerLazySingleton<RosterRepository>(() => RosterRepositoryImpl(getIt.get()))
  ..registerLazySingleton<FirestoreAppreciationsDataSource>(() => FirestoreAppreciationsDataSource(getIt.get()))
  ..registerLazySingleton<AppreciationsRepository>(() => AppreciationsRepositoryImpl(getIt.get()))
  ..registerLazySingleton<SpeechRecognizer>(SpeechToTextRecognizer.new)
  ..registerLazySingleton<MicrophonePermission>(PermissionHandlerMicrophonePermission.new)
  ..registerLazySingleton<ShareDataSource>(ShareDataSource.new)
  ..registerLazySingleton<SaveFileDataSource>(SaveFileDataSource.new)
  ..registerLazySingleton<SpreadsheetDataSource>(SpreadsheetDataSource.new)
  ..registerLazySingleton<ExportRepository>(() => ExportRepositoryImpl(getIt.get(), getIt.get(), getIt.get()));
