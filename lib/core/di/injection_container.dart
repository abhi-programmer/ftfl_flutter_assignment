import 'package:dio/dio.dart';
import 'package:ftfl_practical_demo/core/network/api_client.dart';
import 'package:ftfl_practical_demo/core/network/dio_client.dart';
import 'package:ftfl_practical_demo/features/home/data/datasource/home_remote_datasource.dart';
import 'package:ftfl_practical_demo/features/home/data/datasource/home_remote_datasource_impl.dart';
import 'package:ftfl_practical_demo/features/home/data/repository/home_repository_impl.dart';
import 'package:ftfl_practical_demo/features/home/domain/repository/home_repository.dart';
import 'package:ftfl_practical_demo/features/home/domain/usecases/get_users_usecase.dart';
import 'package:ftfl_practical_demo/features/home/presentation/bloc/home_bloc.dart';
import 'package:get_it/get_it.dart';



final sl = GetIt.instance;

Future<void> initDependencies() async {
  /// Dio
  sl.registerLazySingleton<Dio>(
    () => Dio(
      BaseOptions(
        baseUrl: "https://randomuser.me/",
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
        responseType: ResponseType.json,
      ),
    ),
  );

  /// Api Client
  sl.registerLazySingleton<ApiClient>(
    () => DioClient(
      sl<Dio>(),
    ),
  );

  /// Remote DataSource
  sl.registerLazySingleton<HomeRemoteDatasource>(
    () => HomeRemoteDatasourceImpl(
      sl<ApiClient>(),
    ),
  );

  /// Repository
  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(
      sl<HomeRemoteDatasource>(),
    ),
  );

  /// UseCase
  sl.registerLazySingleton(
    () => GetUsersUseCase(
      sl<HomeRepository>(),
    ),
  );

  /// Bloc
  sl.registerFactory(
    () => HomeBloc(
      getUsersUseCase: sl<GetUsersUseCase>(),
    ),
  );
}