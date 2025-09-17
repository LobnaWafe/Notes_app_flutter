// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:note_app/models/reminder_model.dart';
// import 'package:timezone/data/latest_all.dart' as tz;
// import 'package:timezone/timezone.dart' as tz;

// class NotificationService {
//   static final _notifications = FlutterLocalNotificationsPlugin();

//   static Future<void> init() async {
//     tz.initializeTimeZones();

//     const android = AndroidInitializationSettings('@mipmap/ic_launcher');
//     const settings = InitializationSettings(android: android);
//     await _notifications.initialize(settings);
//   }

//   static Future<void> scheduleNotification(ReminderModel reminder) async {
//     final androidDetails = AndroidNotificationDetails(
//       'reminder_channel',
//       'Reminders',
//       channelDescription: 'Reminder notifications',
//       importance: Importance.max,
//       priority: Priority.high,
//     );

//     final details = NotificationDetails(android: androidDetails);

//     await _notifications.zonedSchedule(
//       reminder.key as int,
//       reminder.lable,
//       'Reminder: ${reminder.lable}',
//       tz.TZDateTime.from(reminder.dateTime, tz.local),
//       details,
//       androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
//       uiLocalNotificationDateInterpretation:
//           UILocalNotificationDateInterpretation.absoluteTime,
//       matchDateTimeComponents: DateTimeComponents.dateAndTime,
//     );
//   }

//   static Future<void> cancelNotification(int id) async {
//     await _notifications.cancel(id);
//   }
// }


import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:note_app/models/reminder_model.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  /// Initialize notifications
  static Future<void> init() async {
    // تهيئة timezone
    tz.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Africa/Cairo')); // مثال لمصر

    // إعدادات Android
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidSettings);

    // تهيئة مع callback عند الضغط على الإشعار
    await _notifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) async {
        final id = response.id;
        if (id != null) {
          // تحديث reminder عند الضغط
          final box = Hive.box<ReminderModel>('reminders');
          final reminder = box.get(id);
          if (reminder != null) {
            reminder.isDone = true;
            reminder.on_off = false;
            await reminder.save();
          }
        }
      },
    );

    // إنشاء قناة (لو مش موجودة)
    const channel = AndroidNotificationChannel(
      'reminder_channel',
      'Reminders',
      description: 'Reminder notifications',
      importance: Importance.max,
    );

    await _notifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  /// Schedule a notification
  static Future<void> scheduleNotification(ReminderModel reminder) async {
    if (reminder.key == null) return;

    final androidDetails = AndroidNotificationDetails(
      'reminder_channel',
      'Reminders',
      channelDescription: 'Reminder notifications',
      importance: Importance.max,
      priority: Priority.high,
    );

    final details = NotificationDetails(android: androidDetails);

    await _notifications.zonedSchedule(
      reminder.key as int, // المفتاح من Hive
      reminder.lable,
      'Reminder: ${reminder.lable}',
      tz.TZDateTime.from(reminder.dateTime, tz.local),
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.dateAndTime,
    );
  }

  /// Cancel a notification
  static Future<void> cancelNotification(int id) async {
    await _notifications.cancel(id);
  }
}

