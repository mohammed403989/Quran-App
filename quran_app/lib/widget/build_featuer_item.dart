import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:quran_app/cubits/get%20prayertime%20cubit/cubit_prayer_time.dart';
import 'package:quran_app/cubits/get%20tsabeeh%20cuibt/tasbeeh_cubit.dart';
import 'package:quran_app/view/azkar_page.dart';
import 'package:quran_app/view/calendare_view.dart';
import 'package:quran_app/view/prayer_time_page.dart';
import 'package:quran_app/view/qiblah_compass.dart';
import 'package:quran_app/view/tasbee_page.dart';
import 'package:quran_app/widget/feature_detail_page.dart';

Widget buildFeatureItem({
  required String title,
  required String iconPath,
  required BuildContext context,
}) {
  return GestureDetector(
    onTap: () {
      if (title == 'الصلاة') {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (context) => BlocProvider(
                  create: (context) => ApiCubit()..getPrayerTime(),
                  child: PrayerTimePage(),
                ),
          ),
        );
      } else if (title == 'السبحه') {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (context) => BlocProvider(
                  create: (context) => TasbeehCubit(),
                  child: TasbeehScreen(),
                ),
          ),
        );
      } else if (title == 'الأذكار') {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => AzkarListScreen()),
        );
      } else if (title == 'التقويم') {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => CalendarView()),
        );
      } else if (title == 'القبلة') {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => QiblaCompassScreen()),
        );
      } else {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => FeatureDetailPage(title: title),
          ),
        );
      }
    },
    child: Padding(
      padding: const EdgeInsets.only(left: 8, right: 8),
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.amber[100],
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(iconPath, width: 80, height: 60),
            SizedBox(height: 4),
            Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    ),
  );
}
