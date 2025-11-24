import 'package:flutter/material.dart';

class RideCard extends StatelessWidget {
  RideCard({
    required this.name,
    required this.distance,
    required this.dateTime,
    super.key,
  });

  String name;
  double distance;
  DateTime dateTime;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xff1B222B),
      borderRadius: BorderRadius.circular(30),
      child: InkWell(
        borderRadius: BorderRadius.circular(30),
        onTap: () {},
        child: Container(
          width: 320,
          height: 150,
          padding: const EdgeInsets.all(20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 20,
                    ),
                  ),
                  Text(
                    "${distance.toStringAsFixed(0)} km",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    "${dateTime.month}/${dateTime.day}",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),

              Image(
                image: const AssetImage("assets/image.png"),
                width: 100,
                height: 100,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
