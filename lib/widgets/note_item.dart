import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:note_app/cubits/read_notes/read_notes_cubit.dart';
import 'package:note_app/models/notes_model.dart';
import 'package:note_app/views/edit_note_view.dart';


class NoteItem extends StatelessWidget {
  const NoteItem({super.key, required this.note});
  final NotesModel note;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
      Navigator.push(context, MaterialPageRoute(builder: (context){
        return EditNoteView(note: note,);
      })
      );
      },
      child: Container(
        padding: EdgeInsets.only(top: 12,bottom: 12,left: 16,right: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Color(note.color)
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            ListTile(
              contentPadding: EdgeInsets.all(0),
              title: Text(note.title,style: TextStyle(color: Colors.black,fontSize: 24),),
              subtitle: Padding(padding: EdgeInsets.only(top: 12),
                child: Text(note.subTitle
                ,style: TextStyle(color: Colors.black.withValues(alpha: 0.6),fontSize: 18),)),
              trailing: IconButton(
                onPressed: (){
                  note.delete();
                  BlocProvider.of<ReadNotesCubit>(context).fetchAllNotes();

                }, icon: Icon(FontAwesomeIcons.trash,color: Colors.black,size: 20,))
            ),
            Padding(
              padding: EdgeInsets.only(right: 12),
              child: Text(note.date,style: TextStyle(color: Colors.black.withValues(alpha: 0.6)),))
          ],
        ),
      ),
    );
  }
}