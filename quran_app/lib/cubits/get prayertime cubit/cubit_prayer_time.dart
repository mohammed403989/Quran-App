import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_app/services/prayer_time_services.dart';
import 'package:quran_app/cubits/get%20prayertime%20cubit/state_prayer_time.dart';

class ApiCubit extends Cubit<PrayerTimeState> {
  ApiCubit() : super(InitalState());
  PrayerTimeServices prayerTimeServices = PrayerTimeServices();

  getPrayerTime() async {
    try {
      emit(LoadeingState());
      final prayerTimeModel = await prayerTimeServices.getPrayerTime();
      emit(LoadedState(prayerTimeModel));
    } catch (e) {
      emit(ErroeState(e.toString()));
    }
  }
}
