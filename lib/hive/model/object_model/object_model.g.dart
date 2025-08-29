// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'object_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ObjectModelAdapter extends TypeAdapter<ObjectModel> {
  @override
  final int typeId = 4;

  @override
  ObjectModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ObjectModel(
      objectName: fields[0] as String,
      objectType: fields[1] as String,
      addressOfObject: fields[2] as String,
      cleaningModelList: (fields[3] as List).cast<RoomCleaningModel>(),
      taskModelList: (fields[4] as List).cast<TaskModel>(),
      consumptionModelList: (fields[5] as List).cast<ConsumptionModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, ObjectModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.objectName)
      ..writeByte(1)
      ..write(obj.objectType)
      ..writeByte(2)
      ..write(obj.addressOfObject)
      ..writeByte(3)
      ..write(obj.cleaningModelList)
      ..writeByte(4)
      ..write(obj.taskModelList)
      ..writeByte(5)
      ..write(obj.consumptionModelList);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ObjectModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
