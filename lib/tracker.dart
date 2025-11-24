import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drive_trace_app/models/ride.dart';
import 'package:drive_trace_app/models/ride_point.dart';
import 'package:drive_trace_app/models/ride_summary.dart';
import 'package:uuid/uuid.dart';

import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'dart:developer' as developer;

class RideTracker {
  RideSummary rideSummary;
  RideChunk rideChunk;
  bool isTracking = false;
  Timer? _timer;
  List<LatLng> points = [];

  DateTime dateTime = DateTime.now();
  Function()? updateWidget;

  double _speed = 0;
  double _summaryDistance = 0;
  int chunkNumber = 0;
  late String _collectionId;
  LatLng? _lastLatLng;

  late var collectionId;

  RideTracker({this.updateWidget})
    : rideChunk = RideChunk(chunkPosition: 0, ridePoints: []),
      rideSummary = RideSummary(
        rideID: Uuid().v4(),
        averageSpeed: 0,
        distance: 0,
        duration: 0,
        startTime: Timestamp.now(),
        endTime: Timestamp.now(),
        rideName: "",
      );

  Stream<Position>? postionStream;
  StreamSubscription<Position>? streamSubscription;

  Future<void> start() async {
    if (isTracking) {
      return;
    }
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      updateWidget?.call();
    });

    isTracking = true;

    rideSummary.startTime = Timestamp.now();

    LocationPermission permission;
    if (!(await Geolocator.isLocationServiceEnabled())) {
      return;
    }
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    developer.log("Ride tracker started");
    await _createSummaryRide();
    postionStream = Geolocator.getPositionStream(
      locationSettings: LocationSettings(
        accuracy: LocationAccuracy.best,
        distanceFilter: 1,
      ),
    );
    streamSubscription = postionStream?.listen(_onPosition);
  }

  void _onPosition(Position position) {
    double speed = position.speed * 3.6;
    _speed = speed;
    double distance;
    if (_lastLatLng != null) {
      distance = Geolocator.distanceBetween(
        _lastLatLng!.latitude,
        _lastLatLng!.longitude,
        position.latitude,
        position.longitude,
      );
      if (distance > 3) _summaryDistance += distance;
    }
    _lastLatLng = LatLng(position.latitude, position.longitude);

    rideChunk.ridePoints.add(
      RidePoint(
        speed: speed,
        lon: position.longitude,
        lat: position.latitude,
        timeStamp: position.timestamp,
      ),
    );

    if (rideChunk.ridePoints.length >= 100) _uploadChunk();

  }

  Future<void> _uploadChunk() async {
    if (rideChunk.ridePoints.isEmpty) return;

    var db = FirebaseFirestore.instance;

    await db
        .collection("rides")
        .doc(_collectionId)
        .collection("chunks")
        .doc("chunk_$chunkNumber")
        .set(rideChunk.toMap());

    rideChunk = RideChunk(chunkPosition: ++chunkNumber, ridePoints: []);
  }

  Future<void> _createSummaryRide() async {
    var db = FirebaseFirestore.instance;

    collectionId = await db
        .collection("rides_summary")
        .add(rideSummary.toMap());

    _collectionId = collectionId.id;
  }

  void stop(String name) {
    developer.log("Stop tracking route");
    _timer?.cancel();
    streamSubscription?.cancel();
    var db = FirebaseFirestore.instance;
    rideSummary.rideName = name;
    rideSummary.distance = _summaryDistance;
    rideSummary.endTime = Timestamp.now();
    rideSummary.duration = rideSummary.endTime
        .toDate()
        .difference(rideSummary.startTime.toDate())
        .inSeconds
        .toDouble();
    rideSummary.averageSpeed = (_summaryDistance / rideSummary.duration) * 3.6;
    if (rideChunk.ridePoints.isNotEmpty) _uploadChunk();

    db
        .collection("rides_summary")
        .doc(_collectionId)
        .update(rideSummary.toMap());

  }

  String get getSpeed {
    return _speed.toStringAsFixed(2);
  }

  String get getDistance {
    return _summaryDistance.toStringAsFixed(2);
  }

  String get getDuration{
    return DateTime.now().difference(dateTime).toString();
  }
}
