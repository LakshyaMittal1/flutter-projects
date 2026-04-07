import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'location_service.dart';
import 'map_picker_screen.dart';
import 'package:latlong2/latlong.dart';
import 'background_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {

  // Location
  double? savedLat;
  double? savedLng;
  bool isLoadingLocation = false;

  // Geofence radius
  double geofenceRadius = 40.0;

  // Meal times
  TimeOfDay lunchStart = const TimeOfDay(hour: 12, minute: 0);
  TimeOfDay lunchEnd = const TimeOfDay(hour: 14, minute: 0);
  TimeOfDay dinnerStart = const TimeOfDay(hour: 19, minute: 0);
  TimeOfDay dinnerEnd = const TimeOfDay(hour: 21, minute: 0);

  // Notification delay (in minutes)
  int notificationDelay = 5;

  bool notificationsEnabled = false;
  int snoozeDuration = 5; // ADD THIS LINE

  // Price per meal
  int pricePerMeal = 50;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    
    setState(() {
      // Location
      savedLat = prefs.getDouble('mess_latitude');
      savedLng = prefs.getDouble('mess_longitude');
      
      // Geofence
      geofenceRadius = prefs.getDouble('geofence_radius') ?? 40.0;
      
      // Lunch time
      lunchStart = TimeOfDay(
        hour: prefs.getInt('lunch_start_hour') ?? 12,
        minute: prefs.getInt('lunch_start_minute') ?? 0,
      );
      lunchEnd = TimeOfDay(
        hour: prefs.getInt('lunch_end_hour') ?? 14,
        minute: prefs.getInt('lunch_end_minute') ?? 0,
      );
      
      // Dinner time
      dinnerStart = TimeOfDay(
        hour: prefs.getInt('dinner_start_hour') ?? 19,
        minute: prefs.getInt('dinner_start_minute') ?? 0,
      );
      dinnerEnd = TimeOfDay(
        hour: prefs.getInt('dinner_end_hour') ?? 21,
        minute: prefs.getInt('dinner_end_minute') ?? 0,
      );
      
      // Notification delay
      notificationDelay = prefs.getInt('notification_delay') ?? 5;

      snoozeDuration = prefs.getInt('snooze_duration') ?? 5; // ADD THIS LINE

      notificationsEnabled = prefs.getBool('notifications_enabled') ?? false;
      
      // Price
      pricePerMeal = prefs.getInt('price_per_meal') ?? 50;
    });
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    
    // Geofence
    await prefs.setDouble('geofence_radius', geofenceRadius);
    
    // Lunch time
    await prefs.setInt('lunch_start_hour', lunchStart.hour);
    await prefs.setInt('lunch_start_minute', lunchStart.minute);
    await prefs.setInt('lunch_end_hour', lunchEnd.hour);
    await prefs.setInt('lunch_end_minute', lunchEnd.minute);
    
    // Dinner time
    await prefs.setInt('dinner_start_hour', dinnerStart.hour);
    await prefs.setInt('dinner_start_minute', dinnerStart.minute);
    await prefs.setInt('dinner_end_hour', dinnerEnd.hour);
    await prefs.setInt('dinner_end_minute', dinnerEnd.minute);
    
    // Notification delay
    await prefs.setInt('notification_delay', notificationDelay);

    await prefs.setBool('notifications_enabled', notificationsEnabled);

    await prefs.setInt('snooze_duration', snoozeDuration); // ADD THIS LINE

    
    // Price
    await prefs.setInt('price_per_meal', pricePerMeal);
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Settings saved successfully'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _detectLocation() async {
    setState(() {
      isLoadingLocation = true;
    });

    final position = await LocationService.getCurrentLocation();

    if (position == null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to get location. Please check permissions.'),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Colors.red,
          ),
        );
      }
      setState(() {
        isLoadingLocation = false;
      });
      return;
    }

    final saved = await LocationService.saveMessLocation(
      position.latitude,
      position.longitude,
    );

    setState(() {
      if (saved) {
        savedLat = position.latitude;
        savedLng = position.longitude;
      }
      isLoadingLocation = false;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            saved
                ? 'Location saved successfully!'
                : 'Failed to save location',
          ),
          behavior: SnackBarBehavior.floating,
          backgroundColor: saved ? Colors.green : Colors.red,
        ),
      );
    }
  }

  Future<void> _pickTime({
    required TimeOfDay initial,
    required String label,
    required Function(TimeOfDay) onPicked,
  }) async {
    final time = await showTimePicker(
      context: context,
      initialTime: initial,
      helpText: 'Select $label',
    );

    if (time != null) {
      setState(() {
        onPicked(time);
      });
    }
  }

  String _formatTime(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: const Text(
          'Settings',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.black87,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: _saveSettings,
            icon: const Icon(Icons.save),
            tooltip: 'Save Settings',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Location Section
          _buildSectionTitle('Mess Location'),
          _buildLocationCard(),
          const SizedBox(height: 24),

          // Geofence Radius
          _buildSectionTitle('Geofence Radius'),
          _buildGeofenceCard(),
          const SizedBox(height: 24),

          // Meal Times
          _buildSectionTitle('Meal Times'),
          _buildMealTimesCard(),
          const SizedBox(height: 24),

          // Notification Settings
          _buildSectionTitle('Notification Settings'),
          _buildNotificationCard(),
          const SizedBox(height: 24),

          // Price Settings
          _buildSectionTitle('Price Settings'),
          _buildPriceCard(),
          const SizedBox(height: 24),

          // Save Button
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _saveSettings,
              icon: const Icon(Icons.save),
              label: const Text('Save All Settings'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Colors.deepOrange,
              ),
            ),
          ),

          const SizedBox(height: 12),



OutlinedButton(
  onPressed: () async {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();
    
    // Clear lunch notification flag
    await prefs.remove('last_notification_lunch_${now.year}_${now.month}_${now.day}');
    // Clear dinner notification flag
    await prefs.remove('last_notification_dinner_${now.year}_${now.month}_${now.day}');
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Notification flags cleared! You can test again.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  },
  child: const Text('Reset Today\'s Notifications'),
),
const SizedBox(height: 12),
OutlinedButton(
  onPressed: () async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Testing background callback...'),
        behavior: SnackBarBehavior.floating,
      ),
    );
    
    // Import this at the top: import 'background_service.dart';
    await checkMealCallback();
  },
  child: const Text('Test Background Task Manually'),
),







        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.black54,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildLocationCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (savedLat != null && savedLng != null) ...[
            Row(
              children: [
                Icon(Icons.location_on, color: Colors.green[600], size: 20),
                const SizedBox(width: 8),
                const Text(
                  'Location Saved',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Lat: ${savedLat!.toStringAsFixed(6)}\nLng: ${savedLng!.toStringAsFixed(6)}',
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[600],
                fontFamily: 'monospace',
              ),
            ),
            const Divider(height: 24),
          ],
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: isLoadingLocation ? null : _detectLocation,
                  icon: isLoadingLocation
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.my_location),
                  label: const Text('Auto Detect'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
  child: OutlinedButton.icon(
    onPressed: () async {
      final result = await Navigator.push<LatLng>(
        context,
        MaterialPageRoute(
          builder: (context) => MapPickerScreen(
            initialLat: savedLat,
            initialLng: savedLng,
          ),
        ),
      );

      if (result != null) {
        final saved = await LocationService.saveMessLocation(
          result.latitude,
          result.longitude,
        );

        setState(() {
          if (saved) {
            savedLat = result.latitude;
            savedLng = result.longitude;
          }
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                saved
                    ? 'Location saved from map!'
                    : 'Failed to save location',
              ),
              behavior: SnackBarBehavior.floating,
              backgroundColor: saved ? Colors.green : Colors.red,
            ),
          );
        }
      }
    },
    icon: const Icon(Icons.map),
    label: const Text('Pick on Map'),
    style: OutlinedButton.styleFrom(
      padding: const EdgeInsets.symmetric(vertical: 12),
    ),
  ),
),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGeofenceCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Detection Range',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
              Text(
                '${geofenceRadius.toInt()} meters',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.deepOrange,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Slider(
            value: geofenceRadius,
            min: 20,
            max: 100,
            divisions: 16,
            label: '${geofenceRadius.toInt()}m',
            activeColor: Colors.deepOrange,
            onChanged: (value) {
              setState(() {
                geofenceRadius = value;
              });
            },
          ),
          Text(
            'App will detect when you\'re within this range of mess',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMealTimesCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Lunch time
          Row(
            children: [
              const Text('☀️', style: TextStyle(fontSize: 24)),
              const SizedBox(width: 12),
              const Text(
                'Lunch',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
              const Spacer(),
              _buildTimeButton(lunchStart, 'Start', (time) {
                lunchStart = time;
              }),
              const SizedBox(width: 8),
              const Text('-', style: TextStyle(color: Colors.grey)),
              const SizedBox(width: 8),
              _buildTimeButton(lunchEnd, 'End', (time) {
                lunchEnd = time;
              }),
            ],
          ),
          const Divider(height: 24),
          // Dinner time
          Row(
            children: [
              const Text('🌙', style: TextStyle(fontSize: 24)),
              const SizedBox(width: 12),
              const Text(
                'Dinner',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
              const Spacer(),
              _buildTimeButton(dinnerStart, 'Start', (time) {
                dinnerStart = time;
              }),
              const SizedBox(width: 8),
              const Text('-', style: TextStyle(color: Colors.grey)),
              const SizedBox(width: 8),
              _buildTimeButton(dinnerEnd, 'End', (time) {
                dinnerEnd = time;
              }),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTimeButton(
    TimeOfDay time,
    String label,
    Function(TimeOfDay) onPicked,
  ) {
    return OutlinedButton(
      onPressed: () => _pickTime(
        initial: time,
        label: label,
        onPicked: onPicked,
      ),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        minimumSize: const Size(80, 36),
      ),
      child: Text(
        _formatTime(time),
        style: const TextStyle(fontSize: 13),
      ),
    );
  }

  Widget _buildNotificationCard() {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.grey[200]!),
    ),
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Enable/Disable Toggle
        Row(
          children: [
            Icon(
              Icons.notifications_active,
              color: notificationsEnabled ? Colors.deepOrange : Colors.grey,
              size: 24,
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'Enable Notifications',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
            ),
            // Switch(
            //   value: notificationsEnabled,
            //   onChanged: (value) {
            //     setState(() {
            //       notificationsEnabled = value;
            //     });
            //   },
            //   activeColor: Colors.deepOrange,
            // ),
            Switch(
              value: notificationsEnabled,
              onChanged: (value) async {
                setState(() {
                  notificationsEnabled = value;
                });

                // Start or stop background service based on toggle
                if (value) {
                  await BackgroundService.startMealChecking();
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Auto notifications enabled'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  }
                } else {
                  await BackgroundService.stopMealChecking();
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Auto notifications disabled'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  }
                }
              },
              activeColor: Colors.deepOrange,
            ),
          ],
        ),
        
        // Show delay slider only if notifications are enabled
        if (notificationsEnabled) ...[
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Snooze Duration',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
              Text(
                '$snoozeDuration minutes',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.deepOrange,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Slider(
            value: snoozeDuration.toDouble(),
            min: 1,
            max: 15,
            divisions: 14,
            label: '$snoozeDuration min',
            activeColor: Colors.deepOrange,
            onChanged: (value) {
              setState(() {
                snoozeDuration = value.toInt();
              });
            },
          ),
          Text(
            'How long to wait before re-sending notification after snooze',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Notification Delay',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
              Text(
                '$notificationDelay minutes',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.deepOrange,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Slider(
            value: notificationDelay.toDouble(),
            min: 1,
            max: 15,
            divisions: 14,
            label: '$notificationDelay min',
            activeColor: Colors.deepOrange,
            onChanged: (value) {
              setState(() {
                notificationDelay = value.toInt();
              });
            },
          ),
          Text(
            'Wait this long after entering mess before sending notification',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
        ],
      ],
    ),
  );
}

  Widget _buildPriceCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const Text(
            '💰',
            style: TextStyle(fontSize: 24),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'Price per Meal',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 15,
              ),
            ),
          ),
          const Text(
            '₹',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 4),
          SizedBox(
            width: 80,
            child: TextField(
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.deepOrange,
              ),
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(
                    color: Colors.deepOrange,
                    width: 2,
                  ),
                ),
              ),
              controller: TextEditingController(text: pricePerMeal.toString())
                ..selection = TextSelection.fromPosition(
                  TextPosition(offset: pricePerMeal.toString().length),
                ),
              onChanged: (value) {
                final price = int.tryParse(value);
                if (price != null && price > 0) {
                  setState(() {
                    pricePerMeal = price;
                  });
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}