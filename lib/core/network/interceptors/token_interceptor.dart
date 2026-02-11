import 'package:dio/dio.dart';
import 'package:prac7/core/network/api_constants.dart';
import 'package:prac7/core/network/token_store.dart';

class TokenInterceptor extends Interceptor {
  TokenInterceptor(this._tokenStore);

  final TokenStore _tokenStore;

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    final token = _tokenStore.token;
    if (token != null && token.isNotEmpty) {
      options.headers[ApiConstants.apiKeyHeader] = token;
    }
    super.onRequest(options, handler);
  }
}
