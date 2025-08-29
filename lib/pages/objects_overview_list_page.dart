import 'package:clean_sweep/hive/hive_boxes.dart';
import 'package:clean_sweep/hive/model/object_model/object_model.dart';
import 'package:clean_sweep/hive/model/task_model/task_model.dart';
import 'package:clean_sweep/pages/add_task_page.dart';
import 'package:clean_sweep/pages/new_object_page.dart';
import 'package:clean_sweep/pages/objects_overview_page.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../widgets/widget.dart';

class ObjectsOverviewListPage extends StatefulWidget {
  const ObjectsOverviewListPage({super.key});

  @override
  State<ObjectsOverviewListPage> createState() =>
      _ObjectsOverviewListPageState();
}

class _ObjectsOverviewListPageState extends State<ObjectsOverviewListPage> {
  @override
  void initState() {
    super.initState();
    searchConfig.controller.addListener(() => setState(() {}));
    _checkAndUpdateTaskStatuses();
  }

  void _checkAndUpdateTaskStatuses() {
    final box = Hive.box<ObjectModel>(HiveBoxes.objectModel);
    final now = DateTime.now();

    for (var i = 0; i < box.length; i++) {
      final object = box.getAt(i);
      if (object != null) {
        bool needsUpdate = false;
        final updatedTasks =
            object.taskModelList.map((task) {
              // If completion date has passed but task is still marked as completed
              if (task.dateCopleted.isBefore(now) && task.isCopleted) {
                needsUpdate = true;
                return TaskModel(
                  taskName: task.taskName,
                  premises: task.premises,
                  typeOfCleaning: task.typeOfCleaning,
                  scheduledCleaningTime: task.scheduledCleaningTime,
                  cleaningFrequency: task.cleaningFrequency,
                  dateCopleted: _calculateCompletionDate(
                    task.cleaningFrequency,
                  ),
                  isCopleted: false,
                );
              }
              return task;
            }).toList();

        if (needsUpdate) {
          box.putAt(
            i,
            ObjectModel(
              objectName: object.objectName,
              objectType: object.objectType,
              addressOfObject: object.addressOfObject,
              cleaningModelList: object.cleaningModelList,
              taskModelList: updatedTasks,
              consumptionModelList: object.consumptionModelList,
            ),
          );
        }
      }
    }
  }

  DateTime _calculateCompletionDate(String frequency) {
    final parts = frequency.split(' ');
    if (parts.length != 2) return DateTime.now();

    final value = int.tryParse(parts[0]) ?? 0;
    final unit = parts[1];

    final now = DateTime.now();

    switch (unit) {
      case "days":
        return now.add(Duration(days: value));
      case "months":
        return DateTime(now.year, now.month + value, now.day);
      case "years":
        return DateTime(now.year + value, now.month, now.day);
      default:
        return now;
    }
  }

  bool _allTasksCompletedAndValid(ObjectModel object) {
    final now = DateTime.now();

    if (object.taskModelList.isEmpty) return true;

    return object.taskModelList.every((task) {
      return task.isCopleted && task.dateCopleted.isAfter(now);
    });
  }

  FormFieldConfig searchConfig = FormFieldConfig(
    title: "",
    controller: TextEditingController(),
    hint: "Search",
    icon: Image.asset("assets/icons/search.png"),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: "Objects overview"),
      body: SizedBox(
        width: double.infinity,
        child: ValueListenableBuilder(
          valueListenable:
              Hive.box<ObjectModel>(HiveBoxes.objectModel).listenable(),
          builder: (context, Box<ObjectModel> box, _) {
            final filteredEntries =
                box.values
                    .where(
                      (element) => (element.objectName.toLowerCase() +
                              element.objectType.toLowerCase())
                          .contains(searchConfig.controller.text.toLowerCase()),
                    )
                    .toList();
            return SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 14.h),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    child: FormWidget.textFieldForm(searchConfig),
                  ),
                  ...filteredEntries.toList().asMap().entries.map((entry) {
                    final index = entry.key;
                    final value = entry.value;
                    final allTasksValid = _allTasksCompletedAndValid(value);

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder:
                                (BuildContext context) => ObjectsOverviewPage(
                                  indexKey: index,
                                  objectModel: value,
                                ),
                          ),
                        );
                      },
                      child: Container(
                        width: 340.w,
                        padding: EdgeInsets.symmetric(
                          horizontal: 14.w,
                          vertical: 10.h,
                        ),
                        margin: EdgeInsets.only(bottom: 10.h),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(16.r)),
                          color: Colors.white,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  Image.asset(
                                    allTasksValid
                                        ? "assets/clean.png"
                                        : "assets/cleaning_required.png",
                                  ),
                                  SizedBox(width: 11.w),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            value.objectType,
                                            style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 18.sp,
                                              color: Color(0xFF2181AB),
                                            ),
                                          ),
                                          SizedBox(width: 8.w),
                                          Text(
                                            value.objectName,
                                            style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 18.sp,
                                              color: Color(0xFF2181AB),
                                            ),
                                          ),
                                        ],
                                      ),

                                      Text(
                                        value.addressOfObject,
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w400,
                                          color: Color(0xFF2181AB),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                vertical: 10.h,
                                horizontal: 10.w,
                              ),
                              decoration: BoxDecoration(
                                color:
                                    allTasksValid
                                        ? Color(0xFF2181AB)
                                        : Color(0xFFFF4643),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(100.r),
                                ),
                              ),
                              child: Text(
                                allTasksValid ? "Clean" : "Cleaning required",
                                style: TextStyle(
                                  fontSize: 9.sp,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
