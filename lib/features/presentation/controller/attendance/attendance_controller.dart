import 'package:geolocator/geolocator.dart';
/*class AttendanceController extends GetxController {
  final HiveManager _hiveManager = HiveManager();

  static const String boxName = "attendanceBox";
  static const Duration requiredDuration = Duration(hours: 9);

  final RxMap<String, Attendance> records = <String, Attendance>{}.obs;

  @override
  void onInit() {
    super.onInit();
    _loadAttendance();
  }

  /// Load saved attendance
  Future<void> _loadAttendance() async {
    final data = await _hiveManager.getAllData(boxName);
    data.forEach((key, value) {
      records[key] = Attendance.fromMap(Map<String, dynamic>.from(value));
    });
  }

  /// Check In
  Future<String> checkIn(String userId) async {
    if (records[userId]?.checkIn != null) {
      return "Already checked in.";
    }

    final attendance = Attendance(checkIn: DateTime.now());
    records[userId] = attendance;

    await _hiveManager.putData(boxName, userId, attendance.toMap());

    records.refresh();
    return "Checked in successfully";
  }

  /// Check Out (9-hour rule)
  Future<String> checkOut(String userId) async {
    final attendance = records[userId];

    if (attendance == null || attendance.checkIn == null) {
      return "You must check in first.";
    }

    if (attendance.checkOut != null) {
      return "Already checked out.";
    }

    attendance.checkOut = DateTime.now();

    await _hiveManager.putData(boxName, userId, attendance.toMap());

    records.refresh();

    if (attendance.isCompleted) {
      return "Attendance completed (9 hours done)";
    } else {
      final remaining = requiredDuration - attendance.workedDuration;
      return "Checked out early. Remaining: ${_formatDuration(remaining)}";
    }
  }

  /// Remaining time
  Duration remainingTime(String userId) {
    final attendance = records[userId];
    if (attendance == null) return requiredDuration;

    final remaining = requiredDuration - attendance.workedDuration;

    return remaining.isNegative ? Duration.zero : remaining;
  }

  /// Attendance status
  String attendanceStatus(String userId) {
    final attendance = records[userId];
    if (attendance == null || attendance.checkIn == null) {
      return "Not checked in";
    }

    if (attendance.checkOut == null) {
      return "In progress";
    }

    if (attendance.isCompleted) {
      return "Completed";
    }

    return "Incomplete";
  }

  Attendance? getRecord(String userId) => records[userId];

  /// Helpers
  String _formatDuration(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return "${two(d.inHours)}:"
        "${two(d.inMinutes.remainder(60))}:"
        "${two(d.inSeconds.remainder(60))}";
  }

  /// Clear one user
  Future<void> clearUser(String userId) async {
    records.remove(userId);
    await _hiveManager.deleteData(boxName, userId);
    records.refresh();
  }

  /// Clear all
  Future<void> clearAll() async {
    records.clear();
    await _hiveManager.openBox(boxName).then((box) => box.clear());
  }
}*/

import 'package:get/get.dart';

import '../../../data/data_source/local_data_source/hive_manager.dart';
import '../../../data/model/attendance/attendance_model.dart';

class AttendanceController extends GetxController {
  final HiveManager _hiveManager = HiveManager();

  static const String boxName = "attendanceBox";
  static const Duration requiredDuration = Duration(hours: 9);

  /// Allowed distance in meters (customize)
  static const double allowedRadius = 50; // 50 meters

  final RxMap<String, Attendance> records = <String, Attendance>{}.obs;

  @override
  void onInit() {
    super.onInit();
    _loadAttendance();
  }

  Future<void> _loadAttendance() async {
    final data = await _hiveManager.getAllData(boxName);
    data.forEach((key, value) {
      records[key] = Attendance.fromMap(Map<String, dynamic>.from(value));
    });
  }

  /// Get current location
  Future<Position> _getCurrentLocation() async {
    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  /// Check In
  Future<String> checkIn(String userId) async {
    if (records[userId]?.checkIn != null) {
      return "Already checked in.";
    }

    final position = await _getCurrentLocation();

    final attendance = Attendance(
      checkIn: DateTime.now(),
      checkInLat: position.latitude,
      checkInLng: position.longitude,
    );

    records[userId] = attendance;

    await _hiveManager.putData(boxName, userId, attendance.toMap());

    records.refresh();
    return "Checked in successfully";
  }

  /// Check Out with location validation
  Future<String> checkOut(String userId) async {
    final attendance = records[userId];

    if (attendance == null || attendance.checkIn == null) {
      return "You must check in first.";
    }

    if (attendance.checkOut != null) {
      return "Already checked out.";
    }

    final position = await _getCurrentLocation();

    attendance.checkOut = DateTime.now();
    attendance.checkOutLat = position.latitude;
    attendance.checkOutLng = position.longitude;

    /// Distance check
    final distance = Geolocator.distanceBetween(
      attendance.checkInLat!,
      attendance.checkInLng!,
      attendance.checkOutLat!,
      attendance.checkOutLng!,
    );

    if (distance > allowedRadius) {
      attendance.isAbsent = true;
    }

    await _hiveManager.putData(boxName, userId, attendance.toMap());

    records.refresh();

    if (attendance.isAbsent) {
      return "Marked absent (location mismatch)";
    }

    if (attendance.isCompleted) {
      return "Attendance completed (9 hours done)";
    } else {
      final remaining = requiredDuration - attendance.workedDuration;
      return "Checked out early. Remaining: ${_formatDuration(remaining)}";
    }
  }

  /// Status
  String attendanceStatus(String userId) {
    final attendance = records[userId];

    if (attendance == null || attendance.checkIn == null) {
      return "Not checked in";
    }

    if (attendance.isAbsent) {
      return "Absent";
    }

    if (attendance.checkOut == null) {
      return "In progress";
    }

    if (attendance.isCompleted) {
      return "Completed";
    }

    return "Incomplete";
  }

  Attendance? getRecord(String userId) => records[userId];

  String _formatDuration(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return "${two(d.inHours)}:"
        "${two(d.inMinutes.remainder(60))}:"
        "${two(d.inSeconds.remainder(60))}";
  }
}
