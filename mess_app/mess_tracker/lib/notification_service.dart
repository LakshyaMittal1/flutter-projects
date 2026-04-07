import 'dart:async';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'meal_log.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';

/// Bridge to communicate notification actions to the main app
class NotificationBridge {
  static final _controller = StreamController<String>.broadcast();
  static Stream<String> get stream => _controller.stream;
  static void notify(String mealType) => _controller.add(mealType);
}

/// Handles all notification-related functionality
class NotificationService {
  static final _plugin = FlutterLocalNotificationsPlugin();

  /// Initialize the notification service
  static Future<void> init() async {
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidSettings);

    await _plugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _handleNotificationResponse,
    );
  }

  /// Show a meal prompt notification with Yes/No buttons
  static Future<void> showMealPrompt(String mealType) async {
    // Get snooze duration from settings
    final prefs = await SharedPreferences.getInstance();
    final snoozeDuration = prefs.getInt('snooze_duration') ?? 5;

    final androidDetails = AndroidNotificationDetails(
      'meal_channel',
      'Meal Reminders',
      channelDescription: 'Notifications for meal tracking',
      importance: Importance.max,
      priority: Priority.high,
      actions: [
        AndroidNotificationAction('YES', 'Yes', showsUserInterface: true),
        AndroidNotificationAction('NO', 'No'),
        AndroidNotificationAction('SNOOZE', 'Snooze ($snoozeDuration min)'), // Dynamic label
      ],
    );

    await _plugin.show(
      0,
      'Add $mealType?',
      'Did you have $mealType?',
      NotificationDetails(android: androidDetails),
      payload: mealType,
    );
  }

  /// Handle notification button taps
static Future<void> _handleNotificationResponse(
  NotificationResponse response,
) async {

  print('🔔 NOTIFICATION RESPONSE RECEIVED');
  print('🔔 Action ID: ${response.actionId}');
  print('🔔 Payload: ${response.payload}');

  final mealType = response.payload ?? 'Meal';

  // Handle SNOOZE
  if (response.actionId == 'SNOOZE') {
    print('🔔 SNOOZE pressed for $mealType at ${DateTime.now()}');
    
    final prefs = await SharedPreferences.getInstance();
    final snoozeDuration = prefs.getInt('snooze_duration') ?? 5;
    
    print('🔔 Will remind again in $snoozeDuration minutes...');
    
    // Schedule notification using alarm manager
    final snoozeTime = DateTime.now().add(Duration(minutes: snoozeDuration));
    await AndroidAlarmManager.oneShotAt(
      snoozeTime,
      mealType.hashCode, // Unique ID
      () async {
        print('🔔 Sending snoozed notification for $mealType');
        await NotificationService.init();
        await NotificationService.showMealPrompt(mealType);
      },
      exact: true,
      wakeup: true,
    );
    
    print('🔔 Snooze scheduled for ${snoozeTime.toString()}');
    return;
  }

  // Handle NO - just dismiss
  if (response.actionId == 'NO') {
    print('🔔 NO pressed for $mealType - dismissed');
    return;
  }

  // Handle YES - add meal
  if (response.actionId != 'YES') return;

  try {
    final box = await Hive.openBox<MealLog>('meals');
    final now = DateTime.now();
    
    final alreadyExists = box.values.any((meal) {
      return meal.time.year == now.year &&
            meal.time.month == now.month &&
            meal.time.day == now.day &&
            meal.type.toLowerCase() == mealType.toLowerCase();
    });

    if (alreadyExists) {
      print('$mealType already added for today - skipping duplicate');
      return;
    }

    await box.add(MealLog(type: mealType, time: now));
    print('$mealType added successfully');

    // Show success notification
    await _plugin.show(
      1,
      '✅ $mealType Added',
      '$mealType has been recorded successfully',
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'meal_channel',
          'Meal Reminders',
          channelDescription: 'Notifications for meal tracking',
          importance: Importance.low,
          priority: Priority.low,
        ),
      ),
    );
  } catch (e) {
    print('Error saving meal: $e');
  }

  NotificationBridge.notify(mealType);
}
}