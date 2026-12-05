// Results page - Body - Main - Connections groups - Connections group - Connection - Stats

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';



enum Quality {

  good,
  medium,
  bad

}



class Stats extends HookWidget {

  final String parameters;
  final String price;


  const Stats ({
    super.key,
    required this.parameters,
    required this.price
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <Quality?> quality_1 = useState (null);

    final ValueNotifier <Quality?> quality_2 = useState (null);


    final Color color_1;

    final Color color_2;


    switch (quality_1.value) {

      case Quality.good:

        color_1 = context.colors.connectionsBlockStataValueGood;

        break;

      case Quality.medium:

        color_1 = context.colors.connectionStatsGood;

        break;

      case Quality.bad:

        color_1 = context.colors.connectionStatsMedium;

        break;

      default:

        color_1 = context.colors.connectionStatsGood;

        break;

    }


    switch (quality_2.value) {

      case Quality.good:

        color_2 = context.colors.connectionsBlockStataValueGood;

        break;

      case Quality.medium:

        color_2 = context.colors.connectionStatsGood;

        break;

      case Quality.bad:

        color_2 = context.colors.connectionStatsMedium;

        break;

      default:

        color_2 = context.colors.connectionStatsMedium;

        break;

    }


    return (

      Column (
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text (
            parameters,
            style: TextStyle (
              fontFamily: context.fonts.archivo,
              fontWeight: FontWeight.w600,
              fontSize: 12.5,
              color: color_1
            )
          ),
          Text (
            price,
            style: TextStyle (
              fontFamily: context.fonts.archivo,
              fontWeight: FontWeight.w600,
              fontSize: 12.5,
              color: color_2
            )
          )
        ]
      )

    );

  }

}