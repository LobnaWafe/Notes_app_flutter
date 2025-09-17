import 'package:bloc/bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:meta/meta.dart';
import 'package:note_app/constants.dart';
import 'package:note_app/models/to_do_model.dart';

part 'add_task_state.dart';

class AddTaskCubit extends Cubit<AddTaskState> {
  AddTaskCubit() : super(AddTaskInitial());

  addTask(ToDoModel task)async{
    try{
   var taskBox=Hive.box<ToDoModel>(kToDoLits);
   await taskBox.add(task);
   emit(AddTaskSuccess());
    }catch(e){
     AddTaskFailuer(e.toString());
    }
  }

}
