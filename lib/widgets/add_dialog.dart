import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/cubits/add_task/add_task_cubit.dart';
import 'package:note_app/cubits/read_task/read_task_cubit.dart';
import 'package:note_app/models/to_do_model.dart';

class AddDialog extends StatefulWidget {
  const AddDialog({super.key});

  @override
  State<AddDialog> createState() => _AddDialogState();
}

class _AddDialogState extends State<AddDialog> {
  final formKey = GlobalKey<FormState>();
  String? task;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Dialog(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 18),
          child: Form(
            key: formKey, // ربط الفورم بالمفتاح
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("Adding", style: TextStyle(fontSize: 20)),
                const SizedBox(height: 10),

                TextFormField(
                  onChanged: (value) {
                    task = value;
                    if (formKey.currentState != null) {
                      formKey.currentState!
                          .validate(); // يعيد الفاليديشن مع كل تغيير
                    }
                  },
                  cursorColor: Colors.white,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Task is required";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: "Enter Task",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Colors.white),
                    ),
                  ),
                ),

                const SizedBox(height: 10),
                Row(
                   mainAxisAlignment: MainAxisAlignment.center,
                   spacing: 70,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text(
                        "Cancel",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          // valid input
                          final ob = ToDoModel(task: task!, isDOne: false);
                          BlocProvider.of<AddTaskCubit>(context).addTask(ob);
                          BlocProvider.of<ReadTaskCubit>(context).fetchAllTasks();
                          Navigator.pop(context);
                        }
                      },
                      child: const Text(
                        "OK",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
