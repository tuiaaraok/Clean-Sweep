import 'package:hive_flutter/hive_flutter.dart';
part 'stock_model.g.dart';

@HiveType(typeId: 2)
class StockModel {
  @HiveField(0)
  String name;
  @HiveField(1)
  String quantity;
  @HiveField(2)
  String quantityAndUnitOfMeasurement;
  StockModel({
    required this.name,
    required this.quantity,
    required this.quantityAndUnitOfMeasurement,
  });
}
