import 'package:drive_trace_app/models/ride_point.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class RideChunk {
  late int chunkPosition;
  List<RidePoint> ridePoints;

  RideChunk({required this.chunkPosition, required this.ridePoints});

  Map<String, dynamic> toMap(){
    return{
      "chunkPosition" : chunkPosition,
      "points" : ridePoints.map((e) => e.toMap()).toList()
    };
  }
}
