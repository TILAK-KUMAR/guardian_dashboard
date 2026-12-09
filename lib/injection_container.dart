
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

import 'app/router/app_router.dart';
import 'features/authentication/data/datasources/demo_auth_service.dart';
import 'features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'core/network/api_client.dart';
import 'features/events/data/datasources/events_remote_data_source.dart';
import 'features/events/domain/repositories/events_repository.dart';
import 'features/events/domain/repositories/events_repository_impl.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  getIt.registerLazySingleton<DemoAuthService>(
        () => DemoAuthService(),
  );

  getIt.registerLazySingleton<GoRouter>(
        () => createAppRouter(getIt<DemoAuthService>()),
  );

  // API
  getIt.registerLazySingleton<ApiClient>(
        () => ApiClient(),
  );

// Events
  getIt.registerLazySingleton<EventsRemoteDataSource>(
        () => EventsRemoteDataSource(getIt<ApiClient>()),
  );

  getIt.registerLazySingleton<EventsRepository>(
        () => EventsRepositoryImpl(
      getIt<EventsRemoteDataSource>(),
    ),
  );

  getIt.registerFactory<DashboardBloc>(
        () => DashboardBloc(getIt<EventsRepository>()),
  );
}
