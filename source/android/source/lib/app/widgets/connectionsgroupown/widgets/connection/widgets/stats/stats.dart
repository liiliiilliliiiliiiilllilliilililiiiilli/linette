// Connections group own global widget - Connections group - Connection - Stats

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/widgets/revealicon/revealicon.dart';
import 'models/quality/quality.dart';



class Stats extends StatelessWidget {

  final String parameters;
  final Quality firstParameterQuality;
  final String price;
  final bool isChoosing;


  const Stats ({
    super.key,
    required this.parameters,
    required this.firstParameterQuality,
    required this.price,
    required this.isChoosing
  });


  @override Widget build (BuildContext context) {

    final Color color;


    switch (firstParameterQuality) {

      case Quality.good:

        color = context.colors.connectionStatsGood;

        break;

      case Quality.medium:

        color = context.colors.connectionStatsMedium;

        break;

      case Quality.bad:

        color = context.colors.connectionStatsBad;

        break;

    }


    return (

      Row (
        children: [
          Column (
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text (
                parameters,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle (
                  fontFamily: context.fonts.archivo,
                  fontWeight: FontWeight.w600,
                  fontSize: 12.5,
                  color: color
                )
              ),
              Text (
                price,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle (
                  fontFamily: context.fonts.archivo,
                  fontWeight: FontWeight.w600,
                  fontSize: 12.5,
                  color: context.colors.connectionsBlockStataName
                )
              )
            ]
          ),
          RevealIcon (
            isVisible: !isChoosing,
            child: Padding (
              padding: const EdgeInsets.only (
                left: 16
              ),
              child: SvgPicture.asset (
                context.icons.buttonAppBarBack,
                width: 12.5,
                height: 12.5,
                colorFilter: ColorFilter.mode (
                  context.colors.connectionIconRight,
                  BlendMode.srcIn
                )
              )
            )
          )
        ]
      )

    );

  }

}