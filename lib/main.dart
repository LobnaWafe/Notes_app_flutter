import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:note_app/constants.dart';
import 'package:note_app/cubits/add_note/add_note_cubit.dart';
import 'package:note_app/cubits/add_reminder/add_reminder_cubit.dart';
import 'package:note_app/cubits/add_task/add_task_cubit.dart';
import 'package:note_app/cubits/read_notes/read_notes_cubit.dart';
import 'package:note_app/cubits/read_reminders/read_reminders_cubit.dart';
import 'package:note_app/cubits/read_task/read_task_cubit.dart';
import 'package:note_app/models/notes_model.dart';
import 'package:note_app/models/reminder_model.dart';
import 'package:note_app/models/to_do_model.dart';
import 'package:note_app/noti_service.dart';
import 'package:note_app/sampleBlocObserver.dart';
import 'package:note_app/views/notes_view.dart';
import 'package:note_app/views/reminders_view.dart';
import 'package:note_app/views/to_do_list_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  //await NotiServices().initNotification();

  await NotiService.init(); //<--

  // Initialize Hive
  await Hive.initFlutter();
  Bloc.observer = SampleBlocObserver();

  // Register adapters & open boxes
  Hive.registerAdapter(NotesModelAdapter());
  await Hive.openBox<NotesModel>(kNotes);

  Hive.registerAdapter(ToDoModelAdapter());
  await Hive.openBox<ToDoModel>(kToDoLits);

  Hive.registerAdapter(TimeOfDayAdapter());
  Hive.registerAdapter(ReminderModelAdapter());
  await Hive.openBox<ReminderModel>(kReminders);

  // طلب صلاحيات الإشعارات والأجهزة الدقيقة
  //await requestPermissions(); // الدالة اللي عملناها قبل كده

  runApp(const HomePage());
}

// Future<void> requestPermissions() async {
//   // Notification permission (Android 13+)
//   if (await Permission.notification.isDenied) {
//     await Permission.notification.request();
//   }

//   // Exact Alarm permission (Android 12+)
//   if (await Permission.scheduleExactAlarm.isDenied) {
//     await Permission.scheduleExactAlarm.request();
//   }
// }

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Widget> viewsList = [NotesView(), ToDoListView(), RemindersView()];
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AddNoteCubit()),
        BlocProvider(create: (context) => ReadNotesCubit()),
        BlocProvider(create: (context) => AddTaskCubit()),
        BlocProvider(create: (context) => ReadTaskCubit()),
        BlocProvider(create: (context) => AddReminderCubit()),
        BlocProvider(create: (context) => ReadRemindersCubit()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(brightness: Brightness.dark),
        home: Scaffold(
          bottomNavigationBar: BottomNavigationBar(
            items: [
              BottomNavigationBarItem(icon: Icon(Icons.note), label: "Notes"),
              BottomNavigationBarItem(
                icon: Icon(Icons.list),
                label: "To Do List",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.alarm),
                label: "Reminders",
              ),
            ],
            selectedItemColor: Colors.blueGrey,
            unselectedItemColor: Colors.white,
            currentIndex: currentIndex,
            onTap: (index) {
              setState(() {
                currentIndex = index;
              });
            },
          ),
          body: viewsList.elementAt(currentIndex),
        ),
      ),
    );
  }
}
