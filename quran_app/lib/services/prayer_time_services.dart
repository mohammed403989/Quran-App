import 'package:dio/dio.dart';
import 'package:intl/intl.dart';
import 'package:quran_app/model/prayer_time_model.dart';

class PrayerTimeServices {
  Dio dio = Dio();

  Future<PrayerTimeModel> getPrayerTime() async {
    try {
      String todayDate = DateFormat('dd-MM-yyyy').format(DateTime.now());

      Response response = await dio.get(
        'https://api.aladhan.com/v1/timingsByCity/$todayDate?country=egypt&city=cairo',
      );

      print("🚀 بيانات API المسترجعة: ${response.data}");

      if (response.data == null || response.data['data'] == null) {
        throw Exception("❌ فشل تحميل مواقيت الصلاة: البيانات غير متوفرة");
      }

      return PrayerTimeModel.fromJson(response.data);
    } catch (e) {
      print("❌ خطأ أثناء جلب مواقيت الصلاة: $e");
      throw Exception("فشل تحميل مواقيت الصلاة");
    }
  }
}

