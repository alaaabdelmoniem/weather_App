import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weatherapp/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weatherapp/models/weather_model.dart';
import 'package:weatherapp/services/weather_service.dart';

class GetWeatherCubit extends Cubit<WeatherStates> {
  GetWeatherCubit() : super(InitialState());
  WeatherModel? weatherModel;
  getWeather({required String cityName}) async {
    try {
      weatherModel = await WeatherService().getCurrentWeather(
        cityName: cityName,
      );
      emit(WeatherLoadedState(
        weatherModel: weatherModel!
      ));
    } catch (e) {
      emit(WeatherFilureState());
    }
  }

}


// create state

