import 'package:flutter/material.dart';
import 'package:weather_app/features/presentation/model/weather_model.dart';
import 'package:weather_app/features/service/weather_service.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<WeatherScreen> {
  //api key
  final _weatherService = WeatherService(apikey: "4b9dce983fbe79354a5deddd62a00438");
  WeatherModel? _weatherModel;

  //featch weather

  //get city
  _featchWeather ()async{
    String cityName = await _weatherService.getCurrentCity();

//get weather for city 
  try {
    final weather = await _weatherService.getWeather(cityName);
    setState(() {
      _weatherModel = weather;
    });
  }
  catch (e){
    print(e);
  }
  }

  //weather  animation

  //init state 
  @override
  void initState() {
    super.initState();
    _featchWeather();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: .center,
        children: [
          Text(_weatherModel?.cityName ?? "loading city"), 
          Text("${_weatherModel?.temperature.round()}C ")
        ],
      ),
    );
  }
}
