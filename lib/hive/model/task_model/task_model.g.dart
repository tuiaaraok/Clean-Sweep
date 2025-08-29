// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TaskModelAdapter extends TypeAdapter<TaskModel> {
  @override
  final int typeId = 1;

  @override
  TaskModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TaskModel(
      taskName: fields[0] as String,
      premises: fields[1] as String,
      typeOfCleaning: fields[2] as String,
      scheduledCleaningTime: fields[3] as String,
      dateCopleted: fields[5] as DateTime,
      cleaningFrequency: fields[4] as String,
      isCopleted: fields[6] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, TaskModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.taskName)
      ..writeByte(1)
      ..write(obj.premises)
      ..writeByte(2)
      ..write(obj.typeOfCleaning)
      ..writeByte(3)
      ..write(obj.scheduledCleaningTime)
      ..writeByte(4)
      ..write(obj.cleaningFrequency)
      ..writeByte(5)
      ..write(obj.dateCopleted)
      ..writeByte(6)
      ..write(obj.isCopleted);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TaskModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
