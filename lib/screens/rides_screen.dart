import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drive_trace_app/models/ride_summary.dart';
import 'package:drive_trace_app/widgets/ride_card.dart';
import 'package:flutter/material.dart';

class RidesScreen extends StatefulWidget {
  const RidesScreen({super.key});

  @override
  State<RidesScreen> createState() => _RidesScreenState();
}

class _RidesScreenState extends State<RidesScreen> {
  List<RideSummary> ridesSummaries = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    onGetRidesPressed();
  }

  Future<void> onGetRidesPressed() async {
    final db = FirebaseFirestore.instance;

    final query = await db.collection("rides_summary").get();

    final loaded = query.docs.map((doc) {
      return RideSummary.fromMap(doc.id, doc.data());
    }).toList();

    setState(() {
      ridesSummaries = loaded;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // return  Column(
    //     children: [
    //       Expanded(
    //         child: isLoading
    //             ? const Center(child: CircularProgressIndicator())
    //             : ridesSummaries.isEmpty
    //             ? const Center(child: Text("No rides found."))
    //             : ListView.builder(
    //           itemCount: ridesSummaries.length,
    //           itemBuilder: (context, index) {
    //             final ride = ridesSummaries[index];
    //             return ListTile(
    //               title: Text(ride.rideID),
    //               subtitle: Text(
    //                 "Distance: ${ride.distance.toStringAsFixed(1)} m\n"
    //                     "Avg speed: ${ride.averageSpeed.toStringAsFixed(1)} km/h",
    //               ),
    //             );
    //           },
    //         ),
    //       ),
    //       ElevatedButton(
    //         onPressed: onGetRidesPressed,
    //         child: const Text("REFRESH"),
    //       ),
    //     ],
    // );

    return ListView.builder(itemCount: ridesSummaries.length,
        itemBuilder: (BuildContext context, int index) {
          return RideCard(name: ridesSummaries[index].rideName.substring(0, min(ridesSummaries[index].rideName.length, 20)),
              distance: ridesSummaries[index].distance,
              dateTime: ridesSummaries[index].startTime.toDate());
        });
  }
}
