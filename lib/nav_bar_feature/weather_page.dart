import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  double? temperature;
  int? weatherCode;
  bool isLoading = true;
  String? error;
  String? weatherDescription;

  @override
  void initState() {
    super.initState();
    fetchWeather();
  }

  String getWeatherAnimation(int? code) {
    if (code == null) {
      return 'assets/images/cloudy.png';
    }

    // WMO Weather interpretation codes
    if (code == 0) {
      return 'assets/images/sunny.png'; // Clear sky
    }
    if (code >= 1 && code <= 3) {
      return 'assets/images/cloudy.gif'; // Mainly clear, partly cloudy, overcast
    }
    if (code >= 45 && code <= 48) {
      return 'assets/images/cloudy.gif'; // Fog
    }
    if (code >= 51 && code <= 67) {
      return 'assets/images/cloudy.gif'; // Drizzle and rain (using cloudy for now)
    }
    if (code >= 71 && code <= 77) {
      return 'assets/images/cloudy.gif'; // Snow fall (using cloudy for now)
    }
    if (code >= 80 && code <= 82) {
      return 'assets/images/cloudy.gif'; // Rain showers (using cloudy for now)
    }
    if (code >= 85 && code <= 86) {
      return 'assets/images/cloudy.gif'; // Snow showers (using cloudy for now)
    }
    if (code >= 95 && code <= 99) {
      return 'assets/images/storm.gif'; // Thunderstorm
    }

    // Additional conditions for windy weather
    if (code >= 10 && code <= 12) {
      return 'assets/images/cloudy.gif'; // Windy conditions (using cloudy for now)
    }

    return 'assets/images/cloudy.gif'; // Default
  }

  IconData _getWeatherIcon(int? code) {
    if (code == null) return Icons.cloud;

    if (code == 0) return Icons.wb_sunny; // Clear sky
    if (code >= 1 && code <= 3) return Icons.cloud; // Cloudy
    if (code >= 45 && code <= 48) return Icons.foggy; // Fog
    if (code >= 51 && code <= 67) return Icons.grain; // Rain
    if (code >= 71 && code <= 77) return Icons.ac_unit; // Snow
    if (code >= 80 && code <= 82) return Icons.grain; // Rain showers
    if (code >= 85 && code <= 86) return Icons.ac_unit; // Snow showers
    if (code >= 95 && code <= 99) return Icons.thunderstorm; // Thunderstorm
    if (code >= 10 && code <= 12) return Icons.air; // Windy

    return Icons.cloud;
  }

  Color _getWeatherColor(int? code) {
    if (code == null) return Colors.grey;

    if (code == 0) return Colors.orange; // Clear sky
    if (code >= 1 && code <= 3) return Colors.grey; // Cloudy
    if (code >= 45 && code <= 48) return Colors.blueGrey; // Fog
    if (code >= 51 && code <= 67) return Colors.blue; // Rain
    if (code >= 71 && code <= 77) return Colors.lightBlue; // Snow
    if (code >= 80 && code <= 82) return Colors.blue; // Rain showers
    if (code >= 85 && code <= 86) return Colors.lightBlue; // Snow showers
    if (code >= 95 && code <= 99) return Colors.purple; // Thunderstorm
    if (code >= 10 && code <= 12) return Colors.teal; // Windy

    return Colors.grey;
  }

  String getWeatherDescription(int? code) {
    if (code == null) return 'Unknown';

    switch (code) {
      case 0:
        return 'Clear sky';
      case 1:
        return 'Mainly clear';
      case 2:
        return 'Partly cloudy';
      case 3:
        return 'Overcast';
      case 10:
      case 11:
      case 12:
        return 'Windy';
      case 45:
      case 48:
        return 'Foggy';
      case 51:
      case 53:
      case 55:
        return 'Light drizzle';
      case 56:
      case 57:
        return 'Freezing drizzle';
      case 61:
      case 63:
      case 65:
        return 'Rain';
      case 66:
      case 67:
        return 'Freezing rain';
      case 71:
      case 73:
      case 75:
        return 'Snow fall';
      case 77:
        return 'Snow grains';
      case 80:
      case 81:
      case 82:
        return 'Rain showers';
      case 85:
      case 86:
        return 'Snow showers';
      case 95:
        return 'Thunderstorm';
      case 96:
      case 99:
        return 'Thunderstorm with hail';
      default:
        return 'Unknown weather';
    }
  }

  Future<void> fetchWeather() async {
    final settings = Provider.of<SettingsProvider>(context, listen: false);

    setState(() {
      isLoading = true;
      error = null;
    });

    // Check if location access is enabled
    if (!settings.locationAccess) {
      setState(() {
        error =
            'Location access is disabled. Enable it in settings to see weather data.';
        isLoading = false;
      });
      return;
    }

    try {
      // Example: Manila, Philippines (lat: 14.5995, lon: 120.9842)
      final url = Uri.parse(
        'https://api.open-meteo.com/v1/forecast?latitude=14.5995&longitude=120.9842&current_weather=true',
      );
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          temperature = data['current_weather']['temperature']?.toDouble();
          weatherCode = data['current_weather']['weathercode'];
          weatherDescription = getWeatherDescription(weatherCode);
          isLoading = false;
        });
      } else {
        setState(() {
          error = 'Failed to load weather data';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        error = 'Error: $e';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsProvider>(
      builder: (context, settings, child) {
        return Center(
          child: isLoading
              ? const CircularProgressIndicator()
              : error != null
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.location_off, size: 64, color: Colors.red),
                    const SizedBox(height: 16),
                    Text(
                      error!,
                      style: const TextStyle(color: Colors.red),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        // Navigate to settings or enable location
                        settings.toggleLocationAccess();
                        fetchWeather(); // Retry fetching weather
                      },
                      child: const Text('Enable Location Access'),
                    ),
                  ],
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Dynamic GIF animation based on weather
                    Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Image.asset(
                        getWeatherAnimation(weatherCode),
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          debugPrint('GIF error: $error');
                          // Show weather icon with text description
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                _getWeatherIcon(weatherCode),
                                size: 64,
                                color: _getWeatherColor(weatherCode),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'GIF Loading...',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      weatherDescription ?? 'Unknown weather',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      temperature != null
                          ? '${temperature!.toStringAsFixed(1)}°C'
                          : 'No data',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Manila, Philippines',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Colors.grey[1000]),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: fetchWeather,
                      child: const Text('Refresh'),
                    ),
                  ],
                ),
        );
      },
    );
  }
}
