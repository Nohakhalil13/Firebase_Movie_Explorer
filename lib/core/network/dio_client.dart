import 'package:dio/dio.dart';

class DioConsumer {
  final Dio dio;

  DioConsumer({required this.dio}) {
    dio.options.baseUrl = "https://api.themoviedb.org/3/";
    dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
    ));
    // Hna hn-add el API Key f el step el gaya
  }

  Future<dynamic> get(String path, {Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await dio.get(path, queryParameters: queryParameters);
      return response.data;
    } on DioException catch (e) {
      // Handle errors hna
      rethrow;
    }
  }
}