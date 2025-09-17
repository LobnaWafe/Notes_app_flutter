import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/cubits/read_task/read_task_cubit.dart';
import 'package:note_app/models/to_do_model.dart';
import 'package:note_app/widgets/custom_edit_dialog.dart';

class ToDoListViewBuilder extends StatelessWidget {
  const ToDoListViewBuilder({super.key});
  
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReadTaskCubit, ReadTaskState>(
      builder: (context, state) {

         List<ToDoModel>tasksList=BlocProvider.of<ReadTaskCubit>(context).tasksList;

        return Container(
          decoration: BoxDecoration(
            color: const Color.fromARGB(179, 103, 102, 102),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(32),
              topRight: Radius.circular(32),
            ),
          ),
          child: ListView.builder(
            itemCount: tasksList.length,
            itemBuilder: (context, index) {
             
              return Padding(
                padding: const EdgeInsets.only(left: 13),
                child: ToDoItem(item: tasksList[index],),
              );
            },
          ),
        );
      },
    );
  }
}

class ToDoItem extends StatelessWidget {
  const ToDoItem({super.key, required this.item});

  final ToDoModel item;

  @override
  Widget build(BuildContext context) {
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
        await item.delete(); // امسح من Hive
        BlocProvider.of<ReadTaskCubit>(context).fetchAllTasks();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Task deleted")),
        );
      },

        child: CheckboxListTile(
       
          title: GestureDetector(
            onTap: () {
              showDialog(
                context: context,
                builder: (_) => CustomEditDialog(item: item),
              );
            },
            child: Text(
              item.task,
              style: TextStyle(
                color: Colors.white,
                decoration: item.isDOne ? TextDecoration.lineThrough : null,
              ),
            ),
          ),
          value: item.isDOne,
          onChanged: (value) async {
            if (value != null) {
              item.isDOne = value;
              await item.save();
              BlocProvider.of<ReadTaskCubit>(context).fetchAllTasks();
            }
          },
          activeColor: Colors.white,
          checkColor: Colors.black,
        )
    );
  }
}


