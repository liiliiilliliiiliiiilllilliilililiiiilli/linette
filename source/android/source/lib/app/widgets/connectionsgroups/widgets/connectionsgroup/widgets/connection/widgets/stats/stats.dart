// Connections groups global widget - Connections group - Connection - Stats

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';
import 'package:linette/app/modules/icons/icons.dart';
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

    final Color color_1;


    switch (firstParameterQuality) {

      case Quality.good:

        color_1 = context.colors.connectionsBlockStataValueGood;

        break;

      case Quality.medium:

        color_1 = context.colors.connectionStatsMedium;

        break;

      case Quality.bad:

        color_1 = context.colors.connectionStatsBad;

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
                  color: context.colors.connectionsBlockStataName
                )
              )
            ]
          ),
          AnimatedSize (
            duration: const Duration (
              milliseconds: 150
            ),
            curve: Curves.easeOut,
            alignment: Alignment.centerRight,
            child: AnimatedSwitcher (
              duration: const Duration (
                milliseconds: 128
              ),
              child: (isChoosing) ? (
                const SizedBox.shrink (
                  key: ValueKey ('hidden')
                )
              ) : (
                Padding (
                  key: const ValueKey ('icon'),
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
            )
          )
        ]
      )

    );

  }

}