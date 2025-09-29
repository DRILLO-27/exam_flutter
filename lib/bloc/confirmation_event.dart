import 'package:equatable/equatable.dart';

abstract class ConfirmationEvent extends Equatable {
  const ConfirmationEvent();

  @override
  List<Object> get props => [];
}

class AddTaskEvent extends ConfirmationEvent {
  final String task;
  const AddTaskEvent(this.task);

  @override
  List<Object> get props => [task];
}

class DeleteTaskEvent extends ConfirmationEvent {
  final String task;
  const DeleteTaskEvent(this.task);

  @override
  List<Object> get props => [task];
}
