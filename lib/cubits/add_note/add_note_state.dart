part of 'add_note_cubit.dart';

@immutable
sealed class AddNoteState {}

final class AddNoteInitial extends AddNoteState {}
final class AddNoteLoading extends AddNoteState {}
final class AddNoteSuccess extends AddNoteState {}

final class UpdateButton extends AddNoteState {}

class AddNoteFailure extends AddNoteState{
  final String errorMsg;
  AddNoteFailure(this.errorMsg);
}

class AddNoteFormChanged extends AddNoteState {
  final String title;
  final String content;
  final bool isButtonEnabled;

  AddNoteFormChanged({
    required this.title,
    required this.content,
  }) : isButtonEnabled = title.isNotEmpty || content.isNotEmpty;
}