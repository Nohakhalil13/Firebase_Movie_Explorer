import 'package:dio/dio.dart';
import 'api_constants.dart';

class ApiInterceptors extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Adding the Authorization Header automatically
    options.headers['Authorization'] = 'Bearer ${ApiConstants.apiToken}';
    options.headers['accept'] = 'application/json';
    
    // Also adding the API Key as a query parameter just in case
    options.queryParameters['api_key'] = ApiConstants.apiKey;
    
    super.onRequest(options, handler);
  }
}