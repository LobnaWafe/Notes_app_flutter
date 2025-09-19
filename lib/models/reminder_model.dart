
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';

part 'reminder_model.g.dart';
@HiveType(typeId: 2)
class ReminderModel extends HiveObject{
@HiveField(0)
 String lable;
 @HiveField(1)
 DateTime date;
@HiveField(2)
 TimeOfDay time;
 @HiveField(3)
 bool isDone;
 @HiveField(4)
 bool on_off;

 ReminderModel({required this.lable,required this.date,required this.time,required this.isDone,required this.on_off});
}