import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/cubits/read_task/read_task_cubit.dart';
import 'package:note_app/widgets/add_dialog.dart';
import 'package:note_app/widgets/to_do_list_view_builder.dart';

class ToDoListView extends StatelessWidget {
  const ToDoListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        backgroundColor: const Color.fromARGB(255, 79, 102, 114),
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AddDialog();
            },
          );
        },
      ),

      body: ToDoBody(),
    );
  }
}

class ToDoBody extends StatefulWidget {
  const ToDoBody({super.key});

  @override
  State<ToDoBody> createState() => _ToDoBodyState();
}

class _ToDoBodyState extends State<ToDoBody> {
  @override
  void initState() {
    BlocProvider.of<ReadTaskCubit>(context).fetchAllTasks();
    print("done");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    int taskCount = BlocProvider.of<ReadTaskCubit>(context).unDoneTasksList.length;

    return BlocConsumer<ReadTaskCubit, ReadTaskState>(
      listener: (context, state) {
       if(state is ReadTaskSuccess ){
        taskCount = BlocProvider.of<ReadTaskCubit>(context).unDoneTasksList.length;
       }
      },
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.only(left: 20, top: 35),
              child: Text("Tasks", style: TextStyle(fontSize: 20)),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Text("$taskCount tasks"),
            ),
            SizedBox(height: 10),
            Expanded(child: ToDoListViewBuilder()),
          ],
        );
      },
    );
  }
}

// class ToDoItem extends StatelessWidget {
//   const ToDoItem({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Text("Task", style: TextStyle(color: Colors.black)),
//         SizedBox(width: 250),
//         Checkbox(value: false, onChanged: (value) {}),
//       ],
//     );
//   }
// }
