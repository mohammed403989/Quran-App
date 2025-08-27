import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:quran_app/cubits/get%20prayertime%20cubit/cubit_prayer_time.dart';
import 'package:quran_app/widget/build_feature_grid.dart';
import 'package:quran_app/widget/build_prayer_time_section.dart';
import 'package:quran_app/widget/build_quran_button.dart';
import 'package:quran_app/widget/daily_message.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0E2334),
      body: SafeArea(
        child: BlocProvider(
          create: (context) => ApiCubit()..getPrayerTime(),
          child: ListView(
            children: [
              buildPrayerTimesSection(context),
              SizedBox(height: 20),
              buildQuranButton(context),
              SizedBox(height: 20),
              buildFeatureGrid(),
              SizedBox(height: 10),
              DailyMessageWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
