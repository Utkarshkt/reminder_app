import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/reminder_bloc.dart';
import '../bloc/reminder_state.dart';
import '../bloc/reminder_event.dart'; // Make sure you import events
import '../models/reminder.dart';
import 'add_reminder_screen.dart';

class ReminderListScreen extends StatelessWidget {
  const ReminderListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.grey[900],
        title: const Text("Reminders", style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: BlocBuilder<ReminderBloc, ReminderState>(
        builder: (context, state) {
          if (state.reminders.isEmpty) {
            return const Center(
              child: Text("No reminders yet!",
                  style: TextStyle(color: Colors.white70)),
            );
          }

          return ListView.builder(
            itemCount: state.reminders.length,
            itemBuilder: (context, index) {
              final reminder = state.reminders[index];
              return _buildReminderCard(context, reminder);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.grey[900],
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddReminderScreen()),
          );
        },
        child: const Icon(Icons.add, color: Colors.blue),
      ),
    );
  }

  Widget _buildReminderCard(BuildContext context, Reminder reminder) {
    final dateTimeStr =
        "${reminder.dateTime.hour.toString().padLeft(2, '0')}:${reminder.dateTime.minute.toString().padLeft(2, '0')}";

    return Card(
      color: Colors.grey[850],
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        title: Text(
          reminder.title,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (reminder.description.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(reminder.description,
                    style: const TextStyle(color: Colors.white70)),
              ),
            const SizedBox(height: 6),
            Text(
              "$dateTimeStr • Priority: ${reminder.priority}",
              style: TextStyle(
                color: reminder.priority == "High"
                    ? Colors.red
                    : reminder.priority == "Medium"
                    ? Colors.orange
                    : Colors.green,
              ),
            ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.blue),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AddReminderScreen(reminder: reminder),
                  ),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                context.read<ReminderBloc>().add(DeleteReminder(reminder.id));
              },
            ),
          ],
        ),
      ),
    );
  }
}
