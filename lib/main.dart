import 'package:clean_sweep/hive/hive_boxes.dart';
import 'package:clean_sweep/hive/model/consumption_model/consumption_model.dart';
import 'package:clean_sweep/hive/model/object_model/object_model.dart';
import 'package:clean_sweep/hive/model/room_cleaning_model/room_cleaning_model.dart';
import 'package:clean_sweep/hive/model/stock_model/stock_model.dart';
import 'package:clean_sweep/hive/model/task_model/task_model.dart';
import 'package:clean_sweep/pages/add_task_page.dart';
import 'package:clean_sweep/pages/inventory_management_page.dart';
import 'package:clean_sweep/pages/menu_page.dart';
import 'package:clean_sweep/pages/new_object_page.dart';
import 'package:clean_sweep/pages/objects_overview_list_page.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'them/them.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(ConsumptionModelAdapter());
  Hive.registerAdapter(ObjectModelAdapter());
  Hive.registerAdapter(RoomCleaningModelAdapter());
  Hive.registerAdapter(StockModelAdapter());
  Hive.registerAdapter(TaskModelAdapter());
  await Hive.openBox("privacyLink");
  await Hive.openBox<ConsumptionModel>(HiveBoxes.consumptionModel);
  await Hive.openBox<ObjectModel>(HiveBoxes.objectModel);
  await Hive.openBox<RoomCleaningModel>(HiveBoxes.roomCleaningModel);
  await Hive.openBox<StockModel>(HiveBoxes.stockModel);
  await Hive.openBox<TaskModel>(HiveBoxes.taskModel);
  runApp(const MyApp(link: ""));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.link});
  final String link;

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(402, 874),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light().materialTheme,
        home: MenuPage(),
      ),
    );
  }
}
