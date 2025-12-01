import 'dart:convert';
import 'package:dio/dio.dart';

const String _BASE_URL = 'https://lab12kushch.requestcatcher.com/';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: _BASE_URL,
      headers: {
        'Content-Type': 'application/json',
      },
      connectTimeout: const Duration(seconds: 10),
    ),
  );

  Future<Response> sendPost(String endpoint, Map<String, dynamic> data) async {
    try {
      final response = await _dio.post(
        endpoint,
        data: data,
      );
      return response;
    } on DioException catch (e) {

      if (e.response != null) {
        return e.response!; // Повертаємо відповідь, навіть якщо це помилка 4xx/5xx
      }
      rethrow; // Перекидаємо інші типи помилок (наприклад, відсутність мережі)
    }
  }
}