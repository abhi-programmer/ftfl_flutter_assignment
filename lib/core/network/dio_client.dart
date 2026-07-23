import 'package:dio/dio.dart';

import 'api_client.dart';

class DioClient implements ApiClient {
  final Dio dio;

  DioClient(this.dio) {
    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
      ),
    );
  }

  @override
  Future<dynamic> get(String path) async {
    final response = await dio.get(path);

    return response.data;
  }

  @override
  Future<dynamic> post(
    String path, {
    dynamic data,
  }) async {
    final response = await dio.post(
      path,
      data: data,
    );

    return response.data;
  }

  @override
  Future<dynamic> put(
    String path, {
    dynamic data,
  }) async {
    final response = await dio.put(
      path,
      data: data,
    );

    return response.data;
  }

  @override
  Future<dynamic> delete(
    String path,
  ) async {
    final response = await dio.delete(
      path,
    );

    return response.data;
  }
}