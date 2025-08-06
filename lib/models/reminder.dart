class Reminder {
  final String title;
  final DateTime dateTime;
  final bool isDone;

  Reminder({
    required this.title,
    required this.dateTime,
    this.isDone = false,
  });

  Reminder copyWith({String? title, DateTime? dateTime, bool? isDone}) {
    return Reminder(
      title: title ?? this.title,
      dateTime: dateTime ?? this.dateTime,
      isDone: isDone ?? this.isDone,
    );
  }
}