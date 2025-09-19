import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:meta/meta.dart';
import 'package:note_app/constants.dart';
import 'package:note_app/models/reminder_model.dart';

part 'read_reminders_state.dart';

class ReadRemindersCubit extends Cubit<ReadRemindersState> {
  ReadRemindersCubit() : super(ReadRemindersInitial()) {
    // كل دقيقة يعمل refresh
    Timer.periodic(const Duration(minutes: 1), (_) {
      fetchAllReminders();
    });
  }

  List<ReminderModel> remindersList = [];

  fetchAllReminders() {
    var taskBox = Hive.box<ReminderModel>(kReminders);
    List<ReminderModel> _remindersList = taskBox.values.toList();

    remindersList.clear();

    final now = DateTime.now();

    for (var reminder in _remindersList) {
      final reminderDateTime = DateTime(
        reminder.date.year,
        reminder.date.month,
        reminder.date.day,
        reminder.time.hour,
        reminder.time.minute,
      );

      // لو الوقت فات و reminder لسه on_off = true → امسحه
      if (reminder.on_off && reminderDateTime.isBefore(now)) {
        reminder.delete();
      }
    }

    // رجّع القائمة بعد الحذف
    _remindersList = taskBox.values.toList();
    remindersList = _remindersList.reversed.toList();

    emit(ReadRemindersSuccess());
  }
}
