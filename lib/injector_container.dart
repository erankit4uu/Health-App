import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get_it/get_it.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:health_habit_assistant/features/home/presentation/bloc/analytical_bloc.dart';
import 'package:hive_flutter/adapters.dart';
import 'features/auth/data/datasource/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/home/data/datasource/habit_local_data_source.dart';
import 'features/home/data/repositories/habit_repository_impl.dart';
import 'features/home/presentation/bloc/home_event.dart';
import 'features/home/presentation/bloc/navigation_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Hive Initialization
  await Hive.initFlutter();
  final habitBox = await Hive.openBox('habit_box');
  // External
  sl.registerLazySingleton(() => FirebaseAuth.instance);
  sl.registerLazySingleton(() => FirebaseFirestore.instance);

  // Repository
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl(), sl()));

  // Blocs
  sl.registerFactory(() => AuthBloc(sl(),sl()));

  sl.registerLazySingleton(() => Connectivity());
  sl.registerLazySingleton(() => habitBox);

  // Data Sources
  sl.registerLazySingleton<HabitLocalDataSource>(
        () => HabitLocalDataSourceImpl(sl()),
  );
  sl.registerLazySingleton(() => HabitRepositoryImpl(
    firestore: sl(),
    localDataSource: sl(),
    connectivity: sl(),
    auth: sl(),
  ));

  // Blocs
  // Register the HomeBloc
  sl.registerFactory(() => HomeBloc(sl()));

  sl.registerFactory(() => NavigationBloc());

  sl.registerFactory(() => AnalyticsBloc(sl()));
}