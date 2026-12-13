// Arsenal graph block global widget

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';
import 'models/accent/accent.dart';



class ArsenalGraphBlock extends HookWidget {

  final ArsenalGraphBlockAccent type;
  final String title;
  final String? graph;


  const ArsenalGraphBlock ({
    super.key,
    required this.type,
    required this.title,
    this.graph
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <bool> isPressed = useState (false);


    void onPress () {

      return;

    }


    final Color colorBack;
    final Color colorBorder;
    final Color colorTitle;
    final Color colorGraph;


    switch (type) {

      case ArsenalGraphBlockAccent.exchange:

        colorBack = context.colors.arsenalGraphBlockExchangeBack;
        colorBorder = context.colors.arsenalGraphBlockExchangeBorder;
        colorTitle = context.colors.arsenalGraphBlockExchangeTitle;
        colorGraph = context.colors.arsenalGraphBlockExchangeGraph;

        break;

      case ArsenalGraphBlockAccent.decentralization:

        colorBack = context.colors.arsenalGraphBlockDecentralizationBack;
        colorBorder = context.colors.arsenalGraphBlockDecentralizationBorder;
        colorTitle = context.colors.arsenalGraphBlockDecentralizationTitle;
        colorGraph = context.colors.arsenalGraphBlockDecentralizationGraph;

        break;

      case ArsenalGraphBlockAccent.spam:

        colorBack = context.colors.arsenalGraphBlockSpamBack;
        colorBorder = context.colors.arsenalGraphBlockSpamBorder;
        colorTitle = context.colors.arsenalGraphBlockSpamTitle;
        colorGraph = context.colors.arsenalGraphBlockSpamGraph;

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
                )
              ]
            )
          )
        )
      )

    );

  }

}