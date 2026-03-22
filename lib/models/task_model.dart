class Task {
  final String id;
  final String title;
  final String type;
  final DateTime dateTime;
  final String? notes;
  final String priority;
  final int reminderMinutes;
  final String? repeatType;
  final bool isCompleted;
  final double? billAmount;

  Task({
    required this.id,
    required this.title,
    required this.type,
    required this.dateTime,
    this.notes,
    this.priority = 'medium',
    this.reminderMinutes = 30,
    this.repeatType = 'none',
    this.isCompleted = false,
    this.billAmount,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'type': type,
      'dateTime': dateTime.toIso8601String(),
      'notes': notes,
      'priority': priority,
      'reminderMinutes': reminderMinutes,
      'repeatType': repeatType,
      'isCompleted': isCompleted,
      'billAmount': billAmount,
    };
  }

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      title: json['title'],
      type: json['type'],
      dateTime: DateTime.parse(json['dateTime']),
      notes: json['notes'],
      priority: json['priority'] ?? 'medium',
      reminderMinutes: json['reminderMinutes'] ?? 30,
      repeatType: json['repeatType'] ?? 'none',
      isCompleted: json['isCompleted'] ?? false,
      billAmount: json['billAmount']?.toDouble(),
    );
  }

  Task copyWith({
    String? id,
    String? title,
    String? type,
    DateTime? dateTime,
    String? notes,
    String? priority,
    int? reminderMinutes,
    String? repeatType,
    bool? isCompleted,
    double? billAmount,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      type: type ?? this.type,
      dateTime: dateTime ?? this.dateTime,
      notes: notes ?? this.notes,
      priority: priority ?? this.priority,
      reminderMinutes: reminderMinutes ?? this.reminderMinutes,
      repeatType: repeatType ?? this.repeatType,
      isCompleted: isCompleted ?? this.isCompleted,
      billAmount: billAmount ?? this.billAmount,
    );
  }
}
