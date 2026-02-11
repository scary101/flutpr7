import 'package:dio/dio.dart';
import 'package:prac7/core/result/result.dart';
import 'package:prac7/features/quotes/data/datasources/quotes_remote_data_source.dart';
import 'package:prac7/features/quotes/domain/entities/quote.dart';
import 'package:prac7/features/quotes/domain/repositories/quotes_repository.dart';

class QuotesRepositoryImpl implements QuotesRepository {
  QuotesRepositoryImpl(this._remoteDataSource);

  final QuotesRemoteDataSource _remoteDataSource;

  @override
  Future<Result<Quote>> getRandomQuote({String? category}) async {
    try {
      final model = await _remoteDataSource.getRandomQuote(category: category);
      return Result.success(model.toEntity());
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      final apiError = _extractApiError(e.response?.data);

      if (status == 400 &&
          apiError.contains('category parameter is for premium subscribers')) {
        return Result.failure(
          'Category is available for premium plan only. Leave category empty.',
        );
      }
      if (status == 401) {
        return Result.failure('Authorization failed (401). Check API key.');
      }
      if (status == 429) {
        return Result.failure('Too many requests (429). Try again later.');
      }
      if (apiError.isNotEmpty) {
        return Result.failure(apiError);
      }
      return Result.failure(e.message ?? 'Network error.');
    } catch (_) {
      return Result.failure('Failed to load data.');
    }
  }

  String _extractApiError(dynamic data) {
    if (data is Map<String, dynamic>) {
      final value = data['error'];
      if (value is String) {
        return value;
      }
    }
    return '';
  }
}
