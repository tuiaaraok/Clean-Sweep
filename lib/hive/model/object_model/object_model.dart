import 'package:clean_sweep/hive/model/consumption_model/consumption_model.dart';
import 'package:clean_sweep/hive/model/room_cleaning_model/room_cleaning_model.dart';
import 'package:clean_sweep/hive/model/task_model/task_model.dart';
import 'package:hive_flutter/hive_flutter.dart';
part 'object_model.g.dart';

@HiveType(typeId: 4)
class ObjectModel {
  @HiveField(0)
  String objectName;
  @HiveField(1)
  String objectType;
  @HiveField(2)
  String addressOfObject;
  @HiveField(3)
  List<RoomCleaningModel> cleaningModelList;
  @HiveField(4)
  List<TaskModel> taskModelList;
  @HiveField(5)
  List<ConsumptionModel> consumptionModelList;
  ObjectModel({
    required this.objectName,
    required this.objectType,
    required this.addressOfObject,
    required this.cleaningModelList,
    required this.taskModelList,
    required this.consumptionModelList,
  });

  ObjectModel copyWith({
    String? objectName,
    String? objectType,
    String? addressOfObject,
    List<RoomCleaningModel>? cleaningModelList,
    List<TaskModel>? taskModelList,
    List<ConsumptionModel>? consumptionModelList,
  }) {
    return ObjectModel(
      objectName: objectName ?? this.objectName,
      objectType: objectType ?? this.objectType,
      addressOfObject: addressOfObject ?? this.addressOfObject,
      cleaningModelList: cleaningModelList ?? this.cleaningModelList,
      taskModelList: taskModelList ?? this.taskModelList,
      consumptionModelList: consumptionModelList ?? this.consumptionModelList,
    );
  }
}
