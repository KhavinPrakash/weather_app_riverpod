import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'weather_model.dart';
import 'weather_api.dart';

final cityProvider = StateProvider<String>((ref) => '');

final searchCityProvider = StateProvider<String?>((ref) => null);

final weatherProvider = FutureProvider<Weather?>((ref) async {
  final city = ref.watch(searchCityProvider);
  if (city == null || city.isEmpty) return null;
  return fetchWeather(city);
});
