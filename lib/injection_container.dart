// lib/injection_container.dart
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'core/config/env.dart';
import 'core/network/api_client.dart';
import 'features/auth/data/datasources/remote_auth_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/sign_in.dart';
import 'features/auth/domain/usecases/sign_up.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  // Environment
  await Env.load();

  // Dio
  final dio = Dio(BaseOptions(
    baseUrl: Env.baseApiUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    headers: {'Content-Type': 'application/json'},
  ));
  getIt.registerSingleton<Dio>(dio);

  // API client wrapper
  final apiClient = ApiClient(dio);
  getIt.registerSingleton<ApiClient>(apiClient);

  // Firebase services
  getIt.registerSingleton<FirebaseAuth>(FirebaseAuth.instance);
  getIt.registerSingleton<FirebaseFirestore>(FirebaseFirestore.instance);
  getIt.registerSingleton<FirebaseMessaging>(FirebaseMessaging.instance);

  // Auth datasource & repository
  getIt.registerFactory<RemoteAuthDataSource>(
      () => RemoteAuthDataSourceImpl(getIt<FirebaseAuth>()));
  getIt.registerFactory<AuthRepository>(
      () => AuthRepositoryImpl(getIt<RemoteAuthDataSource>()));

  // Use cases
  getIt.registerFactory(() => SignIn(getIt<AuthRepository>()));
  getIt.registerFactory(() => SignUp(getIt<AuthRepository>()));

  // Bloc
  getIt.registerFactory(() => AuthBloc(
        signIn: getIt<SignIn>(),
        signUp: getIt<SignUp>(),
      ));
}
