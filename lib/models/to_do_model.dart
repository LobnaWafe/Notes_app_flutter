
import 'package:hive_flutter/adapters.dart';
import 'package:hive/hive.dart';

part 'to_do_model.g.dart';

@HiveType(typeId: 1)
class ToDoModel extends HiveObject{
  @HiveField(0)
  String task;
  @HiveField(1)
  bool isDOne;

  ToDoModel({required this.task,required this.isDOne});
}