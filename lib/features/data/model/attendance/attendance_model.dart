class Attendance {
  DateTime? checkIn;
  DateTime? checkOut;

  double? checkInLat;
  double? checkInLng;

  double? checkOutLat;
  double? checkOutLng;

  bool isAbsent;

  Attendance({
    this.checkIn,
    this.checkOut,
    this.checkInLat,
    this.checkInLng,
    this.checkOutLat,
    this.checkOutLng,
    this.isAbsent = false,
  });

  Duration get workedDuration {
    if (checkIn == null) return Duration.zero;
    final end = checkOut ?? DateTime.now();
    return end.difference(checkIn!);
  }

  bool get isCompleted => workedDuration >= const Duration(hours: 9);

  Map<String, dynamic> toMap() {
    return {
      'checkIn': checkIn,
      'checkOut': checkOut,
      'checkInLat': checkInLat,
      'checkInLng': checkInLng,
      'checkOutLat': checkOutLat,
      'checkOutLng': checkOutLng,
      'isAbsent': isAbsent,
    };
  }

  factory Attendance.fromMap(Map<String, dynamic> map) {
    return Attendance(
      checkIn: map['checkIn'],
      checkOut: map['checkOut'],
      checkInLat: map['checkInLat'],
      checkInLng: map['checkInLng'],
      checkOutLat: map['checkOutLat'],
      checkOutLng: map['checkOutLng'],
      isAbsent: map['isAbsent'] ?? false,
    );
  }
}
