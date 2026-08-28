import 'package:clothpicker/src/network/weather_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('geocodes a city and returns the matching daily forecast', () async {
    final dio = Dio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          if (options.uri.host == 'geocoding-api.open-meteo.com') {
            handler.resolve(
              Response(
                requestOptions: options,
                data: {
                  'results': [
                    {
                      'name': 'Moscow',
                      'country': 'Russia',
                      'latitude': 55.75,
                      'longitude': 37.62,
                    },
                  ],
                },
              ),
            );
            return;
          }
          handler.resolve(
            Response(
              requestOptions: options,
              data: {
                'daily': {
                  'time': ['2026-08-22', '2026-08-23'],
                  'temperature_2m_min': [12.0, 13.0],
                  'temperature_2m_max': [21.0, 22.0],
                  'weather_code': [2, 61],
                  'precipitation_probability_max': [20, 70],
                },
              },
            ),
          );
        },
      ),
    );

    final result = await WeatherService(
      dio,
    ).forecastFor(location: 'Moscow', date: DateTime(2026, 8, 23));

    expect(result?.location, 'Moscow, Russia');
    expect(result?.minimumTemperature, 13);
    expect(result?.maximumTemperature, 22);
    expect(result?.weatherCode, 61);
    expect(result?.precipitationProbability, 70);
  });
}
