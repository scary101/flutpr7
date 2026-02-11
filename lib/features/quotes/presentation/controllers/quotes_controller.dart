import 'package:flutter/foundation.dart';
import 'package:prac7/core/network/token_store.dart';
import 'package:prac7/features/quotes/domain/entities/quote.dart';
import 'package:prac7/features/quotes/domain/usecases/get_random_quote_usecase.dart';

class QuotesController extends ChangeNotifier {
  QuotesController(
    this._getRandomQuoteUseCase,
    this._tokenStore,
  );

  final GetRandomQuoteUseCase _getRandomQuoteUseCase;
  final TokenStore _tokenStore;

  bool isLoading = false;
  Quote? quote;
  String? error;

  void updateToken(String token) {
    _tokenStore.setToken(token);
  }

  Future<void> fetchQuote({String? category}) async {
    isLoading = true;
    error = null;
    notifyListeners();

    final result = await _getRandomQuoteUseCase(category: category);
    if (result.isSuccess) {
      quote = result.data;
    } else {
      error = result.error;
      quote = null;
    }

    isLoading = false;
    notifyListeners();
  }
}
