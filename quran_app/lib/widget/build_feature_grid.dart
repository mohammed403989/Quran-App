import 'package:flutter/material.dart';
import 'package:quran_app/widget/build_featuer_item.dart';
import 'package:quran_app/widget/lists.dart';

Widget buildFeatureGrid() {
  return Container(
    padding: EdgeInsets.all(12),
    child: GridView.builder(
      itemCount: 6,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        return buildFeatureItem(
          title: getFeatureTitle(index),
          iconPath: getFeatureIconPath(index),
          context: context,
        );
      },
    ),
  );
}
