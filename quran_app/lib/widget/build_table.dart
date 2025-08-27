import 'package:flutter/material.dart';
import 'package:quran_app/widget/build_table_row.dart';

Widget buildTable() {
  return Table(
    border: TableBorder.all(color: Colors.white), // لون الحدود
    columnWidths: {
      0: FractionColumnWidth(0.3),
      1: FractionColumnWidth(0.4),
      2: FractionColumnWidth(0.3),
    },
    children: [
      buildTableRow(["بعد", "الصلاة", "قبل"], isHeader: true),
      buildTableRow(["-", "الفجر", "2"]),
      buildTableRow(["2", "الظهر", "2 + 2"]),
      buildTableRow(["-", "العصر", "-"]),
      buildTableRow(["2", "المغرب", "-"]),
      buildTableRow(["2", "العشاء", "-"]),
    ],
  );
}
