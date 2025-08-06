import 'package:flutter_bloc/flutter_bloc.dart';
import 'reminder_event.dart';
import 'reminder_state.dart';
import '../models/reminder.dart';

class ReminderBloc extends Bloc<ReminderEvent, ReminderState> {
  ReminderBloc() : super(ReminderState(reminders: [])) {
    on<AddReminder>(_onAddReminder);
    on<UpdateReminder>(_onUpdateReminder);
    on<DeleteReminder>(_onDeleteReminder);
  }

  void _onAddReminder(AddReminder event, Emitter<ReminderState> emit) {
    final updatedReminders = List<Reminder>.from(state.reminders)..add(event.reminder);
    emit(ReminderState(reminders: updatedReminders));
  }

  void _onUpdateReminder(UpdateReminder event, Emitter<ReminderState> emit) {
    final updatedReminders = state.reminders.map((r) {
      return r.id == event.reminder.id ? event.reminder : r;
    }).toList();
    emit(ReminderState(reminders: updatedReminders));
  }

  void _onDeleteReminder(DeleteReminder event, Emitter<ReminderState> emit) {
    final updatedReminders = state.reminders
        .where((reminder) => reminder.id != event.id)
        .toList();
    emit(ReminderState(reminders: updatedReminders));
  }
}
