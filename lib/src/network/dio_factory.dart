import 'package:dio/dio.dart';
import 'package:dio/io.dart';

Dio createAppDio([BaseOptions? options]) {
  return Dio(options)..httpClientAdapter = IOHttpClientAdapter();
}
