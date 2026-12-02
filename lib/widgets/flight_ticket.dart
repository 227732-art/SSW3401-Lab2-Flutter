
import 'package:flutter/material.dart';

class FlightTicket extends StatelessWidget {
  final String destination;
  final String airportCode;

  const FlightTicket({
    super.key,
    required this.destination,
    required this.airportCode,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(right: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'UPCOMING FLIGHT',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.blueGrey,
                ),
              ),
              Transform.rotate(
                angle: -0.5,
                child: const Icon(
                  Icons.flight,
                  color: Colors.blueGrey,
                  size: 25,
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('KUL',
                      style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold)),
                  Text('Kuala Lumpur'),
                ],
              ),

              Column(
                children: [
                  Icon(Icons.flight_takeoff),
                  Text('8H 30M'),
                ],
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    airportCode,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(destination),
                ],
              ),
            ],
          ),

          const Divider(height: 35),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Date\n20 Dec 2026'),
              Text('Departure\n09:30 AM'),
              Text('Seat\n12A'),
            ],
          ),
        ],
      ),
    );
  }
}
