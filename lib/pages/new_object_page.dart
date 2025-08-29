import 'package:clean_sweep/hive/hive_boxes.dart';
import 'package:clean_sweep/hive/model/object_model/object_model.dart';
import 'package:clean_sweep/hive/model/room_cleaning_model/room_cleaning_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:clean_sweep/widgets/btn_widget.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../widgets/widget.dart';

class NewObjectPage extends StatefulWidget {
  const NewObjectPage({super.key});

  @override
  State<NewObjectPage> createState() => _NewObjectPageState();
}

class _NewObjectPageState extends State<NewObjectPage> {
  // Basic object information
  final FormFieldConfig objectNameConfig = FormFieldConfig(
    title: "Object name",
    controller: TextEditingController(),
  );

  final FormFieldConfig objectTypeConfig = FormFieldConfig(
    title: "Object type",
    controller: TextEditingController(),
  );

  final FormFieldConfig adressOfObjectConfig = FormFieldConfig(
    title: "Address of object",
    controller: TextEditingController(),
  );

  // Lists for dynamic room configurations
  List<RoomConfig> rooms = [
    RoomConfig(
      objectArea: FormFieldConfig(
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
      ),
      cleaningFrequency: FormFieldConfig(
        title: "Cleaning frequency",
        controller: TextEditingController(),
      ),
      frequencyType: MenuElem(
        listElements: ["days", "months", "years"],
        selectedElem: "days",
      ),
      premises: FormFieldConfig(
        title: "Premises",
        controller: TextEditingController(),
      ),
      cleaningArea: FormFieldConfig(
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
      ),
    ),
  ];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  void _addNewRoom() {
    setState(() {
      rooms.add(
        RoomConfig(
          objectArea: FormFieldConfig(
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
          ),
          cleaningFrequency: FormFieldConfig(
            title: "Cleaning frequency",
            controller: TextEditingController(),
          ),
          frequencyType: MenuElem(
            listElements: ["days", "months", "years"],
            selectedElem: "days",
          ),
          premises: FormFieldConfig(
            title: "Premises",
            controller: TextEditingController(),
          ),
          cleaningArea: FormFieldConfig(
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
          ),
        ),
      );
    });
  }

  bool isValid() {
    bool isValid =
        objectNameConfig.controller.text.isNotEmpty &&
        objectTypeConfig.controller.text.isNotEmpty &&
        adressOfObjectConfig.controller.text.isNotEmpty;
    rooms.map((toElement) {
      isValid =
          toElement.cleaningArea.controller.text.isNotEmpty &&
          toElement.objectArea.controller.text.isNotEmpty &&
          toElement.premises.controller.text.isNotEmpty &&
          toElement.cleaningFrequency.controller.text.isNotEmpty;
    });

    return isValid;
  }

  void save() {
    if (isValid()) {
      final listRoomCleaningModel =
          rooms
              .map(
                (room) => RoomCleaningModel(
                  objectArea: room.objectArea.controller.text,
                  premises: room.premises.controller.text,
                  cleaningArea: room.cleaningArea.controller.text,
                  cleaningFrequency:
                      "${room.cleaningFrequency.controller.text} ${room.frequencyType.selectedElem}",
                ),
              )
              .toList();
      Hive.box<ObjectModel>(HiveBoxes.objectModel).add(
        ObjectModel(
          objectName: objectNameConfig.controller.text,
          objectType: objectTypeConfig.controller.text,
          addressOfObject: adressOfObjectConfig.controller.text,
          cleaningModelList: listRoomCleaningModel,
          taskModelList: [],
          consumptionModelList: [],
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: "New object"),
      body: CustomScrollView(
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate([
              // Basic object info
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 28.h),
                  FormWidget.textFieldForm(objectNameConfig),
                  SizedBox(height: 14.h),
                  FormWidget.textFieldForm(objectTypeConfig),
                  SizedBox(height: 14.h),
                  FormWidget.textFieldForm(adressOfObjectConfig),

                  // Dynamic room configurations
                  for (int index = 0; index < rooms.length; index++) ...[
                    SizedBox(height: 14.h),
                    FormWidget.textFieldForm(rooms[index].objectArea),
                    SizedBox(height: 14.h),
                    DropMenuFormFieldWithCompanentsWidget(
                      config: rooms[index].cleaningFrequency,
                      menu: rooms[index].frequencyType,
                      onChanged: (value) {
                        setState(() {});
                      },
                    ),
                    SizedBox(height: 14.h),
                    FormWidget.textFieldForm(rooms[index].premises),
                    SizedBox(height: 14.h),
                    FormWidget.textFieldForm(rooms[index].cleaningArea),
                  ],

                  // Add room button
                  GestureDetector(
                    onTap: _addNewRoom,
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
                          "+ Add room",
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
            ]),
          ),

          // Create button at the bottom
          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: EdgeInsets.only(bottom: 24.h),
              child: CreateBtnWidget(
                isValid: isValid(),
                onTap: () {
                  save();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class RoomConfig {
  final FormFieldConfig objectArea;
  final FormFieldConfig cleaningFrequency;
  final MenuElem frequencyType;
  final FormFieldConfig premises;
  final FormFieldConfig cleaningArea;

  RoomConfig({
    required this.objectArea,
    required this.cleaningFrequency,
    required this.frequencyType,
    required this.premises,
    required this.cleaningArea,
  });
}
