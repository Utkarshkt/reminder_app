import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/reminder_bloc.dart';
import '../bloc/reminder_event.dart';
import '../models/reminder.dart';

class AddReminderScreen extends StatefulWidget {
  final Reminder? reminder; //

  const AddReminderScreen({super.key, this.reminder});

  @override
  State<AddReminderScreen> createState() => _AddReminderScreenState();
}

class _AddReminderScreenState extends State<AddReminderScreen> {
  DateTime selectedDateTime = DateTime.now();
  int priorityIndex = 0;
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  final priorities = ['Low', 'Medium', 'High'];

  void _saveReminder() {
    final newReminder = Reminder(
      id: widget.reminder?.id ?? UniqueKey().toString(), // 🆔 Preserve or create ID
      title: titleController.text,
      description: descriptionController.text,
      dateTime: selectedDateTime,
      priority: ['Low', 'Medium', 'High'][priorityIndex],
    );

    if (widget.reminder != null) {
      // ✏️ Editing existing reminder
      context.read<ReminderBloc>().add(UpdateReminder(newReminder));
    } else {
      // ➕ Adding new reminder
      context.read<ReminderBloc>().add(AddReminder(newReminder));
    }

    Navigator.pop(context);
  }



  Widget _buildPrioritySelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(priorities.length, (index) {
        final isSelected = index == priorityIndex;
        return GestureDetector(
          onTap: () => setState(() => priorityIndex = index),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 10),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(
                color: isSelected ? Colors.green : Colors.grey,
              ),
              borderRadius: BorderRadius.circular(10),
              color: isSelected ? Colors.green.withOpacity(0.2) : Colors.transparent,
            ),
            child: Text(
              priorities[index],
              style: TextStyle(
                color: isSelected ? Colors.green : Colors.grey,
                fontSize: 16,
              ),
            ),
          ),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dateStr =
        "${selectedDateTime.day.toString().padLeft(2, '0')} ${_monthName(selectedDateTime.month)} ${selectedDateTime.year}";
    final duration = selectedDateTime.difference(DateTime.now());
    final durationStr =
        "Reminder in ${duration.inHours} hour and ${duration.inMinutes % 60} min";

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // AppBar
            Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: const Icon(Icons.close, color: Colors.white),
                  ),
                  Column(
                    children: [
                      const Text('Add Reminder',
                          style: TextStyle(color: Colors.white, fontSize: 18)),
                      Text(durationStr,
                          style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                  GestureDetector(
                    onTap: _saveReminder,
                    child: const Icon(Icons.check, color: Colors.white),
                  ),
                ],
              ),
            ),

            // Time and Date Picker
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    onPressed: () async {
                      final pickedDate = await showDatePicker(
                        context: context,
                        initialDate: selectedDateTime,
                        firstDate: DateTime.now(),
                        lastDate: DateTime(2100),
                        builder: (context, child) {
                          return Theme(data: ThemeData.dark(), child: child!);
                        },
                      );
                      if (pickedDate != null) {
                        setState(() {
                          selectedDateTime = DateTime(
                            pickedDate.year,
                            pickedDate.month,
                            pickedDate.day,
                            selectedDateTime.hour,
                            selectedDateTime.minute,
                          );
                        });
                      }
                    },
                    child: const Text("Select Date"),
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      final pickedTime = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.fromDateTime(selectedDateTime),
                        builder: (context, child) {
                          return Theme(data: ThemeData.dark(), child: child!);
                        },
                      );
                      if (pickedTime != null) {
                        setState(() {
                          selectedDateTime = DateTime(
                            selectedDateTime.year,
                            selectedDateTime.month,
                            selectedDateTime.day,
                            pickedTime.hour,
                            pickedTime.minute,
                          );
                        });
                      }
                    },
                    child: const Text("Select Time"),
                  ),
                ],
              ),
            ),

            // Priority Selector
            _buildPrioritySelector(),

            // Task Title Input
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                controller: titleController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Enter Task",
                  hintStyle: const TextStyle(color: Colors.grey),
                  filled: true,
                  fillColor: Colors.grey[900],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            // Task Description Input
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: TextField(
                controller: descriptionController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Enter Description",
                  hintStyle: const TextStyle(color: Colors.grey),
                  filled: true,
                  fillColor: Colors.grey[900],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                maxLines: 3,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _monthName(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return months[month - 1];
  }
}
