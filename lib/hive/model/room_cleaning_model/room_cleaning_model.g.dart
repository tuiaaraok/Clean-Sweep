// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_cleaning_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class RoomCleaningModelAdapter extends TypeAdapter<RoomCleaningModel> {
  @override
  final int typeId = 3;

  @override
  RoomCleaningModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return RoomCleaningModel(
      objectArea: fields[0] as String,
      premises: fields[1] as String,
      cleaningArea: fields[2] as String,
      cleaningFrequency: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, RoomCleaningModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.objectArea)
      ..writeByte(1)
      ..write(obj.premises)
      ..writeByte(2)
      ..write(obj.cleaningArea)
      ..writeByte(3)
      ..write(obj.cleaningFrequency);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RoomCleaningModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
