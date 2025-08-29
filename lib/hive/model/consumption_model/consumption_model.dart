import 'package:hive_flutter/hive_flutter.dart';
part 'consumption_model.g.dart';

@HiveType(typeId: 5)
class ConsumptionModel {
  @HiveField(0)
  String cleaningAgent;
  @HiveField(1)
  String amountOfFundsWrittenOff;
  ConsumptionModel({
    required this.cleaningAgent,
    required this.amountOfFundsWrittenOff,
  });
}
