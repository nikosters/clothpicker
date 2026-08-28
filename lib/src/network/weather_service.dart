import 'package:dio/dio.dart';

class WeatherForecast {
  const WeatherForecast({
    required this.location,
    required this.date,
    required this.minimumTemperature,
    required this.maximumTemperature,
    required this.weatherCode,
    this.precipitationProbability,
  });

  final String location;
  final DateTime date;
  final double minimumTemperature;
  final double maximumTemperature;
  final int weatherCode;
  final int? precipitationProbability;
}

class WeatherService {
  WeatherService(this._dio);

  final Dio _dio;

  Future<WeatherForecast?> forecastFor({
    required String location,
    required DateTime date,
  }) async {
    final query = location.trim();
    if (query.isEmpty) {
      return null;
    }
    final geocoding = await _dio.get<Map<String, Object?>>(
      'https://geocoding-api.open-meteo.com/v1/search',
      queryParameters: {'name': query, 'count': 1, 'language': 'en'},
    );
    final results = geocoding.data?['results'];
    if (results is! List || results.isEmpty || results.first is! Map) {
      return null;
    }
    final place = (results.first as Map).cast<String, Object?>();
    final latitude = place['latitude'];
    final longitude = place['longitude'];
    if (latitude is! num || longitude is! num) {
      return null;
    }
    final displayName = [
      place['name'],
      place['country'],
    ].whereType<String>().where((part) => part.isNotEmpty).join(', ');
    final forecast = await _dio.get<Map<String, Object?>>(
      'https://api.open-meteo.com/v1/forecast',
      queryParameters: {
        'latitude': latitude,
        'longitude': longitude,
        'daily':
            'weather_code,temperature_2m_max,temperature_2m_min,precipitation_probability_max',
        'forecast_days': 16,
        'timezone': 'auto',
      },
    );
    final daily = forecast.data?['daily'];
    if (daily is! Map) {
      return null;
    }
    final values = daily.cast<String, Object?>();
    final dates = values['time'];
    if (dates is! List) {
      return null;
    }
    final target = _dateKey(date);
    final index = dates.indexOf(target);
    if (index < 0) {
      return null;
    }
    final minimum = _numberAt(values['temperature_2m_min'], index);
    final maximum = _numberAt(values['temperature_2m_max'], index);
    final code = _numberAt(values['weather_code'], index)?.toInt();
    if (minimum == null || maximum == null || code == null) {
      return null;
    }
    return WeatherForecast(
      location: displayName.isEmpty ? query : displayName,
      date: DateTime(date.year, date.month, date.day),
      minimumTemperature: minimum.toDouble(),
      maximumTemperature: maximum.toDouble(),
      weatherCode: code,
      precipitationProbability: _numberAt(
        values['precipitation_probability_max'],
        index,
      )?.toInt(),
    );
  }

  num? _numberAt(Object? value, int index) {
    if (value is! List || index >= value.length) {
      return null;
    }
    return value[index] is num ? value[index] as num : null;
  }

  String _dateKey(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';
}
