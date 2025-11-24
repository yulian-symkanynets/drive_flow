import 'dart:async';

import 'package:drive_trace_app/tracker.dart';
import 'package:flutter/material.dart';

import '../widgets/main_button.dart';
import '../widgets/mini_card.dart';
import '../widgets/speed_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late RideTracker rideTracker;
  bool isRideStarted = false;
  TextEditingController textEditingController = TextEditingController();

  Timer? timer;
  int secondsPassed = 0;

  void startRide() {
    rideTracker.start();
    setState(() {
      isRideStarted = true;
    });
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => secondsPassed++);
    });
  }

  void stopRide() {
    // rideTracker.stop();
    setState(() {
      isRideStarted = false;
    });

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: const Color(0xff1B222B),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          child: Container(
            padding: EdgeInsets.all(20),
            height: 170,
            width: 200,
            child: Column(
              children: [
                Text(
                  "Enter Ride Name",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 20,
                  ),
                ),
                TextField(
                  controller: textEditingController,
                  style: TextStyle(color: Colors.white),
                ),
                TextButton(
                  child: const Text(
                    "Save",
                    style: TextStyle(color: Color(0xffBCEF02), fontSize: 20),
                  ),
                  onPressed: () {
                    rideTracker.stop(textEditingController.text);
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );

    timer?.cancel();
  }

  @override
  void initState() {
    super.initState();
    rideTracker = RideTracker(updateWidget: updateWidget);
  }

  void updateWidget() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SpeedArc(
            percent: rideTracker.rideChunk.ridePoints.isNotEmpty
                ? (rideTracker.rideChunk.ridePoints.last.speed * 100 / 260) /
                      100
                : 0,
            speed: rideTracker.rideChunk.ridePoints.isNotEmpty
                ? rideTracker.rideChunk.ridePoints.last.speed
                : 0,
          ),
          MainButton(
            isRideStarted,
            onPressed: isRideStarted ? stopRide : startRide,
          ),
          Row(
            children: [
              MiniCard(
                type: "Duration",
                value: secondsPassed.toString(),
              ),
              MiniCard(
                type: "Distance",
                value: rideTracker.getDistance,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
