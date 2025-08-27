import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_app/cubits/get%20prayertime%20cubit/cubit_prayer_time.dart';

import 'package:intl/date_symbol_data_local.dart';
import 'package:quran_app/view/splach_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('ar', null);

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ApiCubit()..getPrayerTime()),
      ],
      child: QuranApp(),
    ),
  );
}

class QuranApp extends StatelessWidget {
  const QuranApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(useMaterial3: false),
      debugShowCheckedModeBanner: false,
      home: SplashScreen1(),
    );
  }
}
