import 'package:dio/dio.dart';
import 'package:prac7/features/quotes/data/models/quote_model.dart';

abstract class QuotesRemoteDataSource {
  Future<QuoteModel> getRandomQuote({String? category});
}

class QuotesRemoteDataSourceImpl implements QuotesRemoteDataSource {
  QuotesRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<QuoteModel> getRandomQuote({String? category}) async {
    final params = <String, dynamic>{};
    if (category != null && category.trim().isNotEmpty) {
      params['category'] = category.trim();
    }

    final response = await _dio.get<List<dynamic>>(
      '/v1/quotes',
      queryParameters: params,
    );

    final data = response.data;
    if (data == null || data.isEmpty) {
      throw DioException(
        requestOptions: response.requestOptions,
        message: 'API returned empty response',
      );
    }

    return QuoteModel.fromJson(data.first as Map<String, dynamic>);
  }
}
