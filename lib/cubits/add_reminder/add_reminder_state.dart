part of 'add_reminder_cubit.dart';

@immutable
sealed class AddReminderState {}

final class AddReminderInitial extends AddReminderState {}
final class AddReminderSuccess extends AddReminderState {}
final class AddReminderFauiler extends AddReminderState {
  final String errMsg;

  AddReminderFauiler(this.errMsg);

}