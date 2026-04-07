import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'meal_log.dart';
import 'notification_service.dart';

class BackgroundService {
  static const int alarmId = 0;

  /// Initialize the background service
  static Future<void> initialize() async {
    await AndroidAlarmManager.initialize();
  }

  /// Start periodic meal checking (every 15 minutes)
  static Future<void> startMealChecking() async {
    await AndroidAlarmManager.periodic(
      // const Duration(minutes: 15),
      const Duration(minutes: 1),
      alarmId,
      checkMealCallback,
      exact: true,
      wakeup: true,
      rescheduleOnReboot: true,
    );
  }

  /// Stop meal checking
  static Future<void> stopMealChecking() async {
    await AndroidAlarmManager.cancel(alarmId);
  }
}

/// Background callback - runs independently
@pragma('vm:entry-point')
Future<void> checkMealCallback() async {
  print('🔔 BACKGROUND TASK STARTED at ${DateTime.now()}');
  try {
    // Initialize Hive for background
    await Hive.initFlutter();
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(MealLogAdapter());
    }
    
    final box = await Hive.openBox<MealLog>('meals');
    final prefs = await SharedPreferences.getInstance();

    // Check if notifications are enabled
    final notificationsEnabled = prefs.getBool('notifications_enabled') ?? false;
    print('🔔 Notifications enabled: $notificationsEnabled');
    if (!notificationsEnabled) {
      print('🔔 Exiting - notifications disabled');
      return; // Exit if disabled
    }

    // Get current time
    final now = DateTime.now();
    final currentHour = now.hour;
    final currentMinute = now.minute;

    // Get meal times from settings
    final lunchStartHour = prefs.getInt('lunch_start_hour') ?? 12;
    final lunchStartMinute = prefs.getInt('lunch_start_minute') ?? 0;
    final lunchEndHour = prefs.getInt('lunch_end_hour') ?? 14;
    final lunchEndMinute = prefs.getInt('lunch_end_minute') ?? 0;
    
    final dinnerStartHour = prefs.getInt('dinner_start_hour') ?? 19;
    final dinnerStartMinute = prefs.getInt('dinner_start_minute') ?? 0;
    final dinnerEndHour = prefs.getInt('dinner_end_hour') ?? 21;
    final dinnerEndMinute = prefs.getInt('dinner_end_minute') ?? 0;

    // Convert to minutes for easier comparison
    final currentTimeMinutes = currentHour * 60 + currentMinute;
    final lunchStart = lunchStartHour * 60 + lunchStartMinute;
    final lunchEnd = lunchEndHour * 60 + lunchEndMinute;
    final dinnerStart = dinnerStartHour * 60 + dinnerStartMinute;
    final dinnerEnd = dinnerEndHour * 60 + dinnerEndMinute;

    String? mealType;
    
    // Determine if we're in lunch or dinner time
    if (currentTimeMinutes >= lunchStart && currentTimeMinutes <= lunchEnd) {
      mealType = 'Lunch';
    } else if (currentTimeMinutes >= dinnerStart && currentTimeMinutes <= dinnerEnd) {
      mealType = 'Dinner';
    } else {
      return; // Not meal time, exit
    }

    // Check if meal already exists for today
    final alreadyExists = box.values.any((meal) {
      return meal.time.year == now.year &&
             meal.time.month == now.month &&
             meal.time.day == now.day &&
             meal.type.toLowerCase() == mealType!.toLowerCase();
    });

    if (alreadyExists) {
      return; // Meal already added, exit
    }

    // Check if notification already sent today for this meal
    final lastNotificationKey = 'last_notification_${mealType.toLowerCase()}_${now.year}_${now.month}_${now.day}';
    final notificationSent = prefs.getBool(lastNotificationKey) ?? false;
    
    if (notificationSent) {
      return; // Already notified today, exit
    }

    // Check location
    final messLat = prefs.getDouble('mess_latitude');
    final messLng = prefs.getDouble('mess_longitude');
    
    if (messLat == null || messLng == null) {
      return; // No mess location set, exit
    }

    // Get current location
    try {
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.medium,
        timeLimit: const Duration(seconds: 10),
      );

      final geofenceRadius = prefs.getDouble('geofence_radius') ?? 40.0;
      
      final distance = Geolocator.distanceBetween(
        position.latitude,
        position.longitude,
        messLat,
        messLng,
      );

      if (distance > geofenceRadius) {
        return; // Not at mess, exit
      }

      // At mess! Wait for delay then send notification
      final delay = prefs.getInt('notification_delay') ?? 5;
      await Future.delayed(Duration(minutes: delay));

      // Send notification
      await NotificationService.showMealPrompt(mealType);

      // Mark notification as sent
      await prefs.setBool(lastNotificationKey, true);

    } catch (e) {
      print('Location error: $e');
      return;
    }
  } catch (e) {
    print('Background task error: $e');
  }
}