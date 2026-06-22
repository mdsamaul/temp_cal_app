
import '../../../../core/utils/temperature_converter.dart';

class ConvertTemperature {
  double convertToCelsius(double value) {
    return TemperatureConverter.fahrenheitToCelsius(value);
  }

  double convertToFahrenheit(double value) {
    return TemperatureConverter.celsiusToFahrenheit(value);
  }

  double convertToKelvin(double value) {
    return TemperatureConverter.celsiusToKelvin(value);
  }

  double convertFromKelvin(double value) {
    return TemperatureConverter.kelvinToCelsius(value);
  }

  double convertFahrenheitToKelvin(double value) {
    return TemperatureConverter.fahrenheitToKelvin(value);
  }

  double convertKelvinToFahrenheit(double value) {
    return TemperatureConverter.kelvinToFahrenheit(value);
  }
}