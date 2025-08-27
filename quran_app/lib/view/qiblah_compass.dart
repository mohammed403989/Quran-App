// import 'package:flutter/material.dart';
// import 'package:flutter_compass/flutter_compass.dart';
// import 'dart:math' as math;

// class QiblaCompassScreen extends StatefulWidget {
//   @override
//   _QiblaCompassScreenState createState() => _QiblaCompassScreenState();
// }

// class _QiblaCompassScreenState extends State<QiblaCompassScreen> {
//   static const double qiblaDirection = 58.0; // زاوية القبلة الافتراضية

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xFF0E2334),
//       appBar: AppBar(
//         backgroundColor: Color(0xFFFFE4B5),
//         automaticallyImplyLeading: false,
//         title: Text(
//           "بوصلة القبلة",
//           style: TextStyle(
//             color: Colors.black,
//             fontSize: 25,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         centerTitle: true,
//         actions: [
//           IconButton(
//             icon: Icon(Icons.arrow_forward, color: Colors.black, size: 28),
//             onPressed: () {
//               Navigator.pop(context);
//             },
//           ),
//         ],
//       ),
//       body: _buildCompass(),
//     );
//   }

//   Widget _buildCompass() {
//     return StreamBuilder<CompassEvent>(
//       stream: FlutterCompass.events,
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return Center(child: CircularProgressIndicator());
//         }

//         if (snapshot.hasError || snapshot.data?.heading == null) {
//           return Center(
//             child: Text(
//               "تعذر الوصول إلى مستشعر البوصلة",
//               style: TextStyle(color: Colors.white, fontSize: 18),
//             ),
//           );
//         }

//         double compassHeading = snapshot.data!.heading!;
//         double qiblaAngle = (qiblaDirection - compassHeading) * (math.pi / 180);

//         return Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 "اتجاه القبلة: ${qiblaDirection.toStringAsFixed(2)}°",
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.white,
//                 ),
//               ),
//               SizedBox(height: 30),

//               // إطار دائري مع تأثير ظل للصورة
//               Container(
//                 width: 250,
//                 height: 250,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black45,
//                       blurRadius: 10,
//                       spreadRadius: 2,
//                     ),
//                   ],
//                 ),
//                 child: Transform.rotate(
//                   angle: -qiblaAngle, // دوران الصورة حسب الاتجاه الصحيح
//                   alignment: Alignment.center,
//                   child: ClipOval(
//                     child: Image.asset(
//                       'assets/images/WhatsApp Image 2025-03-17 at 01.34.32_4573cd2e.jpg', // استخدم اسم الصورة الصحيح
//                       width: 250,
//                       height: 250,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//               ),

//               SizedBox(height: 30),
//               Text(
//                 "السهم يشير الي اتجاه القبله دائما",
//                 style: TextStyle(
//                   fontSize: 22,
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:math' as math;

class QiblaCompassScreen extends StatefulWidget {
  @override
  _QiblaCompassScreenState createState() => _QiblaCompassScreenState();
}

class _QiblaCompassScreenState extends State<QiblaCompassScreen> {
  double qiblaDirection = 0.0; // اتجاه القبلة بناءً على الموقع

  @override
  void initState() {
    super.initState();
    _checkPermissionsAndDetermineQibla();
  }

  /// ✅ التحقق من الأذونات وحساب اتجاه القبلة
  Future<void> _checkPermissionsAndDetermineQibla() async {
    var status = await Permission.location.request();
    if (status.isGranted) {
      _determineQiblaDirection();
    } else {
      print("⚠️ لم يتم منح إذن الموقع");
    }
  }

  /// 🔄 حساب اتجاه القبلة بناءً على إحداثيات المستخدم
  Future<void> _determineQiblaDirection() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      double userLatitude = position.latitude;
      double userLongitude = position.longitude;

      // إحداثيات مكة المكرمة
      double meccaLatitude = 21.4225;
      double meccaLongitude = 39.8262;

      // حساب زاوية القبلة
      double deltaLongitude = meccaLongitude - userLongitude;
      double y =
          math.sin(deltaLongitude * (math.pi / 180)) *
          math.cos(meccaLatitude * (math.pi / 180));
      double x =
          math.cos(userLatitude * (math.pi / 180)) *
              math.sin(meccaLatitude * (math.pi / 180)) -
          math.sin(userLatitude * (math.pi / 180)) *
              math.cos(meccaLatitude * (math.pi / 180)) *
              math.cos(deltaLongitude * (math.pi / 180));

      double qiblaAngle = math.atan2(y, x) * (180 / math.pi);
      qiblaAngle = (qiblaAngle + 360) % 360; // التأكد من أن القيم بين 0 و 360

      setState(() {
        qiblaDirection = qiblaAngle;
      });

      print("📍 زاوية القبلة: $qiblaDirection°");
    } catch (e) {
      print("⚠️ خطأ في تحديد موقع القبلة: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0E2334),
      appBar: AppBar(
        backgroundColor: Color(0xFFFFE4B5),
        automaticallyImplyLeading: false,
        title: Text(
          "بوصلة القبلة",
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
      body: _buildCompass(),
    );
  }

  Widget _buildCompass() {
    return StreamBuilder<CompassEvent>(
      stream: FlutterCompass.events,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError || snapshot.data?.heading == null) {
          return Center(
            child: Text(
              "تعذر الوصول إلى مستشعر البوصلة",
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          );
        }

        double compassHeading = snapshot.data!.heading!;
        double qiblaAngle = (qiblaDirection - compassHeading) * (math.pi / 180);

        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "اتجاه القبلة: ${qiblaDirection.toStringAsFixed(2)}°",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 30),

              // إطار دائري مع تأثير ظل للصورة
              Container(
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black45,
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Transform.rotate(
                  angle: -qiblaAngle, // دوران الصورة حسب الاتجاه الصحيح
                  alignment: Alignment.center,
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/WhatsApp Image 2025-03-17 at 01.34.32_4573cd2e.jpg', // استخدم اسم الصورة الصحيح
                      width: 250,
                      height: 250,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 30),
              Text(
                "السهم يشير إلى اتجاه القبلة دائمًا",
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
