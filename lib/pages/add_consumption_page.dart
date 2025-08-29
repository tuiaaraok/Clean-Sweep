import 'package:clean_sweep/hive/hive_boxes.dart';
import 'package:clean_sweep/hive/model/consumption_model/consumption_model.dart';
import 'package:clean_sweep/hive/model/object_model/object_model.dart';
import 'package:clean_sweep/hive/model/stock_model/stock_model.dart';
import 'package:clean_sweep/pages/add_stock_page.dart';
import 'package:clean_sweep/widgets/btn_widget.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../widgets/widget.dart';

class AddConsumptionPage extends StatefulWidget {
  AddConsumptionPage({
    super.key,
    required this.indexKey,
    required this.objectModel,
  });

  final ObjectModel objectModel;
  final int indexKey;

  @override
  State<AddConsumptionPage> createState() => _AddConsumptionPageState();
}

class _AddConsumptionPageState extends State<AddConsumptionPage> {
  MenuElem<StockModel> cleaningAgentElem = MenuElem(listElements: []);
  MenuElem<String> amountOfFundsWrittenOffElem = MenuElem(listElements: []);

  final FormFieldConfig cleaningAgentConfig = FormFieldConfig(
    title: "Cleaning agent",
    controller: TextEditingController(),
  );

  final FormFieldConfig amountOfFundsWrittenOffConfig = FormFieldConfig(
    title: "Amount of funds written off",
    controller: TextEditingController(),
  );

  bool get isValid =>
      cleaningAgentConfig.controller.text.isNotEmpty &&
      amountOfFundsWrittenOffConfig.controller.text.isNotEmpty &&
      cleaningAgentElem.selectedElem != null;

  @override
  void initState() {
    super.initState();
    cleaningAgentElem.listElements =
        Hive.box<StockModel>(HiveBoxes.stockModel).values.toList();
  }

  void _updateUnitOfMeasurement() {
    if (cleaningAgentElem.selectedElem != null) {
      final parts = cleaningAgentElem.selectedElem!.quantityAndUnitOfMeasurement
          .split(" ");
      if (parts.length > 1) {
        setState(() {
          amountOfFundsWrittenOffElem.listElements = [parts[1]];
          amountOfFundsWrittenOffElem.selectedElem = parts[1];
        });
      }
    }
  }

  void onSaved() {
    if (!isValid) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please fill all fields')));
      return;
    }

    // Validate and parse the consumed quantity
    double? consumedQuantity;
    try {
      consumedQuantity = double.tryParse(
        amountOfFundsWrittenOffConfig.controller.text,
      );
      if (consumedQuantity == null || consumedQuantity <= 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please enter a valid positive number for amount'),
          ),
        );
        return;
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Invalid amount format')));
      return;
    }

    final stockBox = Hive.box<StockModel>(HiveBoxes.stockModel);
    final objectBox = Hive.box<ObjectModel>(HiveBoxes.objectModel);
    final selectedStock = cleaningAgentElem.selectedElem!;

    // Get the current quantity and unit
    final quantityParts = selectedStock.quantityAndUnitOfMeasurement.split(" ");
    if (quantityParts.length < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid stock quantity format')),
      );
      return;
    }

    final currentQuantity = double.tryParse(quantityParts[0]);
    if (currentQuantity == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid stock quantity value')),
      );
      return;
    }

    final unit = quantityParts[1];

    // Check if there's enough stock
    if (consumedQuantity > currentQuantity) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Not enough stock. Available: $currentQuantity $unit'),
        ),
      );
      return;
    }

    final newQuantity = currentQuantity - consumedQuantity;

    // Update StockModel
    stockBox.put(
      stockBox.keyAt(stockBox.values.toList().indexOf(selectedStock)),
      StockModel(
        name: selectedStock.name,
        quantity: selectedStock.quantity,
        quantityAndUnitOfMeasurement: "$newQuantity $unit",
      ),
    );

    // Update ObjectModel
    objectBox.put(
      widget.indexKey,
      widget.objectModel.copyWith(
        consumptionModelList: [
          ...widget.objectModel.consumptionModelList,
          ConsumptionModel(
            cleaningAgent: selectedStock.name,
            amountOfFundsWrittenOff:
                "${amountOfFundsWrittenOffConfig.controller.text} $unit",
          ),
        ],
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: "Add consumption"),
      body: CustomScrollView(
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate([
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 26.h),
                  DropMenuWidget<StockModel>(
                    menu: cleaningAgentElem,
                    config: cleaningAgentConfig,
                    itemToString: (p0) {
                      return p0.name + p0.quantityAndUnitOfMeasurement;
                    },
                    onChanged: (value) {
                      _updateUnitOfMeasurement();
                      cleaningAgentConfig.controller.text = value.name;
                    },
                    onAddNew: () async {
                      final result = await Navigator.push<StockModel>(
                        context,
                        MaterialPageRoute(builder: (context) => AddStockPage()),
                      );
                      if (result != null && mounted) {
                        setState(() {
                          cleaningAgentElem.listElements =
                              Hive.box<StockModel>(
                                HiveBoxes.stockModel,
                              ).values.toList();
                        });
                      }
                    },
                  ),
                  SizedBox(height: 14.h),
                  FormWidget.textFieldForm(
                    amountOfFundsWrittenOffConfig.copyWith(
                      icon: Text(
                        amountOfFundsWrittenOffElem.selectedElem ?? "",
                        style: AppTheme.light().textStyles.textField,
                      ),
                    ),
                  ),
                ],
              ),
            ]),
          ),
          SliverFillRemaining(
            hasScrollBody: false,
            child: CreateBtnWidget(isValid: isValid, onTap: onSaved),
          ),
        ],
      ),
    );
  }
}
