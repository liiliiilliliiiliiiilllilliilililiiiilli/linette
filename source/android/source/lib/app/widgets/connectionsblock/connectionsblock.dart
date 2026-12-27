// Connections block global widget

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';
import 'models/stata/stata.dart';



class ConnectionsBlock extends HookWidget {

  final String title;
  final ConnectionsBlockStata stataFirst;
  final ConnectionsBlockStata stataSecond;
  final String value;
  final void Function () onPress;


  const ConnectionsBlock ({
    super.key,
    required this.title,
    required this.stataFirst,
    required this.stataSecond,
    required this.value,
    required this.onPress
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <bool> isPressed = useState (false);


    final Color colorStataFirstValue;
    final Color colorStataSecondValue;


    switch (stataFirst.quality) {

      case ConnectionsBlockStataQuality.good:

        colorStataFirstValue = context.colors.connectionStatsGood;

        break;

      case ConnectionsBlockStataQuality.medium:

        colorStataFirstValue = context.colors.connectionStatsMedium;

        break;

      case ConnectionsBlockStataQuality.bad:

        colorStataFirstValue = context.colors.connectionStatsBad;

        break;

      case ConnectionsBlockStataQuality.neutral:

        colorStataFirstValue = context.colors.connectionStatsNeutral;

        break;

    }


    switch (stataSecond.quality) {

      case ConnectionsBlockStataQuality.good:

        colorStataSecondValue = context.colors.connectionStatsGood;

        break;

      case ConnectionsBlockStataQuality.medium:

        colorStataSecondValue = context.colors.connectionStatsMedium;

        break;

      case ConnectionsBlockStataQuality.bad:

        colorStataSecondValue = context.colors.connectionStatsBad;

        break;

      case ConnectionsBlockStataQuality.neutral:

        colorStataSecondValue = context.colors.connectionStatsNeutral;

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
              spacing: 32,
              children: [
                Flexible (
                  child: Column (
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 8,
                    children: [
                      Text (
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle (
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          height: 1,
                          color: context.colors.connectionsBlockTitle
                        )
                      ),
                      Row (
                        mainAxisSize: MainAxisSize.min,
                        spacing: 4,
                        children: [
                          Flexible (
                            child: Text (
                              stataFirst.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle (
                                fontWeight: FontWeight.w400,
                                fontSize: 13,
                                height: 1,
                                color: context.colors.connectionsBlockStataName
                              )
                            )
                          ),
                          Text (
                            stataFirst.value,
                            style: TextStyle (
                              fontWeight: FontWeight.w500,
                              fontSize: 13,
                              height: 1,
                              color: colorStataFirstValue
                            )
                          )
                        ]
                      ),
                      Row (
                        mainAxisSize: MainAxisSize.min,
                        spacing: 4,
                        children: [
                          Flexible (
                            child: Text (
                              stataSecond.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle (
                                fontWeight: FontWeight.w400,
                                fontSize: 13,
                                height: 1,
                                color: context.colors.connectionsBlockStataName
                              )
                            )
                          ),
                          Text (
                            stataSecond.value,
                            style: TextStyle (
                              fontWeight: FontWeight.w500,
                              fontSize: 13,
                              height: 1,
                              color: colorStataSecondValue
                            )
                          )
                        ]
                      )
                    ]
                  )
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