import 'package:flutter/material.dart';

Widget buildHadithText() {
  return Container(
    decoration: BoxDecoration(
      color: Color(0xFF2C2C2C),
      borderRadius: BorderRadius.circular(16),
    ),

    child: Text(
      "عن أم المؤمنين أم حبيبة رملة بنت أبي سفيان رضي الله عنها قالت: "
      "سمعت رسول الله - صلى الله عليه وسلم - يقول: "
      "ما من عبد مسلم يصلي لله تعالى كل يوم اثنتي عشرة ركعة تطوعًا غير الفريضة، "
      "إلا بني الله له بيتًا في الجنة.",
      style: TextStyle(
        fontSize: 15,
        color: Colors.white,
        height: 4,
        fontWeight: FontWeight.bold,
      ),
      textAlign: TextAlign.center,
    ),
  );
}
