import 'package:flutter/material.dart';

class AzkarDetailScreen extends StatelessWidget {
  final String title;
  final List<dynamic> azkarList;

  AzkarDetailScreen({required this.title, required this.azkarList});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0E2334),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xFF0E2334),
        title: Text(title, style: TextStyle(color: Colors.white)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.arrow_forward, color: Colors.white, size: 28),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body:
          azkarList.isEmpty
              ? Center(
                child: Text(
                  "لا توجد أذكار متاحة",
                  style: TextStyle(color: Colors.white),
                ),
              )
              : ListView.builder(
                padding: const EdgeInsets.all(16.0),
                itemCount: azkarList.length,
                itemBuilder: (context, index) {
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 10,
                    margin: EdgeInsets.symmetric(vertical: 8),
                    color: Color(0xFF0E2334),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            azkarList[index]['text'] ?? "لا يوجد نص",
                            style: TextStyle(fontSize: 20, color: Colors.white),
                            textAlign: TextAlign.justify,
                          ),
                          SizedBox(height: 10),
                        ],
                      ),
                    ),
                  );
                },
              ),
    );
  }
}
