import 'widget.dart';

// ignore: must_be_immutable
class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  AppBarWidget({super.key, required this.title, this.onTap});
  final AppTheme appTheme = AppTheme.light();
  String title;
  void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    onTap ??= () {
      Navigator.pop(context);
    };
    return PreferredSize(
      preferredSize: preferredSize,
      child: Align(
        alignment: Alignment.bottomCenter,
        child: SizedBox(
          width: 352.w,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: onTap,
                child: Icon(
                  Icons.arrow_back_ios,
                  size: 25.w,
                  color: appTheme.colors.iconColor,
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: 25.w),
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: appTheme.textStyles.appBar,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size(double.infinity, 44.h);
}

class AppBarWidgetIcon extends StatelessWidget implements PreferredSizeWidget {
  AppBarWidgetIcon({super.key, required this.title, this.onTap});
  final AppTheme appTheme = AppTheme.light();
  String title;
  void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    onTap ??= () {
      Navigator.pop(context);
    };
    return PreferredSize(
      preferredSize: preferredSize,
      child: Align(
        alignment: Alignment.bottomCenter,
        child: SizedBox(
          width: 352.w,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(
                  Icons.arrow_back_ios,
                  size: 32.w,
                  color: appTheme.colors.iconColor,
                ),
              ),
              Text(
                title,
                textAlign: TextAlign.center,
                style: appTheme.textStyles.appBar,
              ),
              GestureDetector(
                onTap: onTap,
                child: Icon(
                  Icons.add,
                  size: 32.w,
                  color: appTheme.colors.iconColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size(double.infinity, 44.h);
}
