import 'package:hive_flutter/hive_flutter.dart';
part 'room_cleaning_model.g.dart';

@HiveType(typeId: 3)
class RoomCleaningModel {
  @HiveField(0)
  String objectArea;
  @HiveField(1)
  String premises;
  @HiveField(2)
  String cleaningArea;
  @HiveField(3)
  String cleaningFrequency;
  RoomCleaningModel({
    required this.objectArea,
    required this.premises,
    required this.cleaningArea,
    required this.cleaningFrequency,
  });
}
