import 'package:flutter/material.dart';

Widget buildPrayerTimeCard(Map<String, String> prayer) {
  return Container(
    decoration: BoxDecoration(
      color: Color(0xFFFFE4B5),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              const Icon(Icons.notifications, color: Colors.orange),
              SizedBox(width: 15),
              Text(
                prayer["name"]!,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 5),
          Text(
            prayer["time"]!,
            style: TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ),
  );
}
