// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'consumption_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ConsumptionModelAdapter extends TypeAdapter<ConsumptionModel> {
  @override
  final int typeId = 5;

  @override
  ConsumptionModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ConsumptionModel(
      cleaningAgent: fields[0] as String,
      amountOfFundsWrittenOff: fields[1] as String,
    );
  }

  @override
  void write(BinaryWriter writer, ConsumptionModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.cleaningAgent)
      ..writeByte(1)
      ..write(obj.amountOfFundsWrittenOff);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ConsumptionModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
