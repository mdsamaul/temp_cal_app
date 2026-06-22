class TemperatureConverter {
  static double celsiusToFahrenheit(double c) {
    return (c * 9 / 5) + 32;
  }

  static double fahrenheitToCelsius(double f) {
    return (f - 32) * 5 / 9;
  }

  static double celsiusToKelvin(double c) {
    return c + 273.15;
  }

  static double kelvinToCelsius(double k) {
    return k - 273.15;
  }

  static double fahrenheitToKelvin(double f) {
    double celsius = fahrenheitToCelsius(f);
    return celsiusToKelvin(celsius);
  }

  static double kelvinToFahrenheit(double k) {
    double celsius = kelvinToCelsius(k);
    return celsiusToFahrenheit(celsius);
  }
}