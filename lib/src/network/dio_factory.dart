import 'package:dio/dio.dart';
import 'package:native_dio_adapter/native_dio_adapter.dart';

Dio createAppDio([BaseOptions? options]) {
  return Dio(options)..httpClientAdapter = NativeAdapter();
}
