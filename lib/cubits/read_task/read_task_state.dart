part of 'read_task_cubit.dart';

@immutable
sealed class ReadTaskState {}

final class ReadTaskInitial extends ReadTaskState {}
final class ReadTaskSuccess extends ReadTaskState {}
