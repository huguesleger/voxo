import 'package:get_it/get_it.dart';
import 'package:voxo/core/firebase/firebase_connection.dart';
import 'package:voxo/features/auth/data/data_sources/firebase_auth_data_source.dart';
import 'package:voxo/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:voxo/features/auth/domain/auth_repository.dart';

final GetIt getIt = GetIt.instance;

void configureDependencies() => getIt
  ..registerLazySingleton<FirebaseConnection>(FirebaseConnection.new)
  ..registerLazySingleton<FirebaseAuthDataSource>(() => FirebaseAuthDataSource(getIt.get()))
  ..registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(getIt.get()));
