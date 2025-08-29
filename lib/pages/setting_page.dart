import 'package:clean_sweep/widgets/btn_widget.dart';

import '../widgets/widget.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: "Settings"),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 150.h),
            SizedBox(
              height: 238.h,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MainBtnWiget(title: "Objects overview", onTap: () {}),
                  MainBtnWiget(title: "New object", onTap: () {}),
                  MainBtnWiget(title: "Inventory management", onTap: () {}),
                ],
              ),
            ),
            Spacer(),
            Image.asset("assets/home.png", width: 402.w, height: 231.h),
          ],
        ),
      ),
    );
  }
}
