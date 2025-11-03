import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _nameController = TextEditingController();
  final _bioController = TextEditingController();
  bool _isEditing = false;
  final ImagePicker _picker = ImagePicker();

  // Weather variables
  double? temperature;
  int? weatherCode;
  bool isLoading = false;
  String? error;
  String? weatherDescription;

  @override
  void initState() {
    super.initState();
    // Initialize controllers with current values
    final settings = Provider.of<SettingsProvider>(context, listen: false);
    _nameController.text = settings.profileName;
    _bioController.text = settings.profileBio;

    // Fetch weather data
    fetchWeather();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    final settings = Provider.of<SettingsProvider>(context, listen: false);
    settings.setProfileName(_nameController.text);

    final bioText = _bioController.text;
    settings.setProfileBio(bioText);

    // Check for universal unlock command in bio
    if (bioText.toLowerCase().trim() == "hi user unlock") {
      settings.unlockAllFeatures();

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('🎉 All Knowledge Quest features unlocked!'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 3),
        ),
      );
    }
    // Check for universal lock command in bio
    else if (bioText.toLowerCase().trim() == "poen") {
      settings.lockAllFeatures();

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('🔒 All Knowledge Quest features locked!'),
          backgroundColor: Colors.orange,
          duration: Duration(seconds: 3),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile updated successfully'),
          backgroundColor: Colors.green,
        ),
      );
    }

    setState(() {
      _isEditing = false;
    });
  }

  void _cancelEdit() {
    final settings = Provider.of<SettingsProvider>(context, listen: false);
    _nameController.text = settings.profileName;
    _bioController.text = settings.profileBio;

    setState(() {
      _isEditing = false;
    });
  }

  // Weather methods
  String getWeatherAnimation(int? code) {
    if (code == null) return 'lib/logos/weather/sunny.gif';

    // WMO Weather interpretation codes
    switch (code) {
      case 0:
        return 'lib/logos/weather/sunny.gif';
      case 1:
      case 2:
      case 3:
        return 'lib/logos/weather/cloudy.gif';
      case 45:
      case 48:
        return 'lib/logos/weather/foggy.gif';
      case 51:
      case 53:
      case 55:
      case 61:
      case 63:
      case 65:
        return 'lib/logos/weather/rainy.gif';
      case 71:
      case 73:
      case 75:
      case 77:
        return 'lib/logos/weather/snowy.gif';
      case 95:
      case 96:
      case 99:
        return 'lib/logos/weather/stormy.gif';
      default:
        return 'lib/logos/weather/sunny.gif';
    }
    // Additional conditions for windy weather
  }

  IconData _getWeatherIcon(int? code) {
    if (code == null) return Icons.wb_sunny;

    switch (code) {
      case 0:
        return Icons.wb_sunny;
      case 1:
      case 2:
      case 3:
        return Icons.wb_cloudy;
      case 45:
      case 48:
        return Icons.foggy;
      case 51:
      case 53:
      case 55:
      case 61:
      case 63:
      case 65:
        return Icons.grain;
      case 71:
      case 73:
      case 75:
      case 77:
        return Icons.ac_unit;
      case 95:
      case 96:
      case 99:
        return Icons.thunderstorm;
      default:
        return Icons.help_outline;
    }
  }

  Color _getWeatherColor(int? code) {
    if (code == null) return Colors.orange;

    switch (code) {
      case 0:
        return Colors.orange;
      case 1:
      case 2:
      case 3:
        return Colors.grey;
      case 45:
      case 48:
        return Colors.blueGrey;
      case 51:
      case 53:
      case 55:
      case 61:
      case 63:
      case 65:
        return Colors.blue;
      case 71:
      case 73:
      case 75:
      case 77:
        return Colors.lightBlue;
      case 95:
      case 96:
      case 99:
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  String getWeatherDescription(int? code) {
    if (code == null) return 'Unknown weather';

    switch (code) {
      case 0:
        return 'Clear sky';
      case 1:
        return 'Mainly clear';
      case 2:
        return 'Partly cloudy';
      case 3:
        return 'Overcast';
      case 45:
      case 48:
        return 'Fog';
      case 51:
      case 53:
      case 55:
        return 'Drizzle';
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
    setState(() {
      isLoading = true;
      error = null;
    });

    try {
      final response = await http.get(
        Uri.parse(
          'https://api.open-meteo.com/v1/forecast?latitude=14.5995&longitude=120.9842&current_weather=true',
        ),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          temperature = data['current_weather']['temperature']?.toDouble();
          weatherCode = data['current_weather']['weathercode'];
          weatherDescription = getWeatherDescription(weatherCode);
          isLoading = false;
        });
      } else {
        throw Exception('Failed to load weather data');
      }
    } catch (e) {
      setState(() {
        error = 'Error: $e';
        isLoading = false;
      });
    }
  }

  // Profile image methods
  Future<void> _pickProfileImageFromCamera() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 85,
      );

      if (image != null) {
        // Verify the file exists
        final file = File(image.path);
        if (await file.exists()) {
          // Save to SettingsProvider
          if (mounted) {
            final settings = Provider.of<SettingsProvider>(
              context,
              listen: false,
            );
            settings.setProfileImagePath(image.path);

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Profile photo updated successfully!'),
                backgroundColor: Colors.green,
              ),
            );
          }
        } else {
          throw Exception('Image file not found');
        }
      }
    } catch (e) {
      debugPrint('Camera error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error taking photo: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _pickProfileImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 85,
      );

      if (image != null) {
        // Verify the file exists
        final file = File(image.path);
        if (await file.exists()) {
          // Save to SettingsProvider
          if (mounted) {
            final settings = Provider.of<SettingsProvider>(
              context,
              listen: false,
            );
            settings.setProfileImagePath(image.path);

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Profile photo updated successfully!'),
                backgroundColor: Colors.green,
              ),
            );
          }
        } else {
          throw Exception('Image file not found');
        }
      }
    } catch (e) {
      debugPrint('Gallery error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error selecting photo: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _showImagePickerOptions() {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.photo_camera),
                title: const Text('Camera'),
                onTap: () {
                  Navigator.of(context).pop();
                  _pickProfileImageFromCamera();
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery'),
                onTap: () {
                  Navigator.of(context).pop();
                  _pickProfileImageFromGallery();
                },
              ),
              Consumer<SettingsProvider>(
                builder: (context, settings, child) {
                  if (settings.profileImagePath.isNotEmpty) {
                    return ListTile(
                      leading: const Icon(Icons.delete),
                      title: const Text('Remove Photo'),
                      onTap: () {
                        Navigator.of(context).pop();
                        settings.setProfileImagePath('');
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Profile photo removed!'),
                            backgroundColor: Colors.orange,
                          ),
                        );
                      },
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsProvider>(
      builder: (context, settings, child) {
        return Scaffold(
          backgroundColor: Theme.of(context).colorScheme.surface,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  const SizedBox(height: 20),

                  // Circular Profile Image/Icon in Upper Middle (Centered)
                  Center(
                    child: Consumer<SettingsProvider>(
                      builder: (context, settings, child) {
                        return GestureDetector(
                          onTap: () {
                            if (settings.profileImagePath.isNotEmpty) {
                              _showProfileImageViewer();
                            } else {
                              _showImagePickerOptions();
                            }
                          },
                          onLongPress: () {
                            _showImagePickerOptions();
                          },
                          child: Stack(
                            children: [
                              Container(
                                width: 120,
                                height: 120,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.surfaceContainer,
                                  border: Border.all(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.outline,
                                    width: 3,
                                  ),
                                ),
                                child: ClipOval(
                                  child: settings.profileImagePath.isNotEmpty
                                      ? Image.file(
                                          File(settings.profileImagePath),
                                          fit: BoxFit.cover,
                                          errorBuilder:
                                              (context, error, stackTrace) {
                                                return Icon(
                                                  Icons.cloud,
                                                  size: 70,
                                                  color: Theme.of(context)
                                                      .colorScheme
                                                      .onSurface
                                                      .withValues(alpha: 0.5),
                                                );
                                              },
                                        )
                                      : Icon(
                                          Icons.cloud,
                                          size: 70,
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onSurface
                                              .withValues(alpha: 0.5),
                                        ),
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primary,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.surface,
                                      width: 2,
                                    ),
                                  ),
                                  padding: const EdgeInsets.all(6),
                                  child: Icon(
                                    Icons.camera_alt,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onPrimary,
                                    size: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 40),

                  // User Name Display/Edit
                  if (_isEditing)
                    Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surfaceContainer,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Theme.of(
                              context,
                            ).colorScheme.shadow.withValues(alpha: 0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: _nameController,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        maxLength: 50,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w500,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          hintText: 'Enter your name',
                          counterText: '',
                        ),
                      ),
                    )
                  else
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _isEditing = true;
                        });
                      },
                      child: Text(
                        settings.profileName.isEmpty
                            ? 'User name'
                            : settings.profileName,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w500,
                          color: settings.profileName.isEmpty
                              ? Theme.of(
                                  context,
                                ).colorScheme.onSurface.withValues(alpha: 0.6)
                              : Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),

                  const SizedBox(height: 20),

                  // Bio Section
                  if (_isEditing)
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surfaceContainer,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Theme.of(
                              context,
                            ).colorScheme.shadow.withValues(alpha: 0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: _bioController,
                        maxLines: 3,
                        maxLength: 200,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          hintText: 'Tell us about yourself...',
                          counterText: '',
                        ),
                      ),
                    )
                  else
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _isEditing = true;
                        });
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                        child: Text(
                          settings.profileBio.isEmpty
                              ? 'Add your bio here...'
                              : settings.profileBio,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                            color:
                                settings.profileBio.isEmpty ||
                                    settings.profileBio ==
                                        'Add your bio here...'
                                ? Theme.of(
                                    context,
                                  ).colorScheme.onSurface.withValues(alpha: 0.6)
                                : Theme.of(context).colorScheme.onSurface,
                            fontStyle:
                                settings.profileBio.isEmpty ||
                                    settings.profileBio ==
                                        'Add your bio here...'
                                ? FontStyle.italic
                                : FontStyle.normal,
                          ),
                        ),
                      ),
                    ),

                  const SizedBox(height: 30),

                  // Weather Section - Same as home page
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Card(
                      elevation: 4,
                      child: Container(
                        width:
                            MediaQuery.of(context).size.width *
                            0.5, // Half screen width
                        padding: const EdgeInsets.all(12.0),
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
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    temperature != null
                                        ? '${temperature!.toStringAsFixed(1)}°C'
                                        : 'No data',
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Manila, Philippines',
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface
                                          .withValues(alpha: 0.6),
                                    ),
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
                                        fontSize: 9,
                                        fontStyle: FontStyle.italic,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSurface
                                            .withValues(alpha: 0.7),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  ElevatedButton(
                                    onPressed: fetchWeather,
                                    child: const Text(
                                      'Refresh',
                                      style: TextStyle(fontSize: 10),
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Edit/Save/Cancel buttons
                  if (_isEditing)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton(
                          onPressed: _cancelEdit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Theme.of(
                              context,
                            ).colorScheme.surfaceContainer,
                            foregroundColor: Theme.of(
                              context,
                            ).colorScheme.onSurface,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                          ),
                          child: const Text('Cancel'),
                        ),
                        ElevatedButton(
                          onPressed: _saveProfile,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Theme.of(
                              context,
                            ).colorScheme.primary,
                            foregroundColor: Theme.of(
                              context,
                            ).colorScheme.onPrimary,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                          ),
                          child: const Text('Save'),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showProfileImageViewer() {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.9),
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Consumer<SettingsProvider>(
            builder: (context, settings, child) {
              return Stack(
                children: [
                  // Full screen overlay
                  Positioned.fill(
                    child: GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Container(color: Colors.transparent),
                    ),
                  ),
                  // Centered large profile image
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Large circular profile image
                        Container(
                          width: 300,
                          height: 300,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.grey[300],
                            border: Border.all(color: Colors.white, width: 4),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.3),
                                blurRadius: 20,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: ClipOval(
                            child: settings.profileImagePath.isNotEmpty
                                ? Image.file(
                                    File(settings.profileImagePath),
                                    fit: BoxFit.cover,
                                    width: 300,
                                    height: 300,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Icon(
                                        Icons.cloud,
                                        size: 180,
                                        color: Colors.grey[500],
                                      );
                                    },
                                  )
                                : Icon(
                                    Icons.cloud,
                                    size: 180,
                                    color: Colors.grey[500],
                                  ),
                          ),
                        ),
                        const SizedBox(height: 30),
                        // Edit button (only shown when viewing)
                        ElevatedButton.icon(
                          onPressed: () {
                            Navigator.of(context).pop();
                            _showImagePickerOptions();
                          },
                          icon: const Icon(Icons.edit, color: Colors.white),
                          label: const Text('Change Profile Picture'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Close button
                  Positioned(
                    top: 40,
                    right: 20,
                    child: IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(
                        Icons.close,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
