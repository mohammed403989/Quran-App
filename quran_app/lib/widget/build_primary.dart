import 'package:flutter/material.dart';

Widget buildPrayerTime(String title, String time, IconData icon) {
  return Column(
    children: [
      Text(title, style: TextStyle(color: Colors.white, fontSize: 20)),
      Icon(icon, color: Colors.white, size: 30),
      Text(time, style: TextStyle(color: Colors.white, fontSize: 16)),
    ],
  );
}
