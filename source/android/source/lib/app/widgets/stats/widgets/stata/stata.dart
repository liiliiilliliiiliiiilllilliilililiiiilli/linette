// Stats global widget - Stata

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';
import 'models/quality/quality.dart';



class Stata extends StatelessWidget {

  final String name;
  final String value;
  final StataQuality valueQuality;


  const Stata ({
    super.key,
    required this.name,
    required this.value,
    required this.valueQuality
  });


  @override Widget build (BuildContext context) {

    final Color color = switch (valueQuality) {

      StataQuality.good => context.colors.statsValueGood,
      StataQuality.medium => context.colors.statsValueMedium,
      StataQuality.bad => context.colors.statsValueBad,
      StataQuality.neutral => context.colors.statsValueNeutral

    };


    return (

      Row (
        spacing: 7,
        children: [
          Flexible (
            child: Text (
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle (
                fontFamily: context.fonts.archivo,
                fontWeight: FontWeight.w500,
                fontSize: 15.5,
                color: context.colors.stataName
              )
            )
          ),
          Text (
            value,
            style: TextStyle (
              fontFamily: context.fonts.archivo,
              fontWeight: FontWeight.w600,
              fontSize: 15.5,
              color: color
            )
          )
        ]
      )

    );

  }

}