import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:lingoacademy/src/common/colors.dart';

customSnackBar({message, int time = 3}) {
  Fluttertoast.showToast(
    msg: "$message",
    toastLength: Toast.LENGTH_SHORT,
    gravity: ToastGravity.BOTTOM,
    timeInSecForIosWeb: time,
    backgroundColor: ColorLight.primary,
    textColor: ColorLight.background,
    fontSize: 16.0.sp,
  );
}
