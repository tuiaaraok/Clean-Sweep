import 'package:clean_sweep/hive/hive_boxes.dart';
import 'package:clean_sweep/hive/model/object_model/object_model.dart';
import 'package:clean_sweep/hive/model/room_cleaning_model/room_cleaning_model.dart';
import 'package:clean_sweep/widgets/btn_widget.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../widgets/widget.dart';

class AddRoomCleaningPage extends StatefulWidget {
  AddRoomCleaningPage({
    super.key,
    required this.indexKey,
    required this.objectModel,
  });
  ObjectModel objectModel;
  int indexKey;
  @override
  State<AddRoomCleaningPage> createState() => _AddRoomCleaningPageState();
}

class _AddRoomCleaningPageState extends State<AddRoomCleaningPage> {
  FormFieldConfig objectArea = FormFieldConfig(
    title: "Object area",
    controller: TextEditingController(),
    icon: Text(
      "m²",
      style: TextStyle(
        color: Colors.white,
        fontSize: 18.sp,
        fontWeight: FontWeight.w500,
      ),
    ),
  );
  FormFieldConfig cleaningFrequency = FormFieldConfig(
    title: "Cleaning frequency",
    controller: TextEditingController(),
  );
  MenuElem frequencyType = MenuElem(
    listElements: ["days", "months", "years"],
    selectedElem: "days",
  );
  FormFieldConfig premises = FormFieldConfig(
    title: "Premises",
    controller: TextEditingController(),
  );
  FormFieldConfig cleaningArea = FormFieldConfig(
    title: "Cleaning area",
    controller: TextEditingController(),
    icon: Text(
      "m²",
      style: TextStyle(
        color: Colors.white,
        fontSize: 18.sp,
        fontWeight: FontWeight.w500,
      ),
    ),
  );
  bool get isValid =>
      objectArea.controller.text.isNotEmpty &&
      premises.controller.text.isNotEmpty &&
      cleaningArea.controller.text.isNotEmpty &&
      cleaningFrequency.controller.text.isNotEmpty;
  void onSaved() {
    if (!isValid) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please fill all fields')));
      return;
    }
    RoomCleaningModel roomCleaningModel = RoomCleaningModel(
      objectArea: objectArea.controller.text,
      premises: premises.controller.text,
      cleaningArea: cleaningArea.controller.text,
      cleaningFrequency:
          "${cleaningFrequency.controller.text} ${frequencyType.selectedElem}",
    );
    try {
      Hive.box<ObjectModel>(HiveBoxes.objectModel).put(
        widget.indexKey,
        ObjectModel(
          objectName: widget.objectModel.objectName,
          objectType: widget.objectModel.objectType,
          addressOfObject: widget.objectModel.addressOfObject,
          cleaningModelList: [
            ...widget.objectModel.cleaningModelList,
            roomCleaningModel,
          ],
          taskModelList: widget.objectModel.taskModelList,
          consumptionModelList: widget.objectModel.consumptionModelList,
        ),
      );
      Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error saving room cleaning: ${e.toString()}'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: "Add room for cleaning"),
      body: CustomScrollView(
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate([
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 14.h),
                  FormWidget.textFieldForm(objectArea),
                  SizedBox(height: 14.h),
                  DropMenuFormFieldWithCompanentsWidget(
                    config: cleaningFrequency,
                    menu: frequencyType,
                    onChanged: (value) {
                      setState(() {});
                    },
                  ),
                  SizedBox(height: 14.h),
                  FormWidget.textFieldForm(premises),
                  SizedBox(height: 14.h),
                  FormWidget.textFieldForm(cleaningArea),
                ],
              ),
            ]),
          ),
          SliverFillRemaining(
            hasScrollBody: false,
            child: CreateBtnWidget(
              isValid: false,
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
