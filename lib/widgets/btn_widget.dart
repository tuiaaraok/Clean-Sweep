import 'widget.dart';

// ignore: must_be_immutable
class MainBtnWiget extends StatelessWidget {
  MainBtnWiget({super.key, required this.title, required this.onTap});
  AppTheme appTheme = AppTheme.light();
  String title;
  Function() onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 318.w,
        height: 66.h,
        decoration: appTheme.decorations.createBtnDecoration(false),
        child: Center(
          child: Text(
            title,
            style: appTheme.textStyles.createBtn.copyWith(
              fontSize: 24.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class NewInformationBtnWiget extends StatelessWidget {
  NewInformationBtnWiget({
    super.key,
    required this.title,
    required this.onTap,
    required this.appTheme,
  });
  final AppTheme appTheme;
  String title;
  Function() onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 342.w,
        height: 38.h,
        decoration: appTheme.decorations.newInformationColorDecoration,
        child: Center(
          child: Text(title, style: appTheme.textStyles.newInformationCard),
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class CreateBtnWidget extends StatelessWidget {
  CreateBtnWidget({
    super.key,
    required this.isValid,
    this.title = "SAVE",
    this.onTap,
    this.alignment = Alignment.bottomCenter,
  });
  final AppTheme appTheme = AppTheme.light();
  String title;
  bool isValid;
  AlignmentGeometry alignment;
  Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 337.w,
          height: 37.h,
          margin: EdgeInsets.only(
            bottom: MediaQuery.of(context).padding.bottom,
          ),
          decoration: appTheme.decorations.createBtnDecoration(isValid),
          child: Center(
            child: Text(title, style: appTheme.textStyles.createBtn),
          ),
        ),
      ),
    );
  }
}
