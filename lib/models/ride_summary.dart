import 'package:cloud_firestore/cloud_firestore.dart';

class RideSummary {
  double averageSpeed;
  double distance;
  double duration;
  Timestamp startTime;
  Timestamp endTime;
  String rideName;
  String rideID;

  RideSummary({
    required this.averageSpeed,
    required this.distance,
    required this.duration,
    required this.startTime,
    required this.endTime,
    required this.rideName,
    required this.rideID,
  });

  Map<String, dynamic> toMap() {
    return {
      "averageSpeed": averageSpeed,
      "startTime": startTime,
      "endTime": endTime,
      "distance": distance,
      "duration": duration,
      "rideName": rideName,
    };
  }

  factory RideSummary.fromMap(String id, Map<String, dynamic> data) {
    return RideSummary(
      rideName: data["rideName"],
      averageSpeed: data["averageSpeed"],
      distance: data["distance"],
      duration: data["duration"],
      startTime: (data["startTime"] as Timestamp),
      endTime: (data["endTime"] as Timestamp),
      rideID: id, // <-- important
    );
  }
}
