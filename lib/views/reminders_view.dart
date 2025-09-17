import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/cubits/read_reminders/read_reminders_cubit.dart';
import 'package:note_app/widgets/reminder_form.dart';
import 'package:note_app/widgets/reminders_list_view.dart';

class RemindersView extends StatelessWidget {
  const RemindersView({super.key});

 @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        backgroundColor: const Color.fromARGB(255, 79, 102, 114),
        onPressed: () {
              showModalBottomSheet(
            isScrollControlled: true,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            context: context,
            builder: (context) {
              return ReminderForm();
            },
          );
        },
      ),
     
      body: RemindersBody()
    );
  }
}

class RemindersBody extends StatefulWidget {
  const RemindersBody({super.key});
 
  @override
  State<RemindersBody> createState() => _RemindersBodyState();
}

class _RemindersBodyState extends State<RemindersBody> {
  @override
  void initState() {
   BlocProvider.of<ReadRemindersCubit>(context).fetchAllReminders();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start,
      children: [
      Padding(
        padding: const EdgeInsets.only(top:35,left: 15),
        child: Text("Reminder",style: TextStyle(fontSize: 20,),),
      ),

Expanded(child: RemindersListView()),
    ],);
  }
}

// class RemiderBottomSheet extends StatefulWidget {
//   const RemiderBottomSheet({super.key});

//   @override
//   State<RemiderBottomSheet> createState() => _RemiderBottomSheetState();
// }

// class _RemiderBottomSheetState extends State<RemiderBottomSheet> {
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//          GestureDetector(
//           onTap: () => selectTime(),
//            child: Container(
//             child: Text("Time"),
//            ),
//          )
//       ],
//     );
//   }

//   Future<void>selectTime()async{
//  await showTimePicker(context: context, initialTime: TimeOfDay.now());
// }
// }

////
///


