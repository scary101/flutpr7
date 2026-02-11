import 'package:prac7/core/result/result.dart';
import 'package:prac7/features/quotes/domain/entities/quote.dart';
import 'package:prac7/features/quotes/domain/repositories/quotes_repository.dart';

class GetRandomQuoteUseCase {
  GetRandomQuoteUseCase(this._repository);

  final QuotesRepository _repository;

  Future<Result<Quote>> call({String? category}) {
    return _repository.getRandomQuote(category: category);
  }
}
