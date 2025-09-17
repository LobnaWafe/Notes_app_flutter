part of 'read_reminders_cubit.dart';

@immutable
sealed class ReadRemindersState {}

final class ReadRemindersInitial extends ReadRemindersState {}

final class ReadRemindersSuccess extends ReadRemindersState {}