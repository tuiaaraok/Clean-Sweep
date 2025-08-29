import 'package:clean_sweep/hive/hive_boxes.dart';
import 'package:clean_sweep/hive/model/object_model/object_model.dart';
import 'package:clean_sweep/hive/model/room_cleaning_model/room_cleaning_model.dart';
import 'package:clean_sweep/hive/model/task_model/task_model.dart';
import 'package:clean_sweep/widgets/btn_widget.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../widgets/widget.dart';

class AddTaskPage extends StatefulWidget {
  AddTaskPage({super.key, required this.indexKey, required this.objectModel});
  ObjectModel objectModel;
  int indexKey;
  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  FormFieldConfig taskNameConfig = FormFieldConfig(
    title: "Task name",
    controller: TextEditingController(),
  );
  FormFieldConfig scheduledCleaningTimeConfig = FormFieldConfig(
    title: "Scheduled cleaning time",
    controller: TextEditingController(),
  );
  MenuElem<RoomCleaningModel> premisesElem = MenuElem(listElements: []);
  MenuElem<String> typeOfCleaningElem = MenuElem(listElements: []);
  FormFieldConfig typeOfCleaningConfig = FormFieldConfig(
    title: "Type of cleaning",
    controller: TextEditingController(),
  );
  FormFieldConfig premisesConfig = FormFieldConfig(
    title: "Premises",
    controller: TextEditingController(),
  );
  @override
  void initState() {
    super.initState();
    premisesElem.listElements = widget.objectModel.cleaningModelList;
    typeOfCleaningElem.listElements =
        Hive.box<TaskModel>(
          HiveBoxes.taskModel,
        ).values.map((toElement) => toElement.typeOfCleaning).toSet().toList();
  }

  bool get isValid {
    return typeOfCleaningConfig.controller.text.isNotEmpty &&
        taskNameConfig.controller.text.isNotEmpty &&
        premisesConfig.controller.text.isNotEmpty &&
        scheduledCleaningTimeConfig.controller.text.isNotEmpty &&
        premisesElem.selectedElem != null;
  }

  void onSaved() {
    if (!isValid) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please fill all fields')));
      return;
    }
    TaskModel taskModel = TaskModel(
      cleaningFrequency: premisesElem.selectedElem!.cleaningFrequency,
      taskName: taskNameConfig.controller.text,
      premises: premisesConfig.controller.text,
      typeOfCleaning: typeOfCleaningConfig.controller.text,
      scheduledCleaningTime: scheduledCleaningTimeConfig.controller.text,
      dateCopleted: calculateCompletionDate(
        premisesElem.selectedElem!.cleaningFrequency,
      ),
      isCopleted: false,
    );
    try {
      Hive.box<TaskModel>(HiveBoxes.taskModel).add(taskModel);
      Hive.box<ObjectModel>(HiveBoxes.objectModel).put(
        widget.indexKey,
        ObjectModel(
          objectName: widget.objectModel.objectName,
          objectType: widget.objectModel.objectType,
          addressOfObject: widget.objectModel.addressOfObject,
          cleaningModelList: widget.objectModel.cleaningModelList,
          taskModelList: [...widget.objectModel.taskModelList, taskModel],
          consumptionModelList: widget.objectModel.consumptionModelList,
        ),
      );
      Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error saving task: ${e.toString()}')),
        );
      }
    }
  }

  DateTime calculateCompletionDate(String frequency) {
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: "Add task"),
      body: CustomScrollView(
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate([
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FormWidget.textFieldForm(taskNameConfig),
                  DropMenuWidget(
                    menu: premisesElem,
                    config: premisesConfig,
                    itemToString: (p0) {
                      return p0.premises;
                    },
                  ),
                  DropMenuFormFieldWidget(
                    menu: typeOfCleaningElem,
                    config: typeOfCleaningConfig,
                  ),
                  FormWidget.textFieldForm(scheduledCleaningTimeConfig),
                ],
              ),
            ]),
          ),
          SliverFillRemaining(
            hasScrollBody: false,
            child: CreateBtnWidget(
              isValid: isValid,
              onTap: () {
                onSaved();
              },
            ),
          ),
        ],
      ),
    );
  }
}
