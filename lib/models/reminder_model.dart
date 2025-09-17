
import 'package:hive_flutter/adapters.dart';

part 'reminder_model.g.dart';
@HiveType(typeId: 2)
class ReminderModel extends HiveObject{
@HiveField(0)
 String lable;
 @HiveField(1)
 DateTime dateTime;
 @HiveField(2)
 bool isDone;
 @HiveField(3)
 bool on_off;

 ReminderModel({required this.lable,required this.dateTime,required this.isDone,required this.on_off});
}