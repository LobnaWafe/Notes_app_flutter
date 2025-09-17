import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/cubits/read_notes/read_notes_cubit.dart';
import 'package:note_app/widgets/add_note_form.dart';
import 'package:note_app/widgets/custom_app_bar.dart';
import 'package:note_app/widgets/notes_list_view.dart';

class NotesView extends StatelessWidget {
  const NotesView({super.key});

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
              return Padding(
                padding: EdgeInsets.only(top: 24, left: 16,right: 16,bottom: MediaQuery.of(context).viewInsets.bottom),
                child: SingleChildScrollView(child: AddNoteForm()),
              );
            },
          );
        },
      ),

      body: NotesBody(),
    );
  }
}

class NotesBody extends StatefulWidget {
  const NotesBody({super.key});

  @override
  State<NotesBody> createState() => _NotesBodyState();
}

class _NotesBodyState extends State<NotesBody> {
  @override
  void initState() {
    BlocProvider.of<ReadNotesCubit>(context).fetchAllNotes();
      Future.delayed(Duration(milliseconds: 100), () {
    FocusScope.of(context).unfocus();
  });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
          FocusScope.of(context).unfocus();
      },
      child: BlocBuilder<ReadNotesCubit, ReadNotesState>(
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.only(left: 13, right: 13, top: 35),
            child: Column(
              children: [
                CustomAppBar(name: "Notes", onChanged: (value) {
                  context.read<ReadNotesCubit>().searchNotes(value);
                }),
      
                Expanded(child: NotesListView()),
              ],
            ),
          );
        },
      ),
    );
  }
}
