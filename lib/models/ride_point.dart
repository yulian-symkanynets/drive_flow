class RidePoint {
  double speed;
  double lon;
  double lat;
  DateTime timeStamp;

  RidePoint({
    required this.speed,
    required this.lon,
    required this.lat,
    required this.timeStamp,
  });

  Map<String, dynamic> toMap() {
    return {
      "lat": lat,
      "lon": lon,
      "speed": speed,
      "timeStamp": timeStamp,
    };
  }
}
