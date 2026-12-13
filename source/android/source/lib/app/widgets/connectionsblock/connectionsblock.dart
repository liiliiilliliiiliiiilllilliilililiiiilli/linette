// Connections block global widget

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';
import 'models/stataquality/stataquality.dart';



class ConnectionsBlock extends HookWidget {

  final String title;
  final String stata_1_Name;
  final String stata_1_Value;
  final ConnectionsBlockStataQuality stata_1_Quality;
  final String stata_2_Name;
  final String stata_2_Value;
  final ConnectionsBlockStataQuality stata_2_Quality;
  final String value;
  final void Function () onPress;


  const ConnectionsBlock ({
    super.key,
    required this.title,
    required this.stata_1_Name,
    required this.stata_1_Value,
    required this.stata_1_Quality,
    required this.stata_2_Name,
    required this.stata_2_Value,
    required this.stata_2_Quality,
    required this.value,
    required this.onPress
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <bool> isPressed = useState (false);


    final Color colorStata_1_Value;
    final Color colorStata_2_Value;


    switch (stata_1_Quality) {

      case ConnectionsBlockStataQuality.good:

        colorStata_1_Value = context.colors.connectionsBlockStataValueGood;

        break;

      case ConnectionsBlockStataQuality.medium:

        colorStata_1_Value = context.colors.connectionStatsMedium;

        break;

      case ConnectionsBlockStataQuality.bad:

        colorStata_1_Value = context.colors.connectionStatsBad;

        break;

      case ConnectionsBlockStataQuality.neutral:

        colorStata_1_Value = context.colors.connectionStatsNeutral;

        break;

    }


    switch (stata_2_Quality) {

      case ConnectionsBlockStataQuality.good:

        colorStata_2_Value = context.colors.connectionsBlockStataValueGood;

        break;

      case ConnectionsBlockStataQuality.medium:

        colorStata_2_Value = context.colors.connectionStatsMedium;

        break;

      case ConnectionsBlockStataQuality.bad:

        colorStata_2_Value = context.colors.connectionStatsBad;

        break;

      case ConnectionsBlockStataQuality.neutral:

        colorStata_2_Value = context.colors.connectionStatsNeutral;

        break;

    }


    return (

      Presser (
        onPress: onPress,
        isPressed: isPressed,
        child: PresserAnimator (
          isPressed: isPressed,
          scaleRate: 0.985,
          child: Container (
            decoration: BoxDecoration (
              border: Border.all (
                width: 2,
                color: context.colors.connectionsBlockBorder
              ),
              borderRadius: BorderRadius.circular (16),
              color: context.colors.connectionsBlockBack
            ),
            padding: const EdgeInsets.only (
              top: 12,
              left: 16,
              right: 16 * 2,
              bottom: 12
            ),
            child: Row (
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column (
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 8,
                  children: [
                    Text (
                      title,
                      style: TextStyle (
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        height: 1,
                        color: context.colors.connectionsBlockTitle
                      )
                    ),
                    Row (
                      children: [
                        Text (
                          stata_1_Name,
                          style: TextStyle (
                            fontWeight: FontWeight.w400,
                            fontSize: 13,
                            height: 1,
                            color: context.colors.connectionsBlockStataName
                          )
                        ),
                        Text (
                          stata_1_Value,
                          style: TextStyle (
                            fontWeight: FontWeight.w500,
                            fontSize: 13,
                            height: 1,
                            color: colorStata_1_Value
                          )
                        )
                      ]
                    ),
                    Row (
                      children: [
                        Text (
                          stata_2_Name,
                          style: TextStyle (
                            fontWeight: FontWeight.w400,
                            fontSize: 13,
                            height: 1,
                            color: context.colors.connectionsBlockStataName
                          )
                        ),
                        Text (
                          stata_2_Value,
                          style: TextStyle (
                            fontWeight: FontWeight.w500,
                            fontSize: 13,
                            height: 1,
                            color: colorStata_2_Value
                          )
                        )
                      ]
                    )
                  ]
                ),
                Row (
                  spacing: 16,
                  children: [
                    Text (
                      value,
                      textAlign: TextAlign.center,
                      style: TextStyle (
                        fontWeight: FontWeight.w500,
                        fontSize: 23,
                        height: 1,
                        color: context.colors.connectionsBlockValue
                      )
                    ),
                    SvgPicture.asset (
                      context.icons.buttonGo,
                      width: 12.5,
                      height: 12.5,
                      colorFilter: ColorFilter.mode (
                        context.colors.connectionsBlockValue,
                        BlendMode.srcIn
                      )
                    )
                  ]
                )
              ]
            )
          )
        )
      )

    );

  }

}