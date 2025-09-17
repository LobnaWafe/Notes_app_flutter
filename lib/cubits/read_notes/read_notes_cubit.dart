import 'package:bloc/bloc.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:meta/meta.dart';
import 'package:note_app/constants.dart';
import 'package:note_app/models/notes_model.dart';

part 'read_notes_state.dart';

class ReadNotesCubit extends Cubit<ReadNotesState> {
  ReadNotesCubit() : super(ReadNotesInitial());

 List<NotesModel>notesList=[];
 fetchAllNotes(){
  var notesOb = Hive.box<NotesModel>(kNotes);
    notesList= notesOb.values.toList();
    print("notesList.length :${notesList.length} ");

    emit(ReadNotesSuccess());
  }

  searchNotes(String search){
    var notesOb = Hive.box<NotesModel>(kNotes);
    List<NotesModel>_notesList=[];
    _notesList= notesOb.values.toList();
    notesList.clear();
    _notesList.forEach((i){
      if(i.subTitle.contains(search)||i.title.contains(search)){
        notesList.add(i);
      }
    });
    print("notesList.length :${notesList.length} ");

    emit(ReadNotesSuccess());
  }
}
