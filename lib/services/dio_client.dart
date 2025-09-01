import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

class DioClient {
  final Dio dio;

  DioClient._(this.dio);

  factory DioClient({String? token}) {
    final dio = Dio(
        BaseOptions(
          baseUrl: "https://jsonplaceholder.typicode.com",
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 15),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token'
          }
        )
    );

    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        debugPrint(options.baseUrl);
        return handler.next(options);
      },
      onResponse: (res, handler) {
        // res.
        return handler.next(res);
      },
      onError: (e, handler) {
        // e.response.statusCode, e.message
        return handler.next(e);
      }
    ));

    return DioClient._(dio);
  }
}