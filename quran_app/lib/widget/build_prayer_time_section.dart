import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:quran_app/cubits/get%20prayertime%20cubit/cubit_prayer_time.dart';
import 'package:quran_app/cubits/get%20prayertime%20cubit/state_prayer_time.dart';

Widget buildPrayerTimesSection(BuildContext context) {
  return BlocBuilder<ApiCubit, PrayerTimeState>(
    builder: (context, state) {
      if (state is LoadeingState) {
        return Center(child: CircularProgressIndicator());
      } else if (state is LoadedState) {
        final prayerTimes = state.prayerTimeModel.timings;

        final List<String> mainPrayers = [
          'الفجر',
          'الظهر',
          'العصر',
          'المغرب',
          'العشاء',
        ];

        final currentPrayer = getCurrentPrayer(prayerTimes, mainPrayers);

        return Container(
          width: double.infinity,
          height: 200,
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
            image: DecorationImage(
              image: AssetImage(
                'assets/images/WhatsApp Image 2025-03-11 at 06.56.41_a22d79a1.jpg',
              ),
              fit: BoxFit.fill,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                '${state.prayerTimeModel.day} ${state.prayerTimeModel.month} - ${state.prayerTimeModel.weekday}',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children:
                    mainPrayers.map((prayer) {
                      return buildPrayerTime(
                        prayer,
                        prayerTimes[prayer] ?? "غير متوفر",
                        getPrayerIcon(prayer),
                        prayer == currentPrayer,
                      );
                    }).toList(),
              ),
            ],
          ),
        );
      } else if (state is ErroeState) {
        return Center(
          child: Text(
            "خطأ: ${state.errorMessage}",
            style: TextStyle(color: Colors.red),
          ),
        );
      } else {
        return Center(
          child: Text(
            "لم يتم تحميل البيانات بعد",
            style: TextStyle(color: Colors.white),
          ),
        );
      }
    },
  );
}

IconData getPrayerIcon(String prayerName) {
  switch (prayerName) {
    case 'الفجر':
      return Icons.wb_cloudy;
    case 'الظهر':
      return Icons.wb_sunny;
    case 'العصر':
      return Icons.wb_sunny;
    case 'المغرب':
      return Icons.nightlight_round;
    case 'العشاء':
      return Icons.nightlight;
    default:
      return Icons.access_time;
  }
}

String getCurrentPrayer(Map<String, String> timings, List<String> mainPrayers) {
  DateTime now = DateTime.now();
  DateFormat format = DateFormat("HH:mm");

  String currentPrayer = "الفجر";

  mainPrayers.forEach((prayer) {
    if (timings.containsKey(prayer)) {
      try {
        DateTime prayerTime = format.parse(timings[prayer]!);
        prayerTime = DateTime(
          now.year,
          now.month,
          now.day,
          prayerTime.hour,
          prayerTime.minute,
        );

        if (now.isAfter(prayerTime)) {
          currentPrayer = prayer;
        }
      } catch (e) {
        print(" خطأ في تنسيق وقت الصلاة: $e");
      }
    }
  });

  return currentPrayer;
}

Widget buildPrayerTime(
  String prayerName,
  String time,
  IconData icon,
  bool isCurrent,
) {
  return Column(
    children: [
      Icon(icon, color: isCurrent ? Colors.yellow : Colors.white, size: 30),
      SizedBox(height: 5),
      Text(
        prayerName,
        style: TextStyle(
          color: isCurrent ? Colors.yellow : Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
      SizedBox(height: 5),
      Text(
        time,
        style: TextStyle(
          color: isCurrent ? Colors.yellow : Colors.white70,
          fontSize: 14,
        ),
      ),
    ],
  );
}
