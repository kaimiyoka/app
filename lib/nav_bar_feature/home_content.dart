import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';
import '../services/notification_service.dart';
import 'diary_page.dart';
import 'todo_list_page.dart';

class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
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

  String getWeatherQuote(int? code) {
    if (code == null) {
      return 'Every day is a new beginning, regardless of the weather.';
    }

    switch (code) {
      case 0:
        return '☀️ "A sunny disposition is worth more than fortune." - Andrew Carnegie';
      case 1:
      case 2:
      case 3:
        return '🌤️ "Behind every cloud is another cloud." - Judy Garland';
      case 45:
      case 48:
        return '🌫️ "In the depth of fog, find your inner light."';
      case 51:
      case 53:
      case 55:
        return '🌧️ "Life isn\'t about waiting for the storm to pass, it\'s about learning to dance in the rain."';
      case 56:
      case 57:
        return '❄️ "The best way to warm up is to share kindness with others."';
      case 61:
      case 63:
      case 65:
        return '🌧️ "Rain is just confetti from the sky." - Unknown';
      case 66:
      case 67:
        return '🧊 "Every storm runs out of rain." - Maya Angelou';
      case 71:
      case 73:
      case 75:
        return '❄️ "Snowflakes are kisses from heaven." - Unknown';
      case 77:
        return '❄️ "In every winter\'s heart lies a quivering spring."';
      case 80:
      case 81:
      case 82:
        return '🌦️ "Let the rain kiss you, let the rain beat upon your head."';
      case 85:
      case 86:
        return '🌨️ "Snow brings a special quality with it—the power to stop life as you know it."';
      case 95:
        return '⛈️ "Thunder is good, thunder is impressive; but it is lightning that does the work." - Mark Twain';
      case 96:
      case 99:
        return '⛈️ "After every storm, the sun will smile; for every problem, there is a solution."';
      default:
        return '🌍 "Weather is the poetry of the atmosphere."';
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
        error = 'Location access disabled';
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
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Greeting
          Text(
            "Hi User! Welcome back",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Text(
            "How may I assist you?",
            style: TextStyle(
              fontSize: 18,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 20),

          // Weather Section - Smaller and left-aligned
          Align(
            alignment: Alignment.centerLeft,
            child: Card(
              elevation: 4,
              child: Container(
                width:
                    MediaQuery.of(context).size.width *
                    0.6, // Increased to 60% screen width
                constraints: const BoxConstraints(maxWidth: 300, minWidth: 200),
                padding: const EdgeInsets.all(10.0),
                child: isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : error != null
                    ? Column(
                        children: [
                          Text(
                            error!,
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 12,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 6),
                          ElevatedButton(
                            onPressed: fetchWeather,
                            child: const Text(
                              'Retry',
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          // Dynamic GIF animation based on weather - smaller
                          Image.asset(
                            getWeatherAnimation(weatherCode),
                            width: 50,
                            height: 50,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              return Icon(
                                _getWeatherIcon(weatherCode),
                                size: 25,
                                color: _getWeatherColor(weatherCode),
                              );
                            },
                          ),
                          const SizedBox(height: 8),
                          Text(
                            weatherDescription ?? 'Unknown weather',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            temperature != null
                                ? '${temperature!.toStringAsFixed(1)}°C'
                                : 'No data',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Manila, Philippines',
                            style: TextStyle(
                              fontSize: 9,
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurface.withValues(alpha: 0.6),
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),
                          // Weather Quote
                          Container(
                            padding: const EdgeInsets.all(6.0),
                            decoration: BoxDecoration(
                              color: Theme.of(
                                context,
                              ).colorScheme.surfaceContainer,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              getWeatherQuote(weatherCode),
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 8,
                                fontStyle: FontStyle.italic,
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurface.withValues(alpha: 0.7),
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: fetchWeather,
                                  style: ElevatedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 4,
                                    ),
                                  ),
                                  child: const Text(
                                    'Refresh',
                                    style: TextStyle(fontSize: 9),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: () async {
                                    await NotificationService().showNotification(
                                      id: 1,
                                      title: '🌤️ Weather Alert',
                                      body:
                                          'Current temperature: ${temperature?.toStringAsFixed(1)}°C',
                                      payload: 'weather_test',
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 4,
                                    ),
                                  ),
                                  child: const Text(
                                    '📱',
                                    style: TextStyle(fontSize: 9),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Diary and To Do List Row
          Row(
            children: [
              // Diary Card
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DiaryPage(),
                      ),
                    );
                  },
                  child: Card(
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.book,
                                size: 20,
                                color: Colors.blue[700],
                              ),
                              const SizedBox(width: 6),
                              Text(
                                "Diary",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Diary Me - September 09, 2025 (Monday)\nTime: 10:08 am\nMood: 😊 Calm and Beautiful",
                            style: TextStyle(
                              fontSize: 12,
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Tap to open diary",
                            style: TextStyle(
                              fontSize: 12,
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurface.withValues(alpha: 0.7),
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // To Do List Card
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TodoListPage(),
                      ),
                    );
                  },
                  child: Card(
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.checklist,
                                size: 20,
                                color: Colors.green[700],
                              ),
                              const SizedBox(width: 6),
                              Text(
                                "To Do List",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Let's check your list for today",
                            style: TextStyle(
                              fontSize: 12,
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "- Morning list",
                            style: TextStyle(fontSize: 13),
                          ),
                          Text(
                            "- Afternoon List",
                            style: TextStyle(fontSize: 13),
                          ),
                          Text(
                            "- Evening List",
                            style: TextStyle(fontSize: 13),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "Tap to manage tasks",
                            style: TextStyle(
                              fontSize: 12,
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurface.withValues(alpha: 0.7),
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
