import 'package:flutter/material.dart';
import 'package:quran_app/view/quran_read_page.dart';

class QuranPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0A1320),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xFFD8C08F),
        title: Column(
          children: [
            Text('القرآن الكريم', style: TextStyle(color: Colors.black)),
            Text(
              'هنا ستجد كل ما يخص القرآن الكريم',
              style: TextStyle(color: Colors.black),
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
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                buildMenuItem(
                  title: 'قراءة القرآن الكريم',
                  icon: Icons.menu_book,
                  onTap:
                      () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => QuranReadPage(),
                        ),
                      ),
                ),
                buildMenuItem(
                  title: 'استماع القرآن الكريم',
                  icon: Icons.headset,
                  onTap:
                      () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => QuranListenPage(),
                        ),
                      ),
                ),
                buildMenuItem(
                  title: 'تفسير القرآن الكريم',
                  icon: Icons.book,
                  onTap:
                      () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => QuranTafsirPage(),
                        ),
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildMenuItem({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      title: Text(title, style: TextStyle(fontSize: 18, color: Colors.white)),
      leading: Icon(Icons.arrow_back_ios, color: Colors.white),
      trailing: Icon(icon, color: Colors.white),
      onTap: onTap,
    );
  }
}

class QuranListenPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('استماع القرآن الكريم')),
      body: Center(
        child: Text(
          'صفحة استماع القرآن الكريم',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}

class QuranTafsirPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('تفسير القرآن الكريم')),
      body: Center(
        child: Text('صفحة تفسير القرآن الكريم', style: TextStyle(fontSize: 20)),
      ),
    );
  }
}
