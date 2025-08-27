class PrayerTimeModel {
  final Map<String, String> timings;
  final String day;
  final String data;
  final String month;
  final String weekday;

  PrayerTimeModel({
    required this.timings,
    required this.day,
    required this.data,
    required this.month,
    required this.weekday,
  });

  factory PrayerTimeModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] == null || json['data']['timings'] == null) {
      throw Exception("❌ بيانات مواقيت الصلاة غير متوفرة!");
    }

    Map<String, String> timings = {
      'الفجر': json['data']['timings']['Fajr'] ?? "غير متوفر",
      'الشروق': json['data']['timings']['Sunrise'] ?? "غير متوفر",
      'الظهر': json['data']['timings']['Dhuhr'] ?? "غير متوفر",
      'العصر': json['data']['timings']['Asr'] ?? "غير متوفر",
      'المغرب': json['data']['timings']['Maghrib'] ?? "غير متوفر",
      'العشاء': json['data']['timings']['Isha'] ?? "غير متوفر",
      'منتصف الليل': json['data']['timings']['Midnight'] ?? "غير متوفر",
      'الثلث الأخير': json['data']['timings']['Lastthird'] ?? "غير متوفر",
    };

    return PrayerTimeModel(
      timings: timings,
      day: json['data']['date']['hijri']['day'] ?? "غير متوفر",
      data: json['data']['date']['gregorian']['date'] ?? "غير متوفر",
      month: json['data']['date']['hijri']['month']['ar'] ?? "غير متوفر",
      weekday: json['data']['date']['hijri']['weekday']['ar'] ?? "غير متوفر",
    );
  }
}
