import 'package:bloc/bloc.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:meta/meta.dart';
import 'package:note_app/constants.dart';
import 'package:note_app/models/reminder_model.dart';
//import 'package:note_app/noti_services.dart';
part 'add_reminder_state.dart';

class AddReminderCubit extends Cubit<AddReminderState> {
  AddReminderCubit() : super(AddReminderInitial());


 addReminder(ReminderModel reminnder) async {
    try {
      var reminderBox = Hive.box<ReminderModel>(kReminders);
    var key = await reminderBox.add(reminnder);
      
      emit(AddReminderSuccess());
      return key;

    } catch (e) {
      emit(AddReminderFauiler(e.toString()));
    }
  }

 


// Future<void> addReminder(ReminderModel reminder) async {
//   try {
//     var reminderBox = Hive.box<ReminderModel>(kReminders);
//     // عند استعمال .add() Hive بيرجع الـ key (عادة int)
//     final int key = await reminderBox.add(reminder);

//     // لو الـ reminder مفعل (on_off == true) نعمل جدولة
//     if (reminder.on_off) {
//       await NotiServices().scheduleNotification(
//         id: key,
//         title: reminder.lable,
//         body: 'Reminder',
//         scheduledDate: reminder.dateTime,
//         payload: key.toString(),
        
//       );
//       print("saved reminder key=$key");
      
//     }

//     emit(AddReminderSuccess());
//   } catch (e) {
//     emit(AddReminderFauiler(e.toString()));
//   }
// }

}



