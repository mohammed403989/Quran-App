import 'package:flutter/material.dart';

class FeatureDetailPage extends StatelessWidget {
  final String title;

  const FeatureDetailPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text('Details for $title', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}
