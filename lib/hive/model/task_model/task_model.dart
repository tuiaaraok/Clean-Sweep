import 'package:hive_flutter/hive_flutter.dart';
part 'task_model.g.dart';

@HiveType(typeId: 1)
class TaskModel {
  @HiveField(0)
  String taskName;
  @HiveField(1)
  String premises;
  @HiveField(2)
  String typeOfCleaning;
  @HiveField(3)
  String scheduledCleaningTime;
  @HiveField(4)
  String cleaningFrequency;
  @HiveField(5)
  DateTime dateCopleted;
  @HiveField(6)
  bool isCopleted;
  TaskModel({
    required this.taskName,
    required this.premises,
    required this.typeOfCleaning,
    required this.scheduledCleaningTime,
    required this.dateCopleted,
    required this.cleaningFrequency,
    required this.isCopleted,
  });
  TaskModel copyWith({
    String? taskName,
    String? premises,
    String? typeOfCleaning,
    String? scheduledCleaningTime,
    String? cleaningFrequency,
    DateTime? dateCopleted,
    bool? isCopleted,
  }) {
    return TaskModel(
      taskName: taskName ?? this.taskName,
      premises: premises ?? this.premises,
      typeOfCleaning: typeOfCleaning ?? this.typeOfCleaning,
      scheduledCleaningTime:
          scheduledCleaningTime ?? this.scheduledCleaningTime,
      cleaningFrequency: cleaningFrequency ?? this.cleaningFrequency,
      dateCopleted: dateCopleted ?? this.dateCopleted,
      isCopleted: isCopleted ?? this.isCopleted,
    );
  }
}
