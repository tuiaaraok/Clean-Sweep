import 'package:clean_sweep/hive/hive_boxes.dart';
import 'package:clean_sweep/hive/model/object_model/object_model.dart';
import 'package:clean_sweep/hive/model/task_model/task_model.dart';
import 'package:clean_sweep/pages/add_consumption_page.dart';
import 'package:clean_sweep/pages/add_task_page.dart';
import 'package:clean_sweep/widgets/widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/hive_flutter.dart';

class ObjectsOverviewPage extends StatefulWidget {
  const ObjectsOverviewPage({
    super.key,
    required this.indexKey,
    required this.objectModel,
  });
  final ObjectModel objectModel;
  final int indexKey;

  @override
  State<ObjectsOverviewPage> createState() => _ObjectsOverviewPageState();
}

class _ObjectsOverviewPageState extends State<ObjectsOverviewPage> {
  late ObjectModel _objectModel;

  @override
  void initState() {
    super.initState();
    _objectModel = widget.objectModel;
    _checkAndUpdateTaskStatuses();
  }

  void _checkAndUpdateTaskStatuses() {
    final now = DateTime.now();
    bool needsUpdate = false;

    final updatedTasks =
        _objectModel.taskModelList.map((task) {
          if (task.dateCopleted.isBefore(now)) {
            if (task.isCopleted) {
              needsUpdate = true;
              return TaskModel(
                taskName: task.taskName,
                premises: task.premises,
                typeOfCleaning: task.typeOfCleaning,
                scheduledCleaningTime: task.scheduledCleaningTime,
                cleaningFrequency: task.cleaningFrequency,
                dateCopleted: _calculateCompletionDate(task.cleaningFrequency),
                isCopleted: false,
              );
            }
          }
          return task;
        }).toList();

    if (needsUpdate) {
      _updateObjectModel(updatedTasks);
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

  bool _allTasksCompletedAndValid() {
    final now = DateTime.now();
    if (_objectModel.taskModelList.isEmpty) return false;

    return _objectModel.taskModelList.every((task) {
      return task.isCopleted && task.dateCopleted.isAfter(now);
    });
  }

  void _toggleTaskCompletion(TaskModel task, int taskIndex) {
    final updatedTasks = List<TaskModel>.from(_objectModel.taskModelList);
    updatedTasks[taskIndex] = task.copyWith(isCopleted: !task.isCopleted);

    _updateObjectModel(updatedTasks);
  }

  void _updateObjectModel(List<TaskModel> updatedTasks) {
    final updatedObject = _objectModel.copyWith(taskModelList: updatedTasks);

    Hive.box<ObjectModel>(
      HiveBoxes.objectModel,
    ).put(widget.indexKey, updatedObject);

    setState(() {
      _objectModel = updatedObject;
    });
  }

  @override
  Widget build(BuildContext context) {
    final allTasksValid = _allTasksCompletedAndValid();

    return Scaffold(
      appBar: AppBarWidget(title: "Object Details"),
      body: SizedBox(
        width: double.infinity,
        child: ValueListenableBuilder(
          valueListenable:
              Hive.box<ObjectModel>(HiveBoxes.objectModel).listenable(),
          builder: (context, Box<ObjectModel> box, _) {
            final updatedObject = box.get(widget.indexKey);
            if (updatedObject != null) {
              _objectModel = updatedObject;
            }
            return SingleChildScrollView(
              child: Center(
                child: SizedBox(
                  width: 340.w,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 14.h),
                      Container(
                        width: 340.w,
                        padding: EdgeInsets.symmetric(
                          horizontal: 14.w,
                          vertical: 2.h,
                        ),
                        margin: EdgeInsets.only(bottom: 10.h),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(16.r)),
                          color: Colors.white,
                        ),
                        child: IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,

                            children: [
                              Expanded(
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Image.asset(
                                      allTasksValid
                                          ? "assets/clean.png"
                                          : "assets/cleaning_required.png",
                                    ),
                                    SizedBox(width: 11.w),
                                    Flexible(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Flexible(
                                            child: Row(
                                              children: [
                                                Flexible(
                                                  child: Text(
                                                    _objectModel.objectType,
                                                    style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 18.sp,
                                                      color: Color(0xFF2181AB),
                                                    ),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                SizedBox(width: 8.w),
                                                Flexible(
                                                  child: Text(
                                                    _objectModel.objectName,
                                                    style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 18.sp,
                                                      color: Color(0xFF2181AB),
                                                    ),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),

                                          Flexible(
                                            child: Text(
                                              "Address: ${_objectModel.addressOfObject}",
                                              maxLines: 2,
                                              style: TextStyle(
                                                fontSize: 16.sp,
                                                fontWeight: FontWeight.w400,
                                                color: Color(0xFF2181AB),
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Align(
                                alignment: Alignment.topRight,
                                child: Container(
                                  constraints: BoxConstraints(
                                    minWidth: 80.w, // Add minimum width
                                    maxHeight: 31.h,
                                  ),
                                  margin: EdgeInsets.only(top: 10.h),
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
                                  child: Center(
                                    child: Text(
                                      allTasksValid
                                          ? "Clean"
                                          : "Cleaning required",
                                      style: TextStyle(
                                        fontSize: 9.sp,
                                        color: Colors.white,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Text(
                        "Premises",
                        style: TextStyle(
                          fontSize: 18.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10.h),
                      ..._objectModel.cleaningModelList.map(
                        (elem) => Container(
                          width: 340.w,
                          margin: EdgeInsets.only(bottom: 10.h),
                          padding: EdgeInsets.symmetric(
                            horizontal: 14.w,
                            vertical: 10.h,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.all(
                              Radius.circular(16.r),
                            ),
                            border: Border.all(color: Color(0xFF2181AB)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                elem.premises,
                                style: TextStyle(
                                  color: Color(0xFF2181AB),
                                  fontSize: 18.sp,
                                ),
                              ),
                              Text(
                                elem.cleaningArea,
                                style: TextStyle(
                                  color: Color(0xFF2181AB),
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) => AddTaskPage(
                                    indexKey: widget.indexKey,
                                    objectModel: _objectModel,
                                  ),
                            ),
                          );
                        },
                        child: Container(
                          width: 337.w,
                          height: 37.h,
                          margin: EdgeInsets.symmetric(vertical: 18.h),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF4643),
                            borderRadius: BorderRadius.circular(100.r),
                          ),
                          child: Center(
                            child: Text(
                              "+ Add room for cleaning",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Tasks List
                      Text(
                        "Task list",
                        style: TextStyle(
                          fontSize: 18.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10.h),
                      if (_objectModel.taskModelList.isNotEmpty)
                        ..._objectModel.taskModelList.asMap().entries.map((
                          entry,
                        ) {
                          final index = entry.key;
                          final task = entry.value;
                          final isOverdue = task.dateCopleted.isBefore(
                            DateTime.now(),
                          );

                          return Container(
                            width: 340.w,
                            margin: EdgeInsets.only(bottom: 8.h),
                            padding: EdgeInsets.symmetric(
                              horizontal: 14.w,
                              vertical: 10.h,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12.r),
                              border:
                                  isOverdue
                                      ? Border.all(
                                        color: Colors.red[300]!,
                                        width: 1,
                                      )
                                      : null,
                            ),
                            child: Row(
                              children: [
                                GestureDetector(
                                  onTap:
                                      () => _toggleTaskCompletion(task, index),
                                  child: Container(
                                    width: 26.w,
                                    height: 26.h,
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Color(0xFF2181AB),
                                      ),
                                      color:
                                          task.isCopleted
                                              ? Color(0xFF2181AB)
                                              : Colors.white,
                                      borderRadius: BorderRadius.circular(6.r),
                                    ),
                                    child:
                                        task.isCopleted
                                            ? Icon(
                                              Icons.done,
                                              size: 18,
                                              color: Colors.white,
                                            )
                                            : null,
                                  ),
                                ),
                                SizedBox(width: 12.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        task.taskName,

                                        style: TextStyle(
                                          color: Color(0xFF2181AB),
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(height: 2.h),
                                      Text(
                                        task.scheduledCleaningTime,
                                        style: TextStyle(
                                          color: Color(0xFF2181AB),
                                          fontSize: 9.sp,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                      if (isOverdue && !task.isCopleted) ...[
                                        SizedBox(height: 2.h),
                                        Text(
                                          "Overdue",
                                          style: TextStyle(
                                            color: Colors.red,
                                            fontSize: 12.sp,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),

                      // Add Task Button
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) => AddTaskPage(
                                    indexKey: widget.indexKey,
                                    objectModel: _objectModel,
                                  ),
                            ),
                          );
                        },
                        child: Container(
                          width: 337.w,
                          height: 37.h,
                          margin: EdgeInsets.symmetric(vertical: 18.h),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF4643),
                            borderRadius: BorderRadius.circular(100.r),
                          ),
                          child: Center(
                            child: Text(
                              "+ Add Task",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Text(
                        "Cleaning supplies spent",
                        style: TextStyle(
                          fontSize: 18.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10.h),
                      ..._objectModel.consumptionModelList.map(
                        (elem) => Container(
                          width: 340.w,
                          margin: EdgeInsets.only(bottom: 10.h),
                          padding: EdgeInsets.symmetric(
                            horizontal: 14.w,
                            vertical: 10.h,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.all(
                              Radius.circular(16.r),
                            ),
                            border: Border.all(color: Color(0xFF2181AB)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                elem.cleaningAgent,
                                style: TextStyle(
                                  color: Color(0xFF2181AB),
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                elem.amountOfFundsWrittenOff,
                                style: TextStyle(
                                  color: Color(0xFF2181AB),
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) => AddConsumptionPage(
                                    indexKey: widget.indexKey,
                                    objectModel: _objectModel,
                                  ),
                            ),
                          );
                        },
                        child: Container(
                          width: 337.w,
                          height: 37.h,
                          margin: EdgeInsets.symmetric(vertical: 18.h),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF4643),
                            borderRadius: BorderRadius.circular(100.r),
                          ),
                          child: Center(
                            child: Text(
                              "+Add detergent consumption",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
