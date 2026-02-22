import 'package:weatherapp/models/weather_model.dart';

class WeatherStates {}

class InitialState extends WeatherStates {}

class WeatherLoadedState extends WeatherStates {
  WeatherModel weatherModel;

  WeatherLoadedState({required this.weatherModel});
}

class WeatherFilureState extends WeatherStates {}
