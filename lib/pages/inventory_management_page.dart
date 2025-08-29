import 'package:clean_sweep/hive/model/stock_model/stock_model.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../hive/hive_boxes.dart';
import '../widgets/widget.dart';

class InventoryManagementPage extends StatefulWidget {
  const InventoryManagementPage({super.key});

  @override
  State<InventoryManagementPage> createState() =>
      _InventoryManagementPageState();
}

class _InventoryManagementPageState extends State<InventoryManagementPage> {
  FormFieldConfig searchConfig = FormFieldConfig(
    title: "",
    controller: TextEditingController(),
    hint: "Search",
    icon: Image.asset("assets/icons/search.png"),
  );
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    searchConfig.controller.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: "Inventory management"),
      body: SizedBox(
        width: double.infinity,
        child: ValueListenableBuilder(
          valueListenable:
              Hive.box<StockModel>(HiveBoxes.stockModel).listenable(),
          builder: (context, Box<StockModel> box, _) {
            final filteredEntries =
                box.values
                    .where(
                      (element) => (element.name.toLowerCase()).contains(
                        searchConfig.controller.text.toLowerCase(),
                      ),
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
                  ...filteredEntries.map(
                    (toElement) => Container(
                      width: 340.w,
                      margin: EdgeInsets.only(bottom: 10.h),
                      padding: EdgeInsets.symmetric(
                        vertical: 10.h,
                        horizontal: 14.w,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.all(Radius.circular(16.r)),
                      ),
                      child: Row(
                        children: [
                          Image.asset("assets/icons/stock.png"),
                          SizedBox(width: 11.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  toElement.name,
                                  style: TextStyle(
                                    fontSize: 18.sp,
                                    color: Color(0xFF2181AB),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  toElement.quantityAndUnitOfMeasurement,
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    color: Color(0xFF2181AB),
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
