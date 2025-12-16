import 'package:get_it/get_it.dart';
import 'package:todo/core/local/local_storage.dart';
import 'package:todo/core/local/local_storage_helper.dart';
import 'package:todo/core/network/api_client.dart';
import 'package:todo/featurs/auth/data/datasources/auth_local_data_source.dart';
import 'package:todo/featurs/auth/data/repositories/auth_repo_impl.dart';
import 'package:todo/featurs/auth/domain/repositories/auth_repo.dart';
import 'package:todo/featurs/auth/domain/usecase/auth_login_use_case.dart';
import 'package:todo/featurs/auth/domain/usecase/auth_reg_use_case.dart';
import 'package:todo/featurs/auth/domain/usecase/get_user_use_case.dart';
import 'package:todo/featurs/auth/domain/usecase/logout_use_case.dart';
import 'package:todo/featurs/auth/domain/usecase/update_user_use_case.dart';
import 'package:todo/featurs/auth/presentation/bloc/auth_bloc.dart';
import 'package:todo/featurs/home/data/datasources/todo_local_data_source.dart';
import 'package:todo/featurs/home/data/datasources/todo_remote_data_source.dart';
import 'package:todo/featurs/home/data/repositories/todo_repo_impl.dart';
import 'package:todo/featurs/home/domain/repositories/todo_repo.dart';
import 'package:todo/featurs/home/domain/usecase/get_todos_usecase.dart';
import 'package:todo/featurs/home/domain/usecase/search_todos_usecase.dart';
import 'package:todo/featurs/home/domain/usecase/toggle_favorite_usecase.dart';
import 'package:todo/featurs/home/presentation/bloc/todo_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Core
  sl.registerLazySingleton<DatabaseHelper>(() => DatabaseHelper());
  sl.registerLazySingleton<LocalStorage>(() => LocalStorage(sl<DatabaseHelper>()));

  // Network
  sl.registerLazySingleton<ApiClient>(() => ApiClient());

  // Auth feature
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSource(sl<DatabaseHelper>()),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl<AuthLocalDataSource>()),
  );
  sl.registerLazySingleton(() => RegisterUserUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => LoginUserUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => LogoutUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => UpdateUserUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => GetUserUseCase(sl<AuthRepository>()));
  
  sl.registerFactory(
    () => AuthBloc(
      sl<LogoutUseCase>(),
      registerUseCase: sl<RegisterUserUseCase>(),
      loginUseCase: sl<LoginUserUseCase>(), 
      getUserUseCase:  sl<GetUserUseCase>() , updateUserUseCase: sl<UpdateUserUseCase>(),
    ),
  );

  // Todo feature
  sl.registerLazySingleton<TodoRemoteDataSource>(
      () => TodoRemoteDataSource(sl<ApiClient>()));
  sl.registerLazySingleton<TodoLocalDataSource>(
      () => TodoLocalDataSource(sl<DatabaseHelper>()));
  sl.registerLazySingleton<TodoRepository>(
      () => TodoRepositoryImpl(sl<TodoRemoteDataSource>(), sl<TodoLocalDataSource>()));
  sl.registerLazySingleton(() => GetTodosUseCase(sl<TodoRepository>()));
  sl.registerLazySingleton(() => SearchTodosUseCase(sl<TodoRepository>()));
  sl.registerLazySingleton(() => ToggleFavoriteUseCase(sl<TodoRepository>()));
  sl.registerFactory(
    () => TodoBloc(
      getTodosUseCase: sl<GetTodosUseCase>(),
      searchTodosUseCase: sl<SearchTodosUseCase>(),
      toggleFavoriteUseCase: sl<ToggleFavoriteUseCase>(),
    ),
  );
}
