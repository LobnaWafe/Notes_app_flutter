
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/cubits/read_task/read_task_cubit.dart';
import 'package:note_app/models/to_do_model.dart';

class CustomEditDialog extends StatefulWidget {
   CustomEditDialog({super.key, required this.item});
  
  final ToDoModel item;
 

  @override
  State<CustomEditDialog> createState() => _CustomEditDialogState();
}

class _CustomEditDialogState extends State<CustomEditDialog> {
  final formKey = GlobalKey<FormState>();

  String?task;
  late TextEditingController _controller ;

@override
  void initState() {
    _controller=TextEditingController(text: widget.item.task);
    super.initState();
  }

    @override
  void dispose() {
    _controller.dispose(); // مهم نعمل dispose للـ controller
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 18),
          child: Form(
            key: formKey, // ربط الفورم بالمفتاح
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                 Text("Edit Task", style: TextStyle(fontSize: 20)),
                const SizedBox(height: 10),
    
                TextFormField(
                  controller: _controller,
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
                  spacing:70,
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
                      onPressed: () async{
                          if (formKey.currentState!.validate()) {
                        // عدل الـ item نفسه
                        widget.item.task = _controller.text;
                        await widget.item.save(); // خزن التعديل في Hive

                        // حدث الـ Cubit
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
      );
  }
}