import 'package:bloc/bloc.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:meta/meta.dart';
import 'package:note_app/constants.dart';
import 'package:note_app/models/reminder_model.dart';

part 'read_reminders_state.dart';

class ReadRemindersCubit extends Cubit<ReadRemindersState> {
  ReadRemindersCubit() : super(ReadRemindersInitial());

  
List<ReminderModel>remindersList=[];


  fetchAllReminders(){

  var taskBox=Hive.box<ReminderModel>(kReminders);

  List<ReminderModel>_remindersList=taskBox.values.toList();

  remindersList.clear();
  

  _remindersList.forEach((i){
   if(i.isDone==true){
    remindersList.add(i);
    
   }
  });

_remindersList.forEach((i){
   if(i.isDone==false){
    remindersList.add(i);

   }
  });
 
  remindersList = remindersList.reversed.toList();
  print("remindersLength ${remindersList.length}");



    emit(ReadRemindersSuccess());
  }
 
}
