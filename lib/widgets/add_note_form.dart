import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:note_app/cubits/add_note/add_note_cubit.dart';
import 'package:note_app/cubits/read_notes/read_notes_cubit.dart';
import 'package:note_app/models/notes_model.dart';
import 'package:note_app/widgets/colors_list_view.dart';
import 'package:note_app/widgets/custom_buttom.dart';
import 'package:note_app/widgets/custom_text_field.dart';

class AddNoteForm extends StatefulWidget {
  const AddNoteForm({super.key});

  @override
  State<AddNoteForm> createState() => _AddNoteFormState();
}

class _AddNoteFormState extends State<AddNoteForm> {
  String title = '', subTitle = '';
  
  bool get isButtonEnabled => title.isNotEmpty || subTitle.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AddNoteCubit, AddNoteState>(
      listener: (context, state) {
        if(state is AddNoteSuccess){
         
          Navigator.pop(context);
        }
      },
      builder: (context, state) {
        if(state is AddNoteFormChanged){
                return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomTextField(hint: "title", maxLines: 1, onChanged: (value) {
              title = value;
              // print("t title:$title");
              context.read<AddNoteCubit>().updatetitle(value);
              
            }),
            SizedBox(height: 15),
            CustomTextField(hint: "content", maxLines: 2,onChanged: (value){
              subTitle = value;
               context.read<AddNoteCubit>().updatecontent(value);

            },),
            SizedBox(height: 32),
            ColorsListView(),
            SizedBox(height: 32),
            CustomButton(isEnabled:state.isButtonEnabled,
              onTap: () {
                 var currentDate=DateTime.now();
                    var formatedCurrentDate=DateFormat.yMd().format(currentDate);

                NotesModel note=NotesModel(title: state.title, subTitle: state.content, date: formatedCurrentDate, color: Colors.amber.value);
                context.read<AddNoteCubit>().addNote(note);
                BlocProvider.of<ReadNotesCubit>(context).fetchAllNotes();

            },),
            SizedBox(height: 16),
          ],
        );
        
        }else{
           return const Center(child: CircularProgressIndicator());
        }
  },
    );
  }
}
