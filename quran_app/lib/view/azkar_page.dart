import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:quran_app/view/azkar_details_screen.dart';

class AzkarListScreen extends StatefulWidget {
  @override
  _AzkarListScreenState createState() => _AzkarListScreenState();
}

class _AzkarListScreenState extends State<AzkarListScreen> {
  List<Map<String, dynamic>> azkarCategories = [];

  @override
  void initState() {
    super.initState();
    loadAzkar();
  }

  Future<void> loadAzkar() async {
    try {
      print("Attempting to read JSON file...");
      String jsonString = await rootBundle.loadString('assets/adhkar.json');
      List<dynamic> jsonData = json.decode(jsonString);
      setState(() {
        azkarCategories = List<Map<String, dynamic>>.from(jsonData);
      });
      print(
        "JSON file loaded successfully! Categories count: \${azkarCategories.length}",
      );
    } catch (e) {
      print("Error loading JSON file: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    print("🔥 Available categories: \${azkarCategories.length}");
    return Scaffold(
      backgroundColor: Color(0xFF0E2334),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xFFFFE4B5),
        title: Text(
          'الاذكار',
          style: TextStyle(
            color: Colors.black,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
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
      body:
          azkarCategories.isEmpty
              ? Center(child: CircularProgressIndicator())
              : ListView.builder(
                itemCount: azkarCategories.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.white,
                    ),
                    title: Text(
                      azkarCategories[index]['category'] ?? 'No Title',
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                    onTap: () {
                      print(
                        " Opening category: \${azkarCategories[index]['category']}",
                      );
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => AzkarDetailScreen(
                                title: azkarCategories[index]['category'],
                                azkarList: azkarCategories[index]['array'],
                              ),
                        ),
                      );
                    },
                  );
                },
              ),
    );
  }
}
