import 'dart:io';

import 'package:clothpicker/src/network/dio_factory.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:native_dio_adapter/native_dio_adapter.dart';

void main() {
  test(
    'app Dio uses native platform HTTP adapter',
    () {
      final dio = createAppDio();
      addTearDown(dio.close);

      expect(dio.httpClientAdapter, isA<NativeAdapter>());
    },
    skip: Platform.isMacOS
        ? 'NativeAdapter requires a bundled macOS native asset.'
        : null,
  );
}
