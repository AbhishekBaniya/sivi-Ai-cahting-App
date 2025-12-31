import 'package:intl/intl.dart';

import '../../../../core/utils/app_logger.dart';
import '../../../../core/utils/imports_utils.dart';

class DashboardController extends GetxController {
  var name = ''.obs;

  @override
  void onInit() {
    super.onInit();
    Logger().info("DashboardController OnInit() Called");
  }

  @override
  void onReady() {
    super.onReady();
    Logger().info("DashboardController onReady() Called");
  }

  @override
  void onClose() {
    super.onClose();
    Logger().info("DashboardController onClose() Called");
  }

  String formatTimeAMPM(DateTime time) => DateFormat('hh:mm:ss a').format(time);

  void onClick() {}
}
