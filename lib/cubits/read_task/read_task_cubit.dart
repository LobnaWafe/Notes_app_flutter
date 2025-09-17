import 'package:bloc/bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:meta/meta.dart';
import 'package:note_app/constants.dart';
import 'package:note_app/models/to_do_model.dart';

part 'read_task_state.dart';

class ReadTaskCubit extends Cubit<ReadTaskState> {
  ReadTaskCubit() : super(ReadTaskInitial());

List<ToDoModel>tasksList=[];
List<ToDoModel>unDoneTasksList=[];

  fetchAllTasks(){

  var taskBox=Hive.box<ToDoModel>(kToDoLits);
  List<ToDoModel>_taskList=taskBox.values.toList();
  tasksList.clear();
  unDoneTasksList.clear();

  _taskList.forEach((i){
   if(i.isDOne==true){
    tasksList.add(i);
    
   }
  });

_taskList.forEach((i){
   if(i.isDOne==false){
    tasksList.add(i);
    unDoneTasksList.add(i);
   }
  });
 
  tasksList = tasksList.reversed.toList();
  print("tasksLength ${tasksList.length}");

  tasksList.forEach((i){
  print("task title :${i.task} , task check:${i.isDOne}");
  });

    emit(ReadTaskSuccess());
  }
 

}
