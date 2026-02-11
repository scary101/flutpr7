import 'package:prac7/core/result/result.dart';
import 'package:prac7/features/quotes/domain/entities/quote.dart';

abstract class QuotesRepository {
  Future<Result<Quote>> getRandomQuote({
    String? category,
  });
}
