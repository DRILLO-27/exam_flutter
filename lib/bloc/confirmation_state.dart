import 'package:equatable/equatable.dart';

class ConfirmationState extends Equatable {
  final List<String> tasks;

  const ConfirmationState({this.tasks = const []});

  @override
  List<Object> get props => [tasks];

  ConfirmationState copyWith({List<String>? tasks}) {
    return ConfirmationState(tasks: tasks ?? this.tasks);
  }
}
