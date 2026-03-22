/// Application Constants
class AppConstants {
  // App Info
  static const String appName = 'FlowTask';
  static const String appVersion = '1.0.0';

  // Task Types
  static const String taskTypeMeeting = 'meeting';
  static const String taskTypeBill = 'bill';
  static const String taskTypePersonal = 'personal';

  // Priority Levels
  static const String priorityLow = 'low';
  static const String priorityMedium = 'medium';
  static const String priorityHigh = 'high';

  // Repeat Types
  static const String repeatNone = 'none';
  static const String repeatDaily = 'daily';
  static const String repeatWeekly = 'weekly';
  static const String repeatMonthly = 'monthly';

  // Reminder Options
  static const List<String> reminderOptions = [
    '15 minutes',
    '30 minutes',
    '1 hour',
    '2 hours',
    '1 day',
  ];

  // Animation Durations
  static const Duration shortAnimationDuration = Duration(milliseconds: 400);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 600);
  static const Duration longAnimationDuration = Duration(milliseconds: 800);
}
