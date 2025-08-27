import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:quran_app/view/home_screen.dart';

class SplachScreen2 extends StatefulWidget {
  const SplachScreen2({super.key});

  @override
  State<SplachScreen2> createState() => _SplachScreen2State();
}

class _SplachScreen2State extends State<SplachScreen2> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        // ignore: use_build_context_synchronously
        context,
        MaterialPageRoute(
          builder: (context) {
            return HomeScreen();
          },
        ),
      );
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.fill,
            image: AssetImage(
              'assets/images/WhatsApp Image 2025-03-16 at 00.53.58_fd6754d6.jpg',
            ),
          ),
        ),
      ),
    );
  }
}
