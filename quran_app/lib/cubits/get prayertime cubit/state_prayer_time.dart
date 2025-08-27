import 'package:quran_app/model/prayer_time_model.dart';

abstract class PrayerTimeState {}

class InitalState extends PrayerTimeState {}

class LoadedState extends PrayerTimeState {
  final PrayerTimeModel prayerTimeModel;
  LoadedState(this.prayerTimeModel);
}

class ErroeState extends PrayerTimeState {
  final String errorMessage;
  ErroeState(this.errorMessage);
}

class LoadeingState extends PrayerTimeState {}
