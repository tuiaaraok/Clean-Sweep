import 'package:clean_sweep/hive/hive_boxes.dart';
import 'package:clean_sweep/hive/model/stock_model/stock_model.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../widgets/btn_widget.dart';
import '../widgets/widget.dart';

class AddStockPage extends StatefulWidget {
  const AddStockPage({super.key});

  @override
  State<AddStockPage> createState() => _AddStockPageState();
}

class _AddStockPageState extends State<AddStockPage> {
  MenuElem quantityAndUnitOfMeasurementElem = MenuElem(
    listElements: ["L", "mL", "kg", "g", "pc/pcs"],
    selectedElem: "L",
  );
  FormFieldConfig quantityAndUnitOfMeasurementConfig = FormFieldConfig(
    title: "Quantity and unit of measurement",
    controller: TextEditingController(),
  );
  FormFieldConfig nameConfig = FormFieldConfig(
    title: "Name",
    controller: TextEditingController(),
  );
  FormFieldConfig storageLocationConfig = FormFieldConfig(
    title: "Storage location",
    controller: TextEditingController(),
  );
  bool get isValid =>
      quantityAndUnitOfMeasurementConfig.controller.text.isNotEmpty &&
      nameConfig.controller.text.isNotEmpty &&
      storageLocationConfig.controller.text.isNotEmpty;
  void onSaved() {
    if (!isValid) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please fill all fields')));
      return;
    }
    Hive.box<StockModel>(HiveBoxes.stockModel).add(
      StockModel(
        name: nameConfig.controller.text,
        quantity: storageLocationConfig.controller.text,
        quantityAndUnitOfMeasurement:
            "${quantityAndUnitOfMeasurementConfig.controller.text} ${quantityAndUnitOfMeasurementElem.selectedElem}",
      ),
    );
    Navigator.pop(
      context,
      StockModel(
        name: nameConfig.controller.text,
        quantity: storageLocationConfig.controller.text,
        quantityAndUnitOfMeasurement:
            "${quantityAndUnitOfMeasurementConfig.controller.text} ${quantityAndUnitOfMeasurementElem.selectedElem}",
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: "Add stock"),
      body: CustomScrollView(
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate([
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 26.h),
                  FormWidget.textFieldForm(nameConfig),
                  SizedBox(height: 14.h),
                  FormWidget.textFieldForm(storageLocationConfig),
                  SizedBox(height: 14.h),
                  DropMenuFormFieldWithCompanentsWidget(
                    config: quantityAndUnitOfMeasurementConfig,
                    menu: quantityAndUnitOfMeasurementElem,
                    onChanged: (value) {
                      setState(() {});
                    },
                  ),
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
