
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:note_app/models/reminder_model.dart';
import 'package:note_app/constants.dart';

class NotiServices {
  NotiServices._internal();
  static final NotiServices _instance = NotiServices._internal();
  factory NotiServices() => _instance;

  final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();
  bool _isInitialized = false;
  bool get isInitialized => _isInitialized;

 Future<void> initNotification() async {
  if (_isInitialized) return;

  // 1. تهيئة الـ timezones
  try {
    tz.initializeTimeZones();
    final String currentTimeZone = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(currentTimeZone));
    print("Timezone initialized -> $currentTimeZone");
  } catch (e) {
    print("Failed to initialize timezones: $e");
  }

  // 2. إعدادات Android
  const AndroidInitializationSettings androidInit =
      AndroidInitializationSettings('@mipmap/ic_launcher');

  const InitializationSettings initSettings = InitializationSettings(
    android: androidInit,
  );

  // 3. تهيئة الـ plugin + callback عند الضغط على الإشعار
  await _plugin.initialize(
    initSettings,
    onDidReceiveNotificationResponse: (NotificationResponse response) async {
      final payload = response.payload;
      if (payload != null) {
        final int? id = int.tryParse(payload);
        if (id != null) {
          try {
            final box = Hive.box<ReminderModel>(kReminders);
            final item = box.get(id);
            if (item != null) {
              item.on_off = false;
              item.isDone = true;
              await item.save();
              print("Reminder $id updated after notification tap");
            }
          } catch (e) {
            print('Error handling notification tap: $e');
          }
        }
      }
    },
  );

  // 4. علامة initialized
  _isInitialized = true;
  print("NotiServices initialized. isInitialized=$_isInitialized");
}


  NotificationDetails notificationDetails() {
    return const NotificationDetails(
      android: AndroidNotificationDetails(
        'daily_channel_id',
        'Daily Notifications',
        channelDescription: 'Daily Notification Channel',
        importance: Importance.max,
        priority: Priority.high,
      ),
    );
  }

  Future<void> showNotification({
    int id = 0,
    String? title,
    String? body,
    String? payload,
  }) async {
    if (!_isInitialized) await initNotification();
    await _plugin.show(id, title, body, notificationDetails(), payload: payload);
  }

  /// Schedule a one-shot notification at a specific DateTime (local)
Future<void> scheduleNotification({
  required int id,
  required String title,
  required String body,
  required DateTime scheduledDate,
  String? payload,
}) async {
  print(">>> scheduleNotification called (id=$id)");
  print("DateTime.now() = ${DateTime.now()}");
  print("requested scheduledDate = $scheduledDate (local DateTime)");
  print("difference (scheduledDate - now) = ${scheduledDate.difference(DateTime.now())}");

  // نجيب الـ timezone الحالي من الجهاز
  final String currentTimeZone = await FlutterTimezone.getLocalTimezone();
  final tz.Location location = tz.getLocation(currentTimeZone);

  // نحول التاريخ لـ TZDateTime
  final tz.TZDateTime scheduledTZ = tz.TZDateTime.from(scheduledDate, location);

  print("tz.now = ${tz.TZDateTime.now(location)}");
  print("scheduledTZ ($currentTimeZone) = $scheduledTZ");
  print("scheduledTZ difference = ${scheduledTZ.difference(tz.TZDateTime.now(location))}");

  try {
    const androidDetails = AndroidNotificationDetails(
      'scheduled_channel_id',
      'Scheduled Notifications',
      channelDescription: 'Notifications scheduled to appear later',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
    );

    const notificationDetails = NotificationDetails(android: androidDetails);

    await _plugin.zonedSchedule(
      id,
      title,
      body,
      scheduledTZ,
      notificationDetails,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: null,
      payload: payload,
    );

    print("✅ zonedSchedule succeeded for id=$id");
  } catch (e, s) {
    print("❌ zonedSchedule failed: $e");
    print("STACKTRACE: $s");
  }
}

//

Future<void> showInstantNotification({
  required int id,
  required String title,
  required String body,
}) async {
  const androidDetails = AndroidNotificationDetails(
    'instant_channel',
    'Instant Notifications',
    channelDescription: 'Channel for instant notifications',
    importance: Importance.max,
    priority: Priority.high,
  );

  const notificationDetails = NotificationDetails(android: androidDetails);

  await _plugin.show(id, title, body, notificationDetails);
}




//
  Future<void> cancelNotification(int id) async {
    await _plugin.cancel(id);
    print('canceled notification id=$id');
  }

  Future<void> cancelAllNotifications() async {
    await _plugin.cancelAll();
    print('canceled all notifications');
  }
}
