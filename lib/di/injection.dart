import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:prac7/core/network/api_constants.dart';
import 'package:prac7/core/network/interceptors/token_interceptor.dart';
import 'package:prac7/core/network/token_store.dart';
import 'package:prac7/features/quotes/data/datasources/quotes_remote_data_source.dart';
import 'package:prac7/features/quotes/data/repositories/quotes_repository_impl.dart';
import 'package:prac7/features/quotes/domain/repositories/quotes_repository.dart';
import 'package:prac7/features/quotes/domain/usecases/get_random_quote_usecase.dart';
import 'package:prac7/features/quotes/presentation/controllers/quotes_controller.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

final sl = GetIt.instance;

void setupDependencies() {
  if (sl.isRegistered<Dio>()) {
    return;
  }

  sl.registerLazySingleton<TokenStore>(TokenStore.new);

  sl.registerLazySingleton<Dio>(() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );

    dio.interceptors.addAll([
      TokenInterceptor(sl<TokenStore>()),
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
      ),
    ]);

    return dio;
  });

  sl.registerLazySingleton<QuotesRemoteDataSource>(
    () => QuotesRemoteDataSourceImpl(sl<Dio>()),
  );

  sl.registerLazySingleton<QuotesRepository>(
    () => QuotesRepositoryImpl(sl<QuotesRemoteDataSource>()),
  );

  sl.registerLazySingleton<GetRandomQuoteUseCase>(
    () => GetRandomQuoteUseCase(sl<QuotesRepository>()),
  );

  sl.registerFactory<QuotesController>(
    () => QuotesController(sl<GetRandomQuoteUseCase>(), sl<TokenStore>()),
  );
}
