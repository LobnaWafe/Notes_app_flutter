import 'dart:ui';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:meta/meta.dart';
import 'package:note_app/constants.dart';
import 'package:note_app/models/notes_model.dart';

part 'add_note_state.dart';

class AddNoteCubit extends Cubit<AddNoteState> {
  AddNoteCubit() : super(AddNoteFormChanged(title: '',content: ''));

 Color color=Color.fromRGBO(255, 193, 7, 1);

  void updatetitle(String title){
    final current = state;
    if(current is AddNoteFormChanged){
      emit(AddNoteFormChanged(title: title
      , content: current.content));
    }
  }

  void updatecontent(String content){
    final current = state;
    if(current is AddNoteFormChanged){
      emit(AddNoteFormChanged(title: current.title
      , content: content));
    }
  }

  addNote(NotesModel note)async{
    emit(AddNoteLoading());
    try{
      note.color=color.value;

    var notesBox=Hive.box<NotesModel>(kNotes);
   await notesBox.add(note);
    print("savedNote : $note");
    emit(AddNoteSuccess());
    emit(AddNoteFormChanged(title: '', content: ''));
    color=Color.fromRGBO(255, 193, 7, 1);

    }catch(e){
      emit(AddNoteFailure(e.toString()));

    }
  }
}
