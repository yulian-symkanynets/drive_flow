import 'package:flutter/material.dart';

class MainButton extends StatelessWidget{
  MainButton(this.isTrackStarted, { required this.onPressed, super.key});

  bool isTrackStarted;
  void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: isTrackStarted ? Color(0xffBF1B1B) : Color(0xffBCEF02),
        fixedSize: Size(230, 100),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      onPressed: onPressed,
      child: Text(
        isTrackStarted ? "Stop Ride" : "Start Ride",
        style: TextStyle(
          fontSize: 25,
          fontWeight: FontWeight.w800,
          color: Colors.black,
        ),
      ),
    );
  }
}