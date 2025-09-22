// import 'package:get_it/get_it.dart';
// import 'package:dio/dio.dart';
// import '../network/dio_client.dart';
// import '../auth/token_provider.dart';
// import '../../features/inventory/data/datasources/inventory_remote_ds.dart';
// import '../../features/inventory/data/repositories/inventory_repository_impl.dart';
// import '../../features/inventory/domain/repositories/inventory_repository.dart';

// final sl = GetIt.instance;

// const kBaseUrlFromEnv = String.fromEnvironment('API_BASE_URL', defaultValue: '');

// String computeBaseUrl() {
//   if (kBaseUrlFromEnv.isNotEmpty) return kBaseUrlFromEnv;

//   if (kIsWeb) {
//     // Веб обычно обращается к локальному API через localhost
//     return 'http://localhost:8000';
//   }
//   if (Platform.isAndroid) return 'http://10.0.2.2:8000';
//   if (Platform.isIOS) return 'http://127.0.0.1:8000';
//   // desktop/dev
//   return 'http://127.0.0.1:8000';
// }

// Future<void> configureDependencies() async {
//   // core
//   sl.registerLazySingleton<TokenProvider>(() => TokenProvider());
//   sl.registerLazySingleton<Dio>(() => createDio(kBaseUrl, sl<TokenProvider>()));

//   // data sources
//   sl.registerLazySingleton<InventoryRemoteDS>(
//     () => InventoryRemoteDS(sl<Dio>()),
//   );

//   // repositories
//   sl.registerLazySingleton<InventoryRepository>(
//     () => InventoryRepositoryImpl(sl<InventoryRemoteDS>()),
//   );
// }

// lib/core/di/di.dart
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:mobilefreezeapp/features/favorites/data/datasources/favorites_remote_ds.dart';
import 'dart:io' show Platform;

import '../../features/favorites/data/favorites_repository_impl.dart';
import '../../features/favorites/domain/favorites_repository.dart';
import '../../features/recipes/data/services/purpose_catalog.dart';
import '../network/dio_client.dart';
import '../auth/token_provider.dart';

// inventory
import '../../features/inventory/data/datasources/inventory_remote_ds.dart';
import '../../features/inventory/data/repositories/inventory_repository_impl.dart';
import '../../features/inventory/domain/repositories/inventory_repository.dart';

// recipes
import '../../features/recipes/data/datasources/recipe_remote_ds.dart';
import '../../features/recipes/data/repositories/recipe_repository_impl.dart';
import '../../features/recipes/domain/repositories/recipe_repository.dart';

// purposes
import '../../features/recipes/data/datasources/purpose_remote_ds.dart';
import '../../features/recipes/data/repositories/purpose_repository_impl.dart';
import '../../features/recipes/domain/repositories/purpose_repository.dart';

final sl = GetIt.instance;

/// Можно переопределить через --dart-define=API_BASE_URL=...
const kBaseUrlFromEnv = String.fromEnvironment('API_BASE_URL', defaultValue: '');

String computeBaseUrl() {
  if (kBaseUrlFromEnv.isNotEmpty) return kBaseUrlFromEnv;

  if (kIsWeb) {
    // Веб обычно обращается к локальному API через localhost
    return 'http://localhost:8000';
  }
  if (Platform.isAndroid) return 'http://10.0.2.2:8000';
  if (Platform.isIOS) return 'http://127.0.0.1:8000';
  // desktop/dev
  return 'http://127.0.0.1:8000';
}

Future<void> configureDependencies() async {
  // core
  sl.registerLazySingleton<TokenProvider>(() => TokenProvider());

  final baseUrl = computeBaseUrl();
  sl.registerLazySingleton<Dio>(() => createDio(baseUrl, sl<TokenProvider>()));

  // data sources
  sl.registerLazySingleton<InventoryRemoteDS>(() => InventoryRemoteDS(sl<Dio>()));
  sl.registerLazySingleton<RecipeRemoteDS>(() => RecipeRemoteDS(sl<Dio>()));

  // repositories
  sl.registerLazySingleton<InventoryRepository>(() => InventoryRepositoryImpl(sl<InventoryRemoteDS>()));
  sl.registerLazySingleton<RecipeRepository>(() => RecipeRepositoryImpl(sl<RecipeRemoteDS>()));

  // purposes
  sl.registerLazySingleton<PurposeRemoteDS>(() => PurposeRemoteDS(sl<Dio>()));
  sl.registerLazySingleton<PurposeRepository>(() => PurposeRepositoryImpl(sl<PurposeRemoteDS>()));
  sl.registerLazySingleton<PurposeCatalog>(() => PurposeCatalog(sl()));

  // favorites
  sl.registerLazySingleton<FavoritesRemoteDS>(() => FavoritesRemoteDS(sl<Dio>()));
  sl.registerLazySingleton<FavoritesRepository>(() => FavoritesRepositoryImpl(sl<FavoritesRemoteDS>()));
}
