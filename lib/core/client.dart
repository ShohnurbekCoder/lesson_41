import 'package:dio/dio.dart';
import 'package:recipe_login/core/result/result.dart';

class ApiClient {
  final dio = Dio(
    BaseOptions(
      baseUrl: "http://192.168.10.86:8888/api/v1",
      validateStatus: (status) => true,
      connectTimeout: Duration(seconds: 3),
      receiveTimeout: Duration(seconds: 5),
    ),
  );

  Future<Result<T>> post<T>(String url, {Object? data}) async {
    var response = await dio.post(url, data: data);
    if (response.statusCode! >= 200 && response.statusCode! < 300) {
      return Result.ok(response.data);
    } else {
      return Result.ok(response.data);
    }
  }
}