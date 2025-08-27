import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_app/cubits/get%20prayertime%20cubit/cubit_prayer_time.dart';
import 'package:quran_app/cubits/get%20prayertime%20cubit/state_prayer_time.dart';

import 'package:quran_app/view/sunnah_rawatib_page.dart';
import 'package:quran_app/widget/build_prayer_time_card.dart';

class PrayerTimePage extends StatelessWidget {
  const PrayerTimePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[900],
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 30),
            BlocBuilder<ApiCubit, PrayerTimeState>(
              builder: (context, state) {
                if (state is LoadeingState) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ErroeState) {
                  return Center(child: Text('خطأ: ${state.errorMessage}'));
                } else if (state is LoadedState) {
                  final prayerTimes = state.prayerTimeModel;

                  return Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            children: [
                              Text(
                                prayerTimes.day, // اليوم من الشهر الهجري
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                ),
                              ),
                              Text(
                                prayerTimes.month,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 25,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                prayerTimes.weekday,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 25,
                                ),
                              ),
                              Container(
                                alignment: Alignment.center,
                                height: 30,
                                width: 120,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFE4B5),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Text(
                                  prayerTimes.data, // التاريخ الميلادي
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            style: ElevatedButton.styleFrom(
                              shape: const CircleBorder(),
                              padding: const EdgeInsets.all(15),
                              backgroundColor: const Color(0xFFFFE4B5),
                            ),
                            child: const Icon(
                              Icons.arrow_forward,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              childAspectRatio: 2 / 1.1,
                              crossAxisCount: 2,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                            ),
                        itemCount: prayerTimes.timings.length,
                        itemBuilder: (context, index) {
                          final prayer = prayerTimes.timings.entries.elementAt(
                            index,
                          );
                          return buildPrayerTimeCard({
                            "name": prayer.key,
                            "time": prayer.value,
                          });
                        },
                      ),
                    ],
                  );
                } else {
                  return const Center(child: Text('لا توجد بيانات'));
                }
              },
            ),
            const SizedBox(height: 70),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return SunnahRawatibPage();
                    },
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                backgroundColor: const Color(0xFFFFE4B5),
              ),
              child: const Text(
                ' السنن والرواتب',
                style: TextStyle(color: Colors.black, fontSize: 25),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
