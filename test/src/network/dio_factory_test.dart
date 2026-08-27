import 'package:clothpicker/src/network/dio_factory.dart';
import 'package:dio/io.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('app Dio uses the platform IO HTTP adapter', () {
    final dio = createAppDio();
    addTearDown(dio.close);

    expect(dio.httpClientAdapter, isA<IOHttpClientAdapter>());
  });
}
