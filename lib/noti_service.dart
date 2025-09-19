import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;


class NotiService {
  static FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static onTap(NotificationResponse notificationResponse) {}

  static Future init() async {
    InitializationSettings settings = InitializationSettings(
      android: AndroidInitializationSettings("@mipmap/ic_launcher"),
    );

    flutterLocalNotificationsPlugin.initialize(
      settings,
      onDidReceiveNotificationResponse: onTap,
      onDidReceiveBackgroundNotificationResponse: onTap,
    );

    // طلب صلاحية على أندرويد 13+
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
  }

  //basic
  static showBasicNotification() async {
    NotificationDetails details = NotificationDetails(
      android: AndroidNotificationDetails(
        "id 1",
        "basic notification",
        importance: Importance.max,
        priority: Priority.high,
      ),
    );
    flutterLocalNotificationsPlugin.show(
      0,
      "basic notification",
      "body",
      details,
    );
  }

  //repeated
  static showRepeatedNotification() async {
    NotificationDetails details = NotificationDetails(
      android: AndroidNotificationDetails(
        "id 2",
        "repeated notification",
        importance: Importance.max,
        priority: Priority.high,
      ),
    );
    flutterLocalNotificationsPlugin.periodicallyShow(
      1,
      "repeated notification",
      "body",
      RepeatInterval.everyMinute,
      details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

 //Schedule
  static showScheduleNotification() async {
    NotificationDetails details = NotificationDetails(
      android: AndroidNotificationDetails(
        "id 3",
        "Schedule notification",
        importance: Importance.max,
        priority: Priority.high,
      ),
    );
    tz.initializeTimeZones();
    log("before: ${tz.local.name}");

    final String currentTimeZone = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(currentTimeZone));

    log("after: ${tz.local.name}");
    log("${tz.TZDateTime.now(tz.local).hour}");

   await flutterLocalNotificationsPlugin.zonedSchedule(
      2,
      "schedule notification",
      "body",
      tz.TZDateTime(
        tz.local,
       2025,
       9,
       19,
       17,
       50
      ),
      details,
      androidScheduleMode: AndroidScheduleMode.exact,
    );
  }


  ////Custom Schedule
  static showCustomScheduleNotification(int id,String lable,DateTime date,TimeOfDay time) async {
    NotificationDetails details = NotificationDetails(
      android: AndroidNotificationDetails(
        "id 4",
        "Reminder",
        importance: Importance.max,
        priority: Priority.high,
      ),
    );
    tz.initializeTimeZones();
    log("before: ${tz.local.name}");

    final String currentTimeZone = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(currentTimeZone));

    log("after: ${tz.local.name}");
    log("${tz.TZDateTime.now(tz.local).hour}");

   await flutterLocalNotificationsPlugin.zonedSchedule(
      id,
      "Reminder",
      lable,
      tz.TZDateTime(
        tz.local,
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute   
      ),
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );

    log("date.year ${date.year},"
    "date.month ${date.month},"
    "date.day ${date.day},"
    "time.hour ${time.hour},"
    "time.minute ${time.minute}");
  }



  //cancle notification
  static void cancleNotification(id) async {
    await flutterLocalNotificationsPlugin.cancel(id);
  }
}
