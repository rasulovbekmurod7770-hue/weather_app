import 'dart:convert';

import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:weather_app/features/presentation/model/weather_model.dart';
import 'package:http/http.dart' as http;

class WeatherService {
  final String baseURL = "https://api.openweathermap.org/data/2.5/weather";
  final String apikey;

  WeatherService({required this.apikey});

  Future<WeatherModel> getWeather(String cityName) async {
    final response = await http.get(
      Uri.parse("$baseURL?q=$cityName&appid=$apikey&units=metric"),
    );
    if (response.statusCode == 200) {
      return WeatherModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("failed to load");
    }
  }

  Future<String> getCurrentCity() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    // fetch the current location
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    //convert the location into a list of placemark objects
    List<Placemark> placemark = await Geocoding().placemarkFromCoordinates(
      position.latitude,
      position.longitude,
    );



    //extract the city name 
    String? city = placemark[0].locality;

    return city ?? "";
  }
}
