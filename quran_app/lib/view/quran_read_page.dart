import 'package:flutter/material.dart';
import 'package:quran_library/quran.dart';

class QuranReadPage extends StatefulWidget {
  @override
  State<QuranReadPage> createState() => _QuranReadPageState();
}

class _QuranReadPageState extends State<QuranReadPage> {
  @override
  void initState() {
    QuranLibrary().init();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xFFB59A6E),
        elevation: 0,
        title: Text(
          'قراءة القرآن الكريم',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.arrow_forward_ios, color: Colors.white, size: 24),
            onPressed: () => Navigator.pop(context),
            splashRadius: 20,
          ),
        ],
      ),
      body: QuranLibraryScreen(
        backgroundColor: Color(0xFF0D1B2A),
        textColor: Colors.white,
        ayahIconColor: Colors.white,
        isDark: true,
        showAyahBookmarkedIcon: true,
      ),
    );
  }
}
