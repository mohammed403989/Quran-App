import 'package:flutter/material.dart';
import 'package:quran_app/widget/build_hadith_text.dart';
import 'package:quran_app/widget/build_table.dart';

class SunnahRawatibPage extends StatelessWidget {
  const SunnahRawatibPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0E2334),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(70),
        child: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Color(0xFFFFE4B5),
          title: Column(
            children: [
              Text(
                "السنن الرواتب",
                style: TextStyle(color: Colors.black, fontSize: 22),
              ),
              Text(
                "سنن الصلاة",
                style: TextStyle(color: Colors.black, fontSize: 18),
              ),
            ],
          ),
          centerTitle: true,
          actions: [
            IconButton(
              icon: Icon(Icons.arrow_forward, color: Colors.black, size: 28),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(height: 20),
            buildTable(),
            SizedBox(height: 20),
            buildHadithText(),
          ],
        ),
      ),
    );
  }
}
