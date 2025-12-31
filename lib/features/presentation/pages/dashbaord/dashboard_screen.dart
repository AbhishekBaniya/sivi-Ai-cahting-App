import 'package:intl/intl.dart';
import 'package:mini_chat/features/presentation/controller/attendance/attendance_controller.dart';
import 'package:mini_chat/features/presentation/widgets/extension_sizedbox_widget.dart';

import '../../../../config/res/dims.dart';
import '../../../../core/utils/imports_utils.dart';
import '../../controller/dashboard/dashboard_controller.dart';
import '../../widgets/app_parent_widget.dart';
import '../../widgets/app_text_widget.dart';

class DashboardScreen extends StatelessWidget {
  DashboardScreen({super.key});

  final dashboardController = Get.put(DashboardController());
  final attendanceController = Get.put(AttendanceController());

  // Format DateTime as hh:mm:ss AM/PM
  String formatTime(DateTime? time) {
    if (time == null) return "-";
    return DateFormat('hh:mm:ss a').format(time);
  }

  // Format Duration as hh:mm:ss
  String formatDuration(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return "${two(d.inHours)}:"
        "${two(d.inMinutes.remainder(60))}:"
        "${two(d.inSeconds.remainder(60))}";
  }

  @override
  Widget build(BuildContext context) {
    return AppParentWidget(
      appBar: AppBar(),
      bottomNavigationBar: SizedBox.shrink(),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Row(
                children: [
                  AppRichTextWidget().buildRichText(
                    text1: 'Name :',
                    text2: '${Get.arguments['name']}',
                    style1: TextStyle(
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.w400,
                    ),
                    style2: TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  8.widthBox,

                  AppRichTextWidget().buildRichText(
                    text1: 'Current Time :',
                    text2: dashboardController.formatTimeAMPM(DateTime.now()),
                    style1: TextStyle(
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.w400,
                    ),
                    style2: TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              16.heightBox,

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () async {
                      final msg = await attendanceController.checkIn(
                        '${Get.arguments['name']}',
                      );
                      Get.snackbar("Attendance", msg);
                    },
                    child: Container(
                      height: 44,
                      width: 120,
                      padding: const EdgeInsets.all(8.0),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                      ),
                      child: AppRichTextWidget().buildComplexRichText(
                        textSpans: [
                          TextSpan(
                            text: 'Check-In',
                            style: TextStyle(
                              fontSize: Dim.doubleTen * Dim.doubleTwo,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () async {
                      final msg = await attendanceController.checkOut(
                        '${Get.arguments['name']}',
                      );
                      Get.snackbar("Attendance", msg);
                    },
                    child: Container(
                      height: 44,
                      width: 120,
                      padding: const EdgeInsets.all(8.0),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                      ),
                      child: AppRichTextWidget().buildComplexRichText(
                        textSpans: [
                          TextSpan(
                            text: 'Check-Out',
                            style: TextStyle(
                              fontSize: Dim.doubleTen * Dim.doubleTwo,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              16.heightBox,

              Obx(() {
                final record = attendanceController.getRecord(
                  '${Get.arguments['name']}',
                );

                // Calculate worked and remaining time
                final worked = record?.workedDuration ?? Duration.zero;
                final remaining = record != null
                    ? (AttendanceController.requiredDuration - worked)
                              .isNegative
                          ? Duration.zero
                          : AttendanceController.requiredDuration - worked
                    : AttendanceController.requiredDuration;

                final status = attendanceController.attendanceStatus(
                  '${Get.arguments['name']}',
                );

                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _infoTile("Status", status),
                      _infoTile("Check In", formatTime(record?.checkIn)),
                      _infoTile("Check Out", formatTime(record?.checkOut)),
                      _infoTile("Worked Hours", formatDuration(worked)),
                      _infoTile("Remaining (9 hrs)", formatDuration(remaining)),
                      _infoTile(
                        "Check-in Lat/Lng",
                        record != null && record.checkInLat != null
                            ? "${record.checkInLat}, ${record.checkInLng}"
                            : "-",
                      ),
                      _infoTile(
                        "Check-out Lat/Lng",
                        record != null && record.checkOutLat != null
                            ? "${record.checkOutLat}, ${record.checkOutLng}"
                            : "-",
                      ),
                      const SizedBox(height: 24),

                      /*GestureDetector(
                        onTap: () {
                          attendanceController.checkIn('${Get.arguments['name']}');
                        },
                        child: Container(
                          height: 44,
                          width: 120,
                          padding: const EdgeInsets.all(8.0),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                          ),
                          child: AppRichTextWidget().buildComplexRichText(
                            textSpans: [
                              TextSpan(
                                text: 'Check-In',
                                style: TextStyle(
                                  fontSize: Dim.doubleTen * Dim.doubleTwo,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),*/

                      /*ElevatedButton(
                        onPressed: () async {
                          //await attendanceController.clearUser(userId);
                          Get.snackbar(
                            "Attendance",
                            "Record cleared for ${Get.arguments['name']}",
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                        child: const Text("Clear Record"),
                      ),*/
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoTile(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          Text(value),
        ],
      ),
    );
  }
}
