import 'package:clean_sweep/pages/add_stock_page.dart';
import 'package:clean_sweep/pages/inventory_management_page.dart';
import 'package:clean_sweep/pages/new_object_page.dart';
import 'package:clean_sweep/pages/objects_overview_list_page.dart';
import 'package:clean_sweep/pages/setting_page.dart';
import 'package:clean_sweep/widgets/btn_widget.dart';

import '../widgets/widget.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Image.asset("assets/home.png", width: 402.w, height: 231.h),
            SizedBox(height: 74.h),
            SizedBox(
              height: 410.h,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MainBtnWiget(
                    title: "Objects overview",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder:
                              (BuildContext context) =>
                                  ObjectsOverviewListPage(),
                        ),
                      );
                    },
                  ),
                  MainBtnWiget(
                    title: "New object",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (BuildContext context) => NewObjectPage(),
                        ),
                      );
                    },
                  ),
                  MainBtnWiget(
                    title: "Inventory management",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder:
                              (BuildContext context) =>
                                  InventoryManagementPage(),
                        ),
                      );
                    },
                  ),
                  MainBtnWiget(
                    title: "Add stock",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (BuildContext context) => AddStockPage(),
                        ),
                      );
                    },
                  ),
                  MainBtnWiget(
                    title: "Settings",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (BuildContext context) => SettingPage(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
