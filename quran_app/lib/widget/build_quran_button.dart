import 'package:flutter/material.dart';
import 'package:quran_app/view/Quran_page.dart';

Widget buildQuranButton(BuildContext context) {
  return GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => QuranPage()),
      );
    },
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.amber[100],
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'القرآن الكريم',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(width: 25),
            Image.asset(
              'assets/images/file-EEQmhANLWTkURsc9JGPLXn.png',
              width: 50,
            ),
          ],
        ),
      ),
    ),
  );
}
