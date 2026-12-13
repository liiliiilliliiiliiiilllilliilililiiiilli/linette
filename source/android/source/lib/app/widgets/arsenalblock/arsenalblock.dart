// Arsenal block global widget

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/svg.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';
import 'models/accent/accent.dart';



class ArsenalBlock extends HookWidget {

  final ArsenalBlockAccent type;
  final String title;
  final String stata_1_Name;
  final String stata_1_Value;
  final String stata_2_Name;
  final String stata_2_Value;
  final String? graph;
  final void Function () onPress;


  const ArsenalBlock ({
    super.key,
    required this.type,
    required this.title,
    required this.stata_1_Name,
    required this.stata_1_Value,
    required this.stata_2_Name,
    required this.stata_2_Value,
    this.graph,
    required this.onPress
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <bool> isPressed = useState (false);


    final Color colorBack;
    final Color colorBorder;
    final Color colorTitle;
    final Color colorStata;
    final Color colorGraph;
    final Color colorIcon;


    switch (type) {

      case ArsenalBlockAccent.exchange:

        colorBack = context.colors.arsenalBlockExchangeBack;
        colorBorder = context.colors.arsenalBlockExchangeBorder;
        colorTitle = context.colors.arsenalBlockExchangeTitle;
        colorStata = context.colors.arsenalBlockExchangeStata;
        colorGraph = context.colors.arsenalBlockExchangeGraph;
        colorIcon = context.colors.arsenalBlockExchangeIcon;

        break;

      case ArsenalBlockAccent.decentralization:

        colorBack = context.colors.arsenalBlockDecentralizationBack;
        colorBorder = context.colors.arsenalBlockDecentralizationBorder;
        colorTitle = context.colors.arsenalBlockDecentralizationTitle;
        colorStata = context.colors.arsenalBlockDecentralizationStata;
        colorGraph = context.colors.arsenalBlockDecentralizationGraph;
        colorIcon = context.colors.arsenalBlockDecentralizationIcon;

        break;

      case ArsenalBlockAccent.spam:

        colorBack = context.colors.arsenalBlockSpamBack;
        colorBorder = context.colors.arsenalBlockSpamBorder;
        colorTitle = context.colors.arsenalBlockSpamTitle;
        colorStata = context.colors.arsenalBlockSpamStata;
        colorGraph = context.colors.arsenalBlockSpamGraph;
        colorIcon = context.colors.arsenalBlockSpamIcon;

        break;

    }


    final double paddingRight = (graph == null)
      ? 16
      : 32;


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
                color: colorBorder
              ),
              borderRadius: BorderRadius.circular (16),
              color: colorBack
            ),
            padding: EdgeInsets.only (
              top: 12,
              left: 16,
              right: paddingRight,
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
                        color: colorTitle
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
                            color: colorStata
                          )
                        ),
                        Text (
                          stata_1_Value,
                          style: TextStyle (
                            fontWeight: FontWeight.w500,
                            fontSize: 13,
                            height: 1,
                            color: colorStata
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
                            color: colorStata
                          )
                        ),
                        Text (
                          stata_2_Value,
                          style: TextStyle (
                            fontWeight: FontWeight.w500,
                            fontSize: 13,
                            height: 1,
                            color: colorStata
                          )
                        )
                      ]
                    )
                  ]
                ),
                if (graph case final graph?) (
                  Text (
                    graph,
                    style: TextStyle (
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                      height: 1,
                      color: colorGraph
                    )
                  )
                ),
                SvgPicture.asset (
                  context.icons.buttonGo,
                  width: 12.5,
                  height: 12.5,
                  colorFilter: ColorFilter.mode (
                    colorIcon,
                    BlendMode.srcIn
                  )
                )
              ]
            )
          )
        )
      )

    );

  }

}