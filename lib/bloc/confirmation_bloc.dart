import 'package:flutter_bloc/flutter_bloc.dart';
import 'confirmation_event.dart';
import 'confirmation_state.dart';

class ConfirmationBloc extends Bloc<ConfirmationEvent, ConfirmationState> {
  ConfirmationBloc() : super(const ConfirmationState()) {
    on<AddTaskEvent>((event, emit) {
      final updatedTasks = List<String>.from(state.tasks)..add(event.task);
      emit(state.copyWith(tasks: updatedTasks));
    });

    on<DeleteTaskEvent>((event, emit) {
      final updatedTasks = List<String>.from(state.tasks)..remove(event.task);
      emit(state.copyWith(tasks: updatedTasks));
    });
  }
}
