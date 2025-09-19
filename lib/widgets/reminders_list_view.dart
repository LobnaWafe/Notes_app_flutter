import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:note_app/cubits/read_reminders/read_reminders_cubit.dart';
import 'package:note_app/models/reminder_model.dart';
import 'package:note_app/noti_service.dart';


class RemindersListView extends StatelessWidget {
  const RemindersListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReadRemindersCubit, ReadRemindersState>(
      builder: (context, state) {
        final remindersList = BlocProvider.of<ReadRemindersCubit>(
          context,
        ).remindersList;
        return ListView.builder(
          itemCount: remindersList.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(left: 10, bottom: 15, right: 10),
              child: ReminderItem(item: remindersList[index], onTap: () {}),
            );
          },
        );
      },
    );
  }
}

class ReminderItem extends StatelessWidget {
  final VoidCallback onTap;
  final ReminderModel item;

  const ReminderItem({super.key, required this.onTap, required this.item});

  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat('dd/MM/yyyy').format(item.date);
   

    return Dismissible(
      key: ValueKey(item.key), // Hive بيديك مفتاح فريد للـ item
      direction: DismissDirection.endToStart,
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (direction) async {
        int? id;
        try {
          id = item.key as int?;
        } catch (_) {
          id = int.tryParse(item.key.toString());
        }

        if (id != null) {
          NotiService.cancleNotification(id);
        }

        await item.delete();
        BlocProvider.of<ReadRemindersCubit>(context).fetchAllReminders();

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Reminder deleted")));
      },

      child: Container(
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 90, 89, 89),
          borderRadius: BorderRadius.circular(16),
        ),
        child: ListTile(
          title: Text(item.lable, style: const TextStyle(color: Colors.white)),
          subtitle: Padding(
            padding: const EdgeInsets.only(left: 5, top: 2),
            child: Text(
              "${dateStr} • ${item.time.format(context)}",
              style: const TextStyle(color: Color.fromARGB(144, 232, 228, 228)),
            ),
          ),
          trailing: Switch(
            value: item.on_off,
            onChanged: (value) async {
              // الحصول على id الآمن (Hive key). قد يكون int أو غيره.
              int? id;
              try {
                id = item.key as int?;
              } catch (_) {
                id = int.tryParse(item.key.toString());
              }

              item.on_off = value;

              if (value) {
                // شغّال: جدول التنبيه אם التاريخ مستقبل
                if (id != null) {
                  // await NotiServices().scheduleNotification(
                  //   id: id,
                  //   title: item.lable,
                  //   body: 'Reminder',
                  //   scheduledDate: item.dateTime,
                  //   payload: id.toString(),
                  // );

                NotiService.showCustomScheduleNotification(id, item.lable, item.date, item.time);
                }
              } else {
                // طفى: الغي الإشعار و عيّن isDone = true
                if (id != null) {
                
                  NotiService.cancleNotification(id);

                }
               // item.isDone = true;
              }

              await item.save();
              BlocProvider.of<ReadRemindersCubit>(context).fetchAllReminders();
            },
            activeColor: Colors.green,
          ),
          onTap: onTap,
        ),
      ),
    );
  }
}
