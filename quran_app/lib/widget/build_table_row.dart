import 'package:flutter/material.dart';

TableRow buildTableRow(List<String> cells, {bool isHeader = false}) {
  return TableRow(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      color: isHeader ? Color(0xFF2C2C2C) : Colors.transparent,
    ),
    children:
        cells.map((cell) {
          return Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              cell,
              style: TextStyle(
                fontWeight: isHeader ? FontWeight.bold : FontWeight.bold,
                fontSize: isHeader ? 18 : 16,
                color: isHeader ? Colors.white : Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          );
        }).toList(),
  );
}
