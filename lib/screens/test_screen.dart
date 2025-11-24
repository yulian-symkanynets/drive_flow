import 'package:drive_trace_app/widgets/bottom_menu.dart';
import 'package:drive_trace_app/widgets/main_button.dart';
import 'package:drive_trace_app/widgets/mini_card.dart';
import 'package:drive_trace_app/widgets/ride_card.dart';
import 'package:drive_trace_app/widgets/speed_card.dart';
import 'package:flutter/material.dart';

class TestScreen extends StatelessWidget {
  const TestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1e1e1e),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RideCard(
              name: "Kavecany",
              dateTime: DateTime.now(),
              distance: 20.0,
            ),
          ],
        ),
      ),
    );
  }
}
