import 'dart:convert';
import 'package:http/http.dart' as http;
import 'weather_model.dart';

Future<Weather> fetchWeather(String city) async {
  final apiKey = '5f84b0d37545b0340d2b5274fb4e0f10';
  final url = Uri.parse(
    'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric',
  );

  final response = await http.get(url);

  if (response.statusCode == 200) {
    return Weather.fromJson(json.decode(response.body));
  } else {
    throw Exception('City not found');
  }
}
